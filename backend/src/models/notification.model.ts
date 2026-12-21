import { Schema, model, Types } from 'mongoose';

const notificationSchema = new Schema(
  {
    userId: { type: Types.ObjectId, ref: 'User', required: true },
    type: { type: String, required: true },
    title: { type: String, required: true },
    body: { type: String, default: '' },
    data: { type: Map, of: String },
    readAt: { type: Date },
  },
  { timestamps: true },
);
notificationSchema.index({ userId: 1, createdAt: -1 });
notificationSchema.index({ userId: 1, readAt: 1 });
notificationSchema.index({ createdAt: 1 }, { expireAfterSeconds: 90 * 24 * 3600 });
export const NotificationModel = model('Notification', notificationSchema);

const deviceTokenSchema = new Schema(
  {
    userId: { type: Types.ObjectId, ref: 'User', required: true },
    token: { type: String, required: true },
    platform: { type: String, enum: ['android', 'ios', 'web'], required: true },
  },
  { timestamps: true, collection: 'device_tokens' },
);
deviceTokenSchema.index({ token: 1 }, { unique: true });
deviceTokenSchema.index({ userId: 1 });
export const DeviceTokenModel = model('DeviceToken', deviceTokenSchema);

/** Pre-aggregated per-day numbers for dashboard charts (written by the worker). */
const dailyStatSchema = new Schema(
  {
    date: { type: String, required: true }, // YYYY-MM-DD (UTC)
    newCustomers: { type: Number, default: 0 },
    newTechnicians: { type: Number, default: 0 },
    newCompanies: { type: Number, default: 0 },
    commissionCents: { type: Number, default: 0 },
    subscriptionCents: { type: Number, default: 0 },
    escrowFundedCents: { type: Number, default: 0 },
    completedJobs: { type: Number, default: 0 },
  },
  { timestamps: true, collection: 'daily_stats' },
);
dailyStatSchema.index({ date: 1 }, { unique: true });
export const DailyStatModel = model('DailyStat', dailyStatSchema);
