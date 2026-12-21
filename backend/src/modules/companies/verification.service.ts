import { randomUUID } from 'node:crypto';
import { isValidKey, objectExists, putObject } from '../../infra/storage/storage.js';
import { UserModel } from '../../models/user.model.js';
import { badRequest, conflict } from '../../shared/errors.js';
import { Role } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { findCompany } from './companies.service.js';
import { toVerification } from './company.presenter.js';

export const VerificationPurpose = {
  Registration: 'registration_document',
  Identity: 'identity_document',
} as const;
type VerificationPurpose = (typeof VerificationPurpose)[keyof typeof VerificationPurpose];

export interface VerificationFile {
  key: string;
  name: string;
}

export interface UploadedFile {
  buffer: Buffer;
  originalname: string;
  mimetype: string;
}

const EXTENSIONS: Record<string, string> = {
  'application/pdf': 'pdf',
  'image/jpeg': 'jpg',
  'image/png': 'png',
  'image/webp': 'webp',
};
export const ALLOWED_DOCUMENT_TYPES = Object.keys(EXTENSIONS);
export const MAX_DOCUMENT_BYTES = 10 * 1024 * 1024;

export async function getCompanyVerification(companyId: string) {
  return toVerification(await findCompany(companyId));
}

/** Checks a presigned-upload key belongs to this company and purpose, and that the file was uploaded. */
export async function assertUploadedKey(key: string, purpose: VerificationPurpose, companyId: string): Promise<void> {
  const field = purpose === VerificationPurpose.Registration ? 'registrationDocumentKey' : 'identityDocumentKey';
  if (!isValidKey(key) || !key.startsWith(`${purpose}/${companyId}/`)) {
    throw badRequest('Invalid document key', [{ field, message: `Key must start with ${purpose}/<companyId>/` }]);
  }
  if (!(await objectExists(key, 'private'))) {
    throw badRequest('Document not found, upload it first', [{ field, message: 'File not uploaded' }]);
  }
}

/** Saves a multipart file to private storage under `<purpose>/<companyId>/`. */
export async function storeUploadedFile(file: UploadedFile, purpose: VerificationPurpose, companyId: string): Promise<VerificationFile> {
  const extension = EXTENSIONS[file.mimetype];
  if (!extension) throw badRequest('Documents must be PDF, JPG, PNG or WebP');
  const key = `${purpose}/${companyId}/${randomUUID()}.${extension}`;
  await putObject(key, file.buffer, 'private');
  const name = file.originalname?.trim().slice(0, 200) || `${purpose}.${extension}`;
  return { key, name };
}

export async function submitCompanyVerification(
  companyId: string,
  input: { vatNumber: string; registrationDocument: VerificationFile; identityDocument: VerificationFile },
) {
  const company = await findCompany(companyId);
  if (company.verification?.status === 'approved') throw conflict('Your company is already verified');

  const now = new Date();
  company.set({
    'verification.vatNumber': input.vatNumber,
    'verification.registrationDocument': { ...input.registrationDocument, uploadedAt: now },
    'verification.identityDocument': { ...input.identityDocument, uploadedAt: now },
    'verification.status': 'pending',
    'verification.rejectionReason': undefined,
    'verification.submittedAt': now,
    'verification.reviewedAt': undefined,
    'verification.reviewedBy': undefined,
  });
  await company.save();

  const admins = await UserModel.find({ role: Role.Admin, deletedAt: null }).select('_id').lean();
  await notifyUsers(
    admins.map((admin) => String(admin._id)),
    {
      type: 'company_verification_submitted',
      title: 'Company verification submitted',
      body: `${company.name} submitted its verification documents.`,
      data: { companyId },
    },
  );
  return toVerification(company);
}
