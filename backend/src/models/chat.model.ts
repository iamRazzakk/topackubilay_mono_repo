import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { providerRefSchema } from './shared.js';

/**
 * A conversation is always between ONE customer and ONE provider
 * (an independent technician or a company; any company admin/employee
 * speaks for the company). Unread counters are kept per side.
 */
const conversationSchema = new Schema(
  {
    customerId: { type: Types.ObjectId, ref: 'User', required: true },
    provider: { type: providerRefSchema, required: true },
    assetId: { type: Types.ObjectId, ref: 'Asset' },
    jobId: { type: Types.ObjectId, ref: 'Job' },
    title: { type: String, maxlength: 160 },
    category: { type: String, maxlength: 80 },
    lastMessage: {
      text: { type: String },
      at: { type: Date },
      senderId: { type: Types.ObjectId },
    },
    unread: {
      customer: { type: Number, default: 0 },
      provider: { type: Number, default: 0 },
    },
  },
  { timestamps: true },
);

conversationSchema.index({ customerId: 1, updatedAt: -1 });
conversationSchema.index({ 'provider.id': 1, updatedAt: -1 });
// One thread per customer/provider/asset combination.
conversationSchema.index({ customerId: 1, 'provider.id': 1, assetId: 1 }, { unique: true });

export type ConversationDocument = HydratedDocument<InferSchemaType<typeof conversationSchema>>;
export const ConversationModel = model('Conversation', conversationSchema);

export const SenderSide = ['customer', 'provider'] as const;

const messageSchema = new Schema(
  {
    conversationId: { type: Types.ObjectId, ref: 'Conversation', required: true },
    senderId: { type: Types.ObjectId, ref: 'User', required: true },
    senderSide: { type: String, enum: SenderSide, required: true },
    text: { type: String, maxlength: 2000, default: '' },
    quotationId: { type: Types.ObjectId, ref: 'Quotation' },
    attachments: [
      {
        _id: false,
        key: { type: String, required: true },
        name: { type: String },
        contentType: { type: String },
      },
    ],
    readAt: { type: Date },
  },
  { timestamps: true },
);

// Cursor pagination: newest first by _id inside a conversation.
messageSchema.index({ conversationId: 1, _id: -1 });

export type MessageDocument = HydratedDocument<InferSchemaType<typeof messageSchema>>;
export const MessageModel = model('Message', messageSchema);
