import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { getPublicUrl } from '../infra/storage/storage.js';
import { Role, UserStatus } from '../modules/auth/auth.types.js';
import { pointSchema } from './shared.js';

/**
 * Identity + login for every role. Role-specific data lives in its own
 * collection (technician_profiles, companies) keyed by userId / companyId.
 * Employees keep their two extra fields (skill, note) here.
 */
const userSchema = new Schema(
  {
    name: { type: String, required: true, trim: true, maxlength: 120 },
    email: { type: String, required: true, lowercase: true, trim: true },
    phone: { type: String, trim: true },
    avatarKey: { type: String },
    bio: { type: String, maxlength: 1000 },
    address: { type: String, maxlength: 300 },
    location: { type: pointSchema, default: undefined },
    passwordHash: { type: String, select: false },
    role: { type: String, enum: Object.values(Role), required: true },
    status: { type: String, enum: Object.values(UserStatus), default: UserStatus.Active },
    companyId: { type: Types.ObjectId, ref: 'Company' },
    skill: { type: String, maxlength: 80 },
    note: { type: String, maxlength: 120 },
    language: { type: String, default: 'en' },
    authProviders: {
      google: { type: String },
      apple: { type: String },
    },
    stripeCustomerId: { type: String },
    rating: {
      average: { type: Number, default: 0 },
      count: { type: Number, default: 0 },
    },
    biometricEnabled: { type: Boolean, default: false },
    mustChangePassword: { type: Boolean, default: false },
    lastLoginAt: { type: Date },
    deletedAt: { type: Date, default: null },
  },
  { timestamps: true },
);

userSchema.index({ email: 1 }, { unique: true });
userSchema.index({ role: 1, status: 1, createdAt: -1 });
userSchema.index({ companyId: 1, role: 1 });
userSchema.index({ 'authProviders.google': 1 }, { sparse: true });
userSchema.index({ 'authProviders.apple': 1 }, { sparse: true });
userSchema.index({ location: '2dsphere' }, { sparse: true });

export type UserAttributes = InferSchemaType<typeof userSchema>;
export type UserDocument = HydratedDocument<UserAttributes>;

export const UserModel = model('User', userSchema);

/** Public shape returned to clients; matches the dashboard `User` type. */
export function toPublicUser(user: UserDocument) {
  return {
    id: user.id as string,
    name: user.name,
    email: user.email,
    phone: user.phone ?? undefined,
    avatar: getPublicUrl(user.avatarKey),
    bio: user.bio ?? undefined,
    address: user.address ?? undefined,
    role: user.role,
    status: user.status,
    companyId: user.companyId?.toString(),
    skill: user.skill ?? undefined,
    note: user.note ?? undefined,
    language: user.language,
    rating: { average: user.rating?.average ?? 0, count: user.rating?.count ?? 0 },
    biometricEnabled: user.biometricEnabled,
    mustChangePassword: user.mustChangePassword,
    createdAt: user.createdAt,
  };
}
