import { z } from 'zod';
import { CompanyStatus, VerificationStatus } from '../../models/company.model.js';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

export const listCompaniesQuery = paginationQuery.extend({
  status: z.enum(CompanyStatus).optional(),
  verificationStatus: z.enum(VerificationStatus).optional(),
});
export type ListCompaniesQuery = z.infer<typeof listCompaniesQuery>;

export const createCompanyBody = z.object({
  name: z.string().trim().min(1).max(120),
  email: z.email().trim().toLowerCase(),
  phone: z.string().trim().max(40).optional(),
  note: z.string().trim().max(120).optional(),
});
export type CreateCompanyBody = z.infer<typeof createCompanyBody>;

export const updateCompanyBody = createCompanyBody.partial();
export type UpdateCompanyBody = z.infer<typeof updateCompanyBody>;

export const companyStatusBody = z.object({ status: z.enum(CompanyStatus) });

export const rejectVerificationBody = z.object({ reason: z.string().trim().min(1, 'A reason is required').max(1000) });

export const updateCompanyProfileBody = z
  .object({
    name: z.string().trim().min(1).max(120),
    phone: z.string().trim().max(40),
    bio: z.string().trim().max(1000),
    logoKey: z.string().trim().max(300).nullable(),
    address: z.string().trim().max(300),
    latitude: z.number().min(-90).max(90),
    longitude: z.number().min(-180).max(180),
    dispatchZoneKm: z.number().min(1).max(300),
    categoryIds: z.array(objectIdSchema).max(50),
  })
  .partial()
  .refine((body) => (body.latitude === undefined) === (body.longitude === undefined), {
    message: 'latitude and longitude must be sent together',
    path: ['latitude'],
  });
export type UpdateCompanyProfileBody = z.infer<typeof updateCompanyProfileBody>;

export const submitVerificationJson = z.object({
  vatNumber: z.string().trim().min(2).max(40),
  registrationDocumentKey: z.string().trim().min(1).max(300),
  registrationDocumentName: z.string().trim().min(1).max(200),
  identityDocumentKey: z.string().trim().min(1).max(300),
  identityDocumentName: z.string().trim().min(1).max(200),
});
export type SubmitVerificationJson = z.infer<typeof submitVerificationJson>;

export const submitVerificationMultipart = z.object({
  vatNumber: z.string().trim().min(2).max(40),
});
