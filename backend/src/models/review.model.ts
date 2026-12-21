import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';

/** Both sides review each other after a completed job. */
export const ReviewTargetType = ['customer', 'technician', 'company'] as const;

const reviewSchema = new Schema(
  {
    code: { type: String, required: true },
    jobId: { type: Types.ObjectId, ref: 'Job', required: true },
    authorId: { type: Types.ObjectId, ref: 'User', required: true },
    authorRole: { type: String, required: true },
    target: {
      type: { type: String, enum: ReviewTargetType, required: true },
      id: { type: Types.ObjectId, required: true },
    },
    rating: { type: Number, min: 1, max: 5, required: true },
    text: { type: String, maxlength: 2000 },
    status: { type: String, enum: ['visible', 'removed'], default: 'visible' },
  },
  { timestamps: true },
);
reviewSchema.index({ code: 1 }, { unique: true });
reviewSchema.index({ 'target.id': 1, status: 1, createdAt: -1 });
reviewSchema.index({ jobId: 1, authorId: 1 }, { unique: true });

export type ReviewDocument = HydratedDocument<InferSchemaType<typeof reviewSchema>>;
export const ReviewModel = model('Review', reviewSchema);

export const AppealCategory = [
  'false_review',
  'abuse',
  'offensive',
  'off_topic',
  'misleading',
  'policy_violation',
  'spam',
  'mistake',
  'other',
] as const;
export const AppealStatus = ['open', 'review_removed', 'dismissed'] as const;

const reviewAppealSchema = new Schema(
  {
    code: { type: String, required: true },
    reviewId: { type: Types.ObjectId, ref: 'Review', required: true },
    appellantId: { type: Types.ObjectId, ref: 'User', required: true },
    appellantName: { type: String, required: true },
    appellantRole: { type: String, enum: ReviewTargetType, required: true },
    category: { type: String, enum: AppealCategory, required: true },
    description: { type: String, maxlength: 2000, default: '' },
    status: { type: String, enum: AppealStatus, default: 'open' },
    decidedBy: { type: Types.ObjectId, ref: 'User' },
    decidedAt: { type: Date },
  },
  { timestamps: true, collection: 'review_appeals' },
);
reviewAppealSchema.index({ code: 1 }, { unique: true });
reviewAppealSchema.index({ status: 1, createdAt: -1 });
reviewAppealSchema.index({ appellantId: 1, createdAt: -1 });
reviewAppealSchema.index({ reviewId: 1 });

export type ReviewAppealDocument = HydratedDocument<InferSchemaType<typeof reviewAppealSchema>>;
export const ReviewAppealModel = model('ReviewAppeal', reviewAppealSchema);
