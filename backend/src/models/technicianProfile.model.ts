import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { pointSchema, ratingSchema, storedFileSchema } from './shared.js';

const serviceSchema = new Schema({
  name: { type: String, required: true, trim: true, maxlength: 80 },
  categoryId: { type: Types.ObjectId, ref: 'ServiceCategory' },
  priceCents: { type: Number, required: true, min: 0 },
  level: { type: String, enum: ['regular', 'emergency'], default: 'regular' },
});

/** Independent technician data. One per technician user. */
const technicianProfileSchema = new Schema(
  {
    userId: { type: Types.ObjectId, ref: 'User', required: true },
    vatNumber: { type: String, trim: true },
    cbeDocument: { type: storedFileSchema, default: undefined },
    categories: [{ type: Types.ObjectId, ref: 'ServiceCategory' }],
    services: [serviceSchema],
    openHour: { type: String, default: '08:00' },
    closeHour: { type: String, default: '18:00' },
    dispatchZoneKm: { type: Number, default: 25, min: 1, max: 300 },
    routeOpportunitiesEnabled: { type: Boolean, default: true },
    location: { type: pointSchema, default: undefined },
    stripeAccountId: { type: String },
    payoutsEnabled: { type: Boolean, default: false },
    rating: { type: ratingSchema, default: () => ({}) },
    completedJobs: { type: Number, default: 0 },
    rejectionReason: { type: String },
    reviewedAt: { type: Date },
    reviewedBy: { type: Types.ObjectId, ref: 'User' },
  },
  { timestamps: true, collection: 'technician_profiles' },
);

technicianProfileSchema.index({ userId: 1 }, { unique: true });
technicianProfileSchema.index({ location: '2dsphere' }, { sparse: true });
technicianProfileSchema.index({ categories: 1 });
technicianProfileSchema.index({ stripeAccountId: 1 }, { sparse: true });

export type TechnicianProfileDocument = HydratedDocument<InferSchemaType<typeof technicianProfileSchema>>;
export const TechnicianProfileModel = model('TechnicianProfile', technicianProfileSchema);
