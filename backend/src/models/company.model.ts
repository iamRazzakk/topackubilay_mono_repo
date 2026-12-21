import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { pointSchema, ratingSchema, storedFileSchema } from './shared.js';

export const CompanyStatus = ['active', 'inactive', 'pending'] as const;
export const VerificationStatus = ['not_submitted', 'pending', 'approved', 'rejected'] as const;

/**
 * A contractor company. Created by the Super Admin together with its
 * company_admin login. Verification (VAT + registration PDF + director ID)
 * is submitted from the company dashboard and approved by the Super Admin.
 */
const companySchema = new Schema(
  {
    name: { type: String, required: true, trim: true, maxlength: 120 },
    email: { type: String, required: true, lowercase: true, trim: true },
    phone: { type: String, trim: true },
    note: { type: String, maxlength: 120 },
    bio: { type: String, maxlength: 1000 },
    logoKey: { type: String },
    adminUserId: { type: Types.ObjectId, ref: 'User' },
    status: { type: String, enum: CompanyStatus, default: 'pending' },
    verification: {
      vatNumber: { type: String },
      registrationDocument: { type: storedFileSchema, default: null },
      identityDocument: { type: storedFileSchema, default: null },
      status: { type: String, enum: VerificationStatus, default: 'not_submitted' },
      rejectionReason: { type: String },
      submittedAt: { type: Date },
      reviewedAt: { type: Date },
      reviewedBy: { type: Types.ObjectId, ref: 'User' },
    },
    categories: [{ type: Types.ObjectId, ref: 'ServiceCategory' }],
    address: { type: String },
    location: { type: pointSchema, default: undefined },
    dispatchZoneKm: { type: Number, default: 50 },
    stripeAccountId: { type: String },
    payoutsEnabled: { type: Boolean, default: false },
    rating: { type: ratingSchema, default: () => ({}) },
    completedJobs: { type: Number, default: 0 },
    deletedAt: { type: Date, default: null },
  },
  { timestamps: true },
);

companySchema.index({ email: 1 }, { unique: true });
companySchema.index({ status: 1, createdAt: -1 });
companySchema.index({ location: '2dsphere' }, { sparse: true });
companySchema.index({ stripeAccountId: 1 }, { sparse: true });

export type CompanyDocument = HydratedDocument<InferSchemaType<typeof companySchema>>;
export const CompanyModel = model('Company', companySchema);
