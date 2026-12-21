import { getPublicUrl, getSignedUrl } from '../../infra/storage/storage.js';
import type { CompanyDocument } from '../../models/company.model.js';

interface StoredFile {
  key?: string | null;
  name?: string | null;
  uploadedAt?: Date | null;
}

function toDocument(file: StoredFile | null | undefined) {
  if (!file?.key) return null;
  return { name: file.name ?? '', url: getSignedUrl(file.key, 300), uploadedAt: file.uploadedAt ?? undefined };
}

export function locationOf(point: { coordinates?: number[] | null } | null | undefined) {
  const coordinates = point?.coordinates;
  if (!coordinates || coordinates.length < 2) return null;
  return { latitude: coordinates[1] as number, longitude: coordinates[0] as number };
}

/** Verification block with short-lived signed document URLs. */
export function toVerification(company: CompanyDocument) {
  const verification = company.verification;
  return {
    status: verification?.status ?? 'not_submitted',
    vatNumber: verification?.vatNumber ?? undefined,
    registrationDocument: toDocument(verification?.registrationDocument),
    identityDocument: toDocument(verification?.identityDocument),
    rejectionReason: verification?.rejectionReason ?? undefined,
    submittedAt: verification?.submittedAt ?? undefined,
    reviewedAt: verification?.reviewedAt ?? undefined,
  };
}

/** Company shape for the Super Admin dashboard. */
export function toAdminCompany(company: CompanyDocument) {
  return {
    id: company.id as string,
    name: company.name,
    email: company.email,
    phone: company.phone ?? undefined,
    note: company.note ?? undefined,
    bio: company.bio ?? undefined,
    logo: getPublicUrl(company.logoKey),
    status: company.status,
    adminUserId: company.adminUserId?.toString(),
    verification: toVerification(company),
    address: company.address ?? undefined,
    location: locationOf(company.location),
    dispatchZoneKm: company.dispatchZoneKm,
    categories: (company.categories ?? []).map((id) => String(id)),
    rating: { average: company.rating?.average ?? 0, count: company.rating?.count ?? 0 },
    completedJobs: company.completedJobs ?? 0,
    payoutsEnabled: company.payoutsEnabled ?? false,
    createdAt: company.createdAt,
    updatedAt: company.updatedAt,
  };
}
