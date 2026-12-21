import { Types } from 'mongoose';
import { AssetModel, type AssetDocument } from '../../models/asset.model.js';
import { ConversationModel } from '../../models/chat.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { forbidden } from '../../shared/errors.js';
import { searchRegex, toPage } from '../../shared/http.js';
import type { AuthUser } from '../auth/auth.types.js';
import { providerRefFor, type ProviderRef } from '../providers/provider.service.js';
import type { OpportunitiesQuery } from './assets.schemas.js';
import { categoryNames, signedImages } from './assets.service.js';

interface Point {
  type: 'Point';
  coordinates: [number, number];
}

interface ProviderArea {
  provider: ProviderRef;
  location?: Point;
  radiusKm: number;
}

/** Where the provider works: technician profile or company location + dispatch zone. */
async function areaOf(user: AuthUser): Promise<ProviderArea> {
  const provider = providerRefFor(user);
  if (!provider) throw forbidden('Opportunities are only available to providers');
  if (provider.type === ProviderType.Technician) {
    const profile = await TechnicianProfileModel.findOne({ userId: provider.id }).select('location dispatchZoneKm').lean();
    return { provider, location: validPoint(profile?.location), radiusKm: profile?.dispatchZoneKm ?? 25 };
  }
  const company = await CompanyModel.findById(provider.id).select('location dispatchZoneKm').lean();
  return { provider, location: validPoint(company?.location), radiusKm: company?.dispatchZoneKm ?? 50 };
}

function validPoint(location?: { coordinates?: number[] | null } | null): Point | undefined {
  const coordinates = location?.coordinates;
  if (!coordinates || coordinates.length !== 2) return undefined;
  return { type: 'Point', coordinates: [coordinates[0]!, coordinates[1]!] };
}

type AssetRow = AssetDocument & { distance?: number };

/** Open assets near the provider (opportunities_page.json); without a location, newest open assets. */
export async function findOpportunities(user: AuthUser, options: OpportunitiesQuery) {
  const area = await areaOf(user);
  const { page, limit } = options;
  const match: Record<string, unknown> = { status: 'open', deletedAt: null };
  if (options.kind !== 'all') match.kind = options.kind;
  const search = searchRegex(options.search);
  if (search) match.name = search;

  let rows: AssetRow[];
  let total: number;
  if (area.location) {
    const [result] = await AssetModel.aggregate<{ items: Array<Record<string, unknown>>; total: Array<{ count: number }> }>([
      {
        $geoNear: {
          near: area.location,
          key: 'location',
          distanceField: 'distance',
          maxDistance: area.radiusKm * 1000,
          spherical: true,
          query: match,
        },
      },
      { $facet: { items: [{ $skip: (page - 1) * limit }, { $limit: limit }], total: [{ $count: 'count' }] } },
    ]);
    rows = (result?.items ?? []).map((raw) => {
      const doc = AssetModel.hydrate(raw) as AssetRow;
      doc.distance = typeof raw.distance === 'number' ? raw.distance : undefined;
      return doc;
    });
    total = result?.total[0]?.count ?? 0;
  } else {
    [rows, total] = await Promise.all([
      AssetModel.find(match)
        .sort({ createdAt: -1 })
        .skip((page - 1) * limit)
        .limit(limit),
      AssetModel.countDocuments(match),
    ]);
  }

  const assetIds = rows.map((row) => row._id);
  const [categories, customers, conversations] = await Promise.all([
    categoryNames(rows.map((row) => row.categoryId)),
    UserModel.find({ _id: { $in: [...new Set(rows.map((row) => String(row.customerId)))] } })
      .select('name')
      .lean(),
    assetIds.length
      ? ConversationModel.find({ 'provider.id': new Types.ObjectId(area.provider.id), assetId: { $in: assetIds } })
          .select('assetId')
          .lean()
      : Promise.resolve([]),
  ]);
  const customerNames = new Map(customers.map((customer) => [String(customer._id), customer.name]));
  const conversationByAsset = new Map(conversations.map((conversation) => [String(conversation.assetId), String(conversation._id)]));

  const items = rows.map((asset) => {
    const id = asset.id as string;
    const categoryId = asset.categoryId ? String(asset.categoryId) : undefined;
    return {
      id,
      kind: asset.kind,
      urgency: asset.urgency,
      title: asset.name,
      name: asset.name,
      category: categoryId ? (categories.get(categoryId) ?? null) : null,
      categoryId,
      description: asset.description ?? undefined,
      address: asset.address ?? undefined,
      targetInspectionDate: asset.nextInspectionAt ?? undefined,
      distanceKm: asset.distance === undefined ? null : Math.round(asset.distance / 100) / 10,
      customer: {
        id: String(asset.customerId),
        name: customerNames.get(String(asset.customerId)) ?? 'Customer',
        isOnline: false,
      },
      conversationId: conversationByAsset.get(id) ?? null,
      images: signedImages(asset.imageKeys),
      createdAt: asset.createdAt,
    };
  });
  return toPage(items, page, limit, total);
}
