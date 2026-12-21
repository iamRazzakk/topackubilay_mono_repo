import { getPublicUrl, isValidKey, objectExists } from '../../infra/storage/storage.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import type { CompanyDocument } from '../../models/company.model.js';
import { toPoint } from '../../models/shared.js';
import { badRequest } from '../../shared/errors.js';
import { findCompany } from './companies.service.js';
import { locationOf } from './company.presenter.js';
import type { UpdateCompanyProfileBody } from './companies.schemas.js';

async function toCompanyProfile(company: CompanyDocument) {
  const categoryIds = (company.categories ?? []).map((id) => String(id));
  const categories = categoryIds.length
    ? await ServiceCategoryModel.find({ _id: { $in: categoryIds } }).select('name').lean()
    : [];
  return {
    id: company.id as string,
    name: company.name,
    email: company.email,
    phone: company.phone ?? undefined,
    bio: company.bio ?? undefined,
    logo: getPublicUrl(company.logoKey),
    logoKey: company.logoKey ?? undefined,
    status: company.status,
    address: company.address ?? undefined,
    location: locationOf(company.location),
    dispatchZoneKm: company.dispatchZoneKm,
    categories: categories.map((category) => ({ id: String(category._id), name: category.name })),
    categoryIds,
    verification: {
      status: company.verification?.status ?? 'not_submitted',
      rejectionReason: company.verification?.rejectionReason ?? undefined,
    },
    rating: { average: company.rating?.average ?? 0, count: company.rating?.count ?? 0 },
    completedJobs: company.completedJobs ?? 0,
    payoutsEnabled: company.payoutsEnabled ?? false,
    stripe: { connected: Boolean(company.stripeAccountId), payoutsEnabled: company.payoutsEnabled ?? false },
    createdAt: company.createdAt,
  };
}

export async function getCompanyProfile(companyId: string) {
  return toCompanyProfile(await findCompany(companyId));
}

export async function updateCompanyProfile(companyId: string, input: UpdateCompanyProfileBody) {
  const company = await findCompany(companyId);

  if (input.name !== undefined) company.name = input.name;
  if (input.phone !== undefined) company.phone = input.phone;
  if (input.bio !== undefined) company.bio = input.bio;
  if (input.address !== undefined) company.address = input.address;
  if (input.dispatchZoneKm !== undefined) company.dispatchZoneKm = input.dispatchZoneKm;
  if (input.latitude !== undefined && input.longitude !== undefined) {
    company.set('location', toPoint(input.latitude, input.longitude));
  }

  if (input.logoKey !== undefined) {
    if (input.logoKey === null || input.logoKey === '') {
      company.set('logoKey', undefined);
    } else {
      // Keys are `<purpose>/<ownerId>/<file>`: the owner must be this company.
      const owner = input.logoKey.split('/')[1];
      if (!isValidKey(input.logoKey) || owner !== companyId) throw badRequest('Invalid logo key');
      if (!(await objectExists(input.logoKey, 'public'))) throw badRequest('Logo file not found, upload it first');
      company.logoKey = input.logoKey;
    }
  }

  if (input.categoryIds !== undefined) {
    const unique = [...new Set(input.categoryIds)];
    const found = await ServiceCategoryModel.countDocuments({ _id: { $in: unique }, isActive: true });
    if (found !== unique.length) throw badRequest('One or more categories do not exist');
    company.set('categories', unique);
  }

  await company.save();
  return toCompanyProfile(company);
}
