import type { NextFunction, Request, Response } from 'express';
import { Router } from 'express';
import multer from 'multer';
import { badRequest } from '../../shared/errors.js';
import { ok } from '../../shared/http.js';
import { authenticate, authorize, currentCompanyId } from '../../shared/middlewares/auth.js';
import { zodFieldErrors } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { submitVerificationJson, submitVerificationMultipart } from './companies.schemas.js';
import {
  ALLOWED_DOCUMENT_TYPES,
  assertUploadedKey,
  getCompanyVerification,
  MAX_DOCUMENT_BYTES,
  storeUploadedFile,
  submitCompanyVerification,
  VerificationPurpose,
} from './verification.service.js';

export const companyVerificationRouter = Router();

const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: MAX_DOCUMENT_BYTES, files: 2 },
  fileFilter: (_request, file, callback) => {
    if (ALLOWED_DOCUMENT_TYPES.includes(file.mimetype)) callback(null, true);
    else callback(badRequest('Documents must be PDF, JPG, PNG or WebP'));
  },
}).fields([
  { name: 'registrationDocument', maxCount: 1 },
  { name: 'identityDocument', maxCount: 1 },
]);

/** Multer for multipart forms (skipped for JSON); turns multer errors into 400s. */
function documentUpload(request: Request, response: Response, next: NextFunction) {
  upload(request, response, (error: unknown) => {
    if (!error) return next();
    if (error instanceof multer.MulterError) {
      const message = error.code === 'LIMIT_FILE_SIZE' ? 'Each document must be 10 MB or less' : error.message;
      return next(badRequest(message, [{ field: error.field ?? 'file', message }]));
    }
    next(error);
  });
}

function uploadedFiles(request: Request): Record<string, Express.Multer.File[]> {
  const files = request.files;
  return files && !Array.isArray(files) ? files : {};
}

companyVerificationRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyVerificationRouter.get('/', async (request, response) => {
  ok(response, await getCompanyVerification(currentCompanyId(request)));
});

companyVerificationRouter.post('/', documentUpload, async (request, response) => {
  const companyId = currentCompanyId(request);
  const files = uploadedFiles(request);
  const registrationFile = files.registrationDocument?.[0];
  const identityFile = files.identityDocument?.[0];

  if (request.is('multipart/form-data')) {
    const parsed = submitVerificationMultipart.safeParse(request.body ?? {});
    if (!parsed.success) {
      const errors = zodFieldErrors(parsed.error);
      throw badRequest(errors[0]?.message ?? 'Invalid request', errors);
    }
    if (!registrationFile || !identityFile) {
      throw badRequest('Both documents are required', [
        ...(registrationFile ? [] : [{ field: 'registrationDocument', message: 'Required' }]),
        ...(identityFile ? [] : [{ field: 'identityDocument', message: 'Required' }]),
      ]);
    }
    const [registrationDocument, identityDocument] = await Promise.all([
      storeUploadedFile(registrationFile, VerificationPurpose.Registration, companyId),
      storeUploadedFile(identityFile, VerificationPurpose.Identity, companyId),
    ]);
    ok(
      response,
      await submitCompanyVerification(companyId, { vatNumber: parsed.data.vatNumber, registrationDocument, identityDocument }),
      'Verification submitted',
    );
    return;
  }

  const parsed = submitVerificationJson.safeParse(request.body ?? {});
  if (!parsed.success) {
    const errors = zodFieldErrors(parsed.error);
    throw badRequest(errors[0]?.message ?? 'Invalid request', errors);
  }
  const body = parsed.data;
  await Promise.all([
    assertUploadedKey(body.registrationDocumentKey, VerificationPurpose.Registration, companyId),
    assertUploadedKey(body.identityDocumentKey, VerificationPurpose.Identity, companyId),
  ]);
  ok(
    response,
    await submitCompanyVerification(companyId, {
      vatNumber: body.vatNumber,
      registrationDocument: { key: body.registrationDocumentKey, name: body.registrationDocumentName },
      identityDocument: { key: body.identityDocumentKey, name: body.identityDocumentName },
    }),
    'Verification submitted',
  );
});
