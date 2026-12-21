import { Types } from 'mongoose';
import { getSignedUrl, isValidKey } from '../../infra/storage/storage.js';
import { AssetModel, computeNextInspection, type AssetDocument } from '../../models/asset.model.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { QuotationModel, type QuotationDocument } from '../../models/quotation.model.js';
import { ProviderType, toPoint } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { badRequest, notFound } from '../../shared/errors.js';
import { searchRegex, toPage } from '../../shared/http.js';
import { providerSummary } from '../providers/provider.service.js';
import { toPublicQuotation } from '../quotations/quotation.presenter.js';
import { assertCanCreateAsset } from '../subscriptions/entitlements.js';
import type { CreateAssetBody, ListAssetsQuery, UpdateAssetBody } from './assets.schemas.js';

/** Quotations that count as offers (a withdrawn one is no longer on the table). */
const OFFER_STATUSES = ['sent', 'accepted', 'declined'];

export const signedImages = (keys?: string[] | null): string[] => (keys ?? []).map((key) => getSignedUrl(key));

export async function categoryNames(ids: Array<Types.ObjectId | string | null | undefined>): Promise<Map<string, string>> {
  const unique = [...new Set(ids.filter(Boolean).map(String))];
  if (!unique.length) return new Map();
  const rows = await ServiceCategoryModel.find({ _id: { $in: unique } }).select('name').lean();
  return new Map(rows.map((row) => [String(row._id), row.name]));
}

async function offerCounts(assetIds: Types.ObjectId[]): Promise<Map<string, number>> {
  if (!assetIds.length) return new Map();
  const rows = await QuotationModel.aggregate<{ _id: Types.ObjectId; count: number }>([
    { $match: { assetId: { $in: assetIds }, status: { $in: OFFER_STATUSES } } },
    { $group: { _id: '$assetId', count: { $sum: 1 } } },
  ]);
  return new Map(rows.map((row) => [String(row._id), row.count]));
}

function presentAsset(asset: AssetDocument, categories: Map<string, string>, offers: Map<string, number>) {
  const categoryId = asset.categoryId ? String(asset.categoryId) : undefined;
  const coordinates = asset.location?.coordinates;
  return {
    id: asset.id as string,
    name: asset.name,
    category: categoryId ? { id: categoryId, name: categories.get(categoryId) ?? '' } : null,
    kind: asset.kind,
    month: asset.month ?? undefined,
    day: asset.day ?? undefined,
    targetInspectionDate: asset.nextInspectionAt ?? undefined,
    urgency: asset.urgency,
    recurrenceTag: asset.kind === 'annual_recurring' ? 'Annual recur' : 'Dispatch',
    description: asset.description ?? undefined,
    images: signedImages(asset.imageKeys),
    imageKeys: asset.imageKeys ?? [],
    address: asset.address ?? undefined,
    latitude: coordinates?.[1],
    longitude: coordinates?.[0],
    status: asset.status,
    offersCount: offers.get(asset.id as string) ?? 0,
    createdAt: asset.createdAt,
  };
}
export type PublicAsset = ReturnType<typeof presentAsset>;

/** asset.json shape for a batch of assets. */
export async function toPublicAssets(assets: AssetDocument[]): Promise<PublicAsset[]> {
  const [categories, offers] = await Promise.all([
    categoryNames(assets.map((asset) => asset.categoryId)),
    offerCounts(assets.map((asset) => asset._id)),
  ]);
  return assets.map((asset) => presentAsset(asset, categories, offers));
}

export async function toPublicAsset(asset: AssetDocument): Promise<PublicAsset> {
  const [result] = await toPublicAssets([asset]);
  return result!;
}

async function loadOwnAsset(customerId: string, id: string): Promise<AssetDocument> {
  const asset = await AssetModel.findOne({ _id: id, customerId, deletedAt: null });
  if (!asset) throw notFound('Asset not found');
  return asset;
}

async function assertCategory(categoryId?: string | null): Promise<void> {
  if (!categoryId) return;
  if (!(await ServiceCategoryModel.exists({ _id: categoryId }))) {
    throw badRequest('Unknown service category', [{ field: 'categoryId', message: 'Unknown service category' }]);
  }
}

function assertImageKeys(keys?: string[]): void {
  if (keys?.some((key) => !isValidKey(key))) {
    throw badRequest('Invalid image key', [{ field: 'imageKeys', message: 'Invalid file key' }]);
  }
}

