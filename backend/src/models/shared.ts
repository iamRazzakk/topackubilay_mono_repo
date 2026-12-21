import { Schema } from 'mongoose';

/** GeoJSON point: coordinates are [longitude, latitude]. */
export const pointSchema = new Schema(
  {
    type: { type: String, enum: ['Point'], default: 'Point' },
    coordinates: { type: [Number], required: true },
  },
  { _id: false },
);

export const storedFileSchema = new Schema(
  {
    key: { type: String, required: true },
    name: { type: String, required: true },
    uploadedAt: { type: Date, default: Date.now },
  },
  { _id: false },
);

export const ratingSchema = new Schema(
  {
    average: { type: Number, default: 0 },
    count: { type: Number, default: 0 },
  },
  { _id: false },
);

/** Who provides a service: an independent technician (user id) or a company (company id). */
export const ProviderType = { Technician: 'technician', Company: 'company' } as const;
export type ProviderType = (typeof ProviderType)[keyof typeof ProviderType];

export const providerRefSchema = new Schema(
  {
    type: { type: String, enum: Object.values(ProviderType), required: true },
    id: { type: Schema.Types.ObjectId, required: true },
  },
  { _id: false },
);

export const Urgency = ['low', 'medium', 'high'] as const;
export type Urgency = (typeof Urgency)[number];

export const toPoint = (latitude: number, longitude: number) => ({ type: 'Point' as const, coordinates: [longitude, latitude] });
