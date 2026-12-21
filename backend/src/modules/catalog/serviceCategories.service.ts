import { cached, invalidate } from '../../infra/cache/cache.js';
import { getPublicUrl, isValidKey } from '../../infra/storage/storage.js';
import { ServiceCategoryModel, type ServiceCategoryDocument } from '../../models/catalog.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { badRequest, conflict, notFound } from '../../shared/errors.js';
import { toCents, toEuros } from '../../shared/utils/money.js';
import type { CreateCategoryBody, UpdateCategoryBody } from './catalog.schemas.js';

const CACHE_KEY = 'catalog:service-categories';
const isDuplicateKey = (error: unknown) => (error as { code?: number })?.code === 11000;

export interface PublicCategory {
  id: string;
  name: string;
  icon?: string;
  startingRate?: number;
  sortOrder: number;
  isActive: boolean;
}

export function toPublicCategory(category: ServiceCategoryDocument): PublicCategory {
  return {
    id: category.id as string,
    name: category.name,
    icon: getPublicUrl(category.iconKey),
    startingRate: category.startingRateCents == null ? undefined : toEuros(category.startingRateCents),
    sortOrder: category.sortOrder ?? 0,
    isActive: category.isActive ?? true,
  };
}

async function loadCategories(includeInactive: boolean): Promise<PublicCategory[]> {
  const docs = await ServiceCategoryModel.find(includeInactive ? {} : { isActive: true }).sort({ sortOrder: 1, name: 1 });
  return docs.map(toPublicCategory);
}

/** Public list (cached); admins may ask for inactive ones too (not cached). */
export async function listCategories(includeInactive = false): Promise<PublicCategory[]> {
  if (includeInactive) return loadCategories(true);
  return cached(CACHE_KEY, 300, () => loadCategories(false));
}

function checkIconKey(iconKey: string): void {
  if (!isValidKey(iconKey)) throw badRequest('Invalid icon key', [{ field: 'iconKey', message: 'Invalid storage key' }]);
}

async function nameTaken(name: string, exceptId?: string): Promise<boolean> {
  const filter: Record<string, unknown> = { nameLower: name.toLowerCase() };
  if (exceptId) filter._id = { $ne: exceptId };
  return Boolean(await ServiceCategoryModel.exists(filter));
}

export async function createCategory(input: CreateCategoryBody): Promise<PublicCategory> {
  if (input.iconKey) checkIconKey(input.iconKey);
  if (await nameTaken(input.name)) throw conflict('A category with this name already exists');
  try {
    const category = await ServiceCategoryModel.create({
      name: input.name,
      nameLower: input.name.toLowerCase(),
      iconKey: input.iconKey,
      startingRateCents: input.startingRate === undefined ? undefined : toCents(input.startingRate),
      sortOrder: input.sortOrder ?? 0,
      isActive: input.isActive ?? true,
    });
    await invalidate(CACHE_KEY);
    return toPublicCategory(category);
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('A category with this name already exists');
    throw error;
  }
}

export async function updateCategory(id: string, input: UpdateCategoryBody): Promise<PublicCategory> {
  const category = await ServiceCategoryModel.findById(id);
  if (!category) throw notFound('Category not found');
  if (input.name !== undefined && input.name.toLowerCase() !== category.nameLower) {
    if (await nameTaken(input.name, id)) throw conflict('A category with this name already exists');
  }
  if (input.name !== undefined) category.name = input.name;
  if (input.iconKey !== undefined) {
    if (input.iconKey) checkIconKey(input.iconKey);
    category.set('iconKey', input.iconKey || undefined);
  }
  if (input.startingRate !== undefined) {
    category.set('startingRateCents', input.startingRate === null ? undefined : toCents(input.startingRate));
  }
  if (input.sortOrder !== undefined) category.sortOrder = input.sortOrder;
  if (input.isActive !== undefined) category.isActive = input.isActive;
  try {
    await category.save();
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('A category with this name already exists');
    throw error;
  }
  await invalidate(CACHE_KEY);
  return toPublicCategory(category);
}

/** Removes the category and detaches it from technicians and companies. */
export async function deleteCategory(id: string): Promise<void> {
  const category = await ServiceCategoryModel.findByIdAndDelete(id);
  if (!category) throw notFound('Category not found');
  await Promise.all([
    TechnicianProfileModel.updateMany({ categories: category._id }, { $pull: { categories: category._id } }),
    CompanyModel.updateMany({ categories: category._id }, { $pull: { categories: category._id } }),
  ]);
  await invalidate(CACHE_KEY);
}