export async function listAssets(customerId: string, options: ListAssetsQuery) {
  const filter: Record<string, unknown> = { customerId, deletedAt: null };
  if (options.status) filter.status = options.status;
  if (options.kind) filter.kind = options.kind;
  const search = searchRegex(options.search);
  if (search) filter.name = search;
  const { page, limit } = options;
  const [docs, total] = await Promise.all([
    AssetModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((page - 1) * limit)
      .limit(limit),
    AssetModel.countDocuments(filter),
  ]);
  return toPage(await toPublicAssets(docs), page, limit, total);
}

export async function createAsset(customerId: string, body: CreateAssetBody): Promise<PublicAsset> {
  await assertCanCreateAsset(customerId);
  await assertCategory(body.categoryId);
  assertImageKeys(body.imageKeys);

  let location: ReturnType<typeof toPoint> | undefined;
  let address = body.address;
  if (body.latitude !== undefined && body.longitude !== undefined) {
    location = toPoint(body.latitude, body.longitude);
  } else {
    const user = await UserModel.findById(customerId).select('location address').lean();
    const coordinates = user?.location?.coordinates;
    if (coordinates && coordinates.length === 2) location = toPoint(coordinates[1]!, coordinates[0]!);
    address ??= user?.address ?? undefined;
  }

  const recurring = body.kind === 'annual_recurring';
  const asset = await AssetModel.create({
    customerId,
    name: body.name,
    categoryId: body.categoryId ?? undefined,
    kind: body.kind,
    month: body.month ?? undefined,
    day: body.day ?? undefined,
    urgency: body.urgency,
    description: body.description,
    imageKeys: body.imageKeys,
    address,
    location,
    nextInspectionAt: recurring ? computeNextInspection(body.month, body.day) : undefined,
    status: 'open',
  });
  return toPublicAsset(asset);
}

export async function getAsset(customerId: string, id: string): Promise<PublicAsset> {
  return toPublicAsset(await loadOwnAsset(customerId, id));
}

export async function updateAsset(customerId: string, id: string, body: UpdateAssetBody): Promise<PublicAsset> {
  const asset = await loadOwnAsset(customerId, id);
  if (body.categoryId !== undefined) await assertCategory(body.categoryId);
  assertImageKeys(body.imageKeys);

  const { latitude, longitude, categoryId, month, day, ...rest } = body;
  asset.set(rest);
  if (categoryId !== undefined) asset.set('categoryId', categoryId ?? undefined);
  if (month !== undefined) asset.set('month', month ?? undefined);
  if (day !== undefined) asset.set('day', day ?? undefined);
  if (latitude !== undefined && longitude !== undefined) asset.set('location', toPoint(latitude, longitude));

  if (body.kind !== undefined || month !== undefined || day !== undefined) {
    const next = asset.kind === 'annual_recurring' ? computeNextInspection(asset.month, asset.day) : undefined;
    asset.set('nextInspectionAt', next);
    asset.set('lastReminderAt', undefined);
  }
  await asset.save();
  return toPublicAsset(asset);
}

export async function deleteAsset(customerId: string, id: string) {
  const asset = await loadOwnAsset(customerId, id);
  asset.set({ deletedAt: new Date(), status: 'closed' });
  await asset.save();
  return { id: asset.id as string };
}

async function providerRating(provider: { type: string; id: Types.ObjectId | string }) {
  if (provider.type === ProviderType.Company) {
    const company = await CompanyModel.findById(provider.id).select('rating').lean();
    return { average: company?.rating?.average ?? 0, count: company?.rating?.count ?? 0 };
  }
  const profile = await TechnicianProfileModel.findOne({ userId: provider.id }).select('rating').lean();
  if (profile?.rating) return { average: profile.rating.average ?? 0, count: profile.rating.count ?? 0 };
  const user = await UserModel.findById(provider.id).select('rating').lean();
  return { average: user?.rating?.average ?? 0, count: user?.rating?.count ?? 0 };
}

/** Offers matrix: every live quotation for the asset, with the provider's name and rating (asset_offers.json). */
export async function assetOffers(customerId: string, id: string) {
  const asset = await loadOwnAsset(customerId, id);
  const filter: Record<string, unknown> = { assetId: asset._id, status: { $in: OFFER_STATUSES } };
  const quotations: QuotationDocument[] = await QuotationModel.find(filter).sort({ createdAt: -1 });
  return Promise.all(
    quotations.map(async (quotation) => {
      const [summary, rating] = await Promise.all([providerSummary(quotation.provider), providerRating(quotation.provider)]);
      return {
        provider: { type: summary.type, id: summary.id, name: summary.name, avatar: summary.avatar, rating },
        quotation: toPublicQuotation(quotation),
        createdAt: quotation.createdAt,
      };
    }),
  );
}
