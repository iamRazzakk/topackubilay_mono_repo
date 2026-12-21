import { Types } from 'mongoose';
import { CompanyModel } from '../../models/company.model.js';
import { ProviderType } from '../../models/shared.js';
import { UserModel } from '../../models/user.model.js';
import { getPublicUrl } from '../../infra/storage/storage.js';
import { Role, type AuthUser } from '../auth/auth.types.js';

/** A service provider: an independent technician (user id) or a company (company id). */
export interface ProviderRef {
  type: ProviderType;
  id: string;
}

export const refOf = (provider: { type: string; id: Types.ObjectId | string }): ProviderRef => ({
  type: provider.type as ProviderType,
  id: String(provider.id),
});

/** The provider the signed-in user acts for, or null for customers / admins. */
export function providerRefFor(user: AuthUser): ProviderRef | null {
  if (user.role === Role.Technician) return { type: ProviderType.Technician, id: user.id };
  if ((user.role === Role.CompanyAdmin || user.role === Role.Employee) && user.companyId) {
    return { type: ProviderType.Company, id: user.companyId };
  }
  return null;
}

/** True when the user speaks for this provider (the technician, or anyone in the company). */
export function actsFor(user: AuthUser, provider: { type: string; id: Types.ObjectId | string }): boolean {
  const own = providerRefFor(user);
  return !!own && own.type === provider.type && own.id === String(provider.id);
}

export interface ProviderSummary extends ProviderRef {
  name: string;
  avatar?: string;
}

export async function providerSummary(provider: { type: string; id: Types.ObjectId | string }): Promise<ProviderSummary> {
  const ref = refOf(provider);
  if (ref.type === ProviderType.Company) {
    const company = await CompanyModel.findById(ref.id).select('name logoKey').lean();
    return { ...ref, name: company?.name ?? 'Company', avatar: getPublicUrl(company?.logoKey) };
  }
  const user = await UserModel.findById(ref.id).select('name avatarKey').lean();
  return { ...ref, name: user?.name ?? 'Technician', avatar: getPublicUrl(user?.avatarKey) };
}

/** Users who should hear about this provider's work: the technician, or the company admins. */
export async function providerUserIds(provider: { type: string; id: Types.ObjectId | string }): Promise<string[]> {
  const ref = refOf(provider);
  if (ref.type === ProviderType.Technician) return [ref.id];
  const admins = await UserModel.find({ companyId: ref.id, role: Role.CompanyAdmin, deletedAt: null }).select('_id').lean();
  return admins.map((admin) => String(admin._id));
}

export async function userName(userId: Types.ObjectId | string | null | undefined): Promise<string> {
  if (!userId) return '';
  const user = await UserModel.findById(userId).select('name').lean();
  return user?.name ?? '';
}
