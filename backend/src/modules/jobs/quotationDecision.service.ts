import { Types } from 'mongoose';
import { logger } from '../../config/logger.js';
import { emitToConversation, emitToUsers } from '../../infra/realtime/emitter.js';
import { AssetModel } from '../../models/asset.model.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import { ConversationModel } from '../../models/chat.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { QuotationModel, type QuotationDocument } from '../../models/quotation.model.js';
import { UserModel } from '../../models/user.model.js';
import { conflict, forbidden, notFound } from '../../shared/errors.js';
import { nextJobCode } from '../../shared/utils/codes.js';
import { commissionOf } from '../../shared/utils/money.js';
import { inTransaction } from '../../shared/utils/transaction.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { providerUserIds } from '../providers/provider.service.js';
import { toPublicQuotation } from '../quotations/quotation.presenter.js';
import { getSetting } from '../settings/platformSettings.js';
import { toPublicJob } from './job.presenter.js';
import { PAYMENT_START_ERROR, startJobPayment, type PaymentParams } from './payment.service.js';

async function loadOwnQuotation(user: AuthUser, quotationId: string): Promise<QuotationDocument> {
  if (user.role !== Role.Customer) throw forbidden('Only customers can respond to quotations');
  const quotation = await QuotationModel.findById(quotationId);
  if (!quotation || String(quotation.customerId) !== user.id) throw notFound('Quotation not found');
  return quotation;
}

/** Socket `quotation:updated` to the conversation room and the provider's users. */
async function emitQuotation(quotation: QuotationDocument): Promise<void> {
  try {
    const payload = { conversationId: String(quotation.conversationId), quotation: toPublicQuotation(quotation) };
    emitToConversation(String(quotation.conversationId), 'quotation:updated', payload);
    emitToUsers([String(quotation.customerId), ...(await providerUserIds(quotation.provider))], 'quotation:updated', payload);
  } catch (error) {
    logger.warn({ err: error, quotationId: quotation.id }, 'quotation:updated emit failed');
  }
}

async function categoryName(conversationCategory: string | null | undefined, categoryId: Types.ObjectId | null | undefined) {
  if (conversationCategory) return conversationCategory;
  if (!categoryId) return undefined;
  const category = await ServiceCategoryModel.findById(categoryId).select('name').lean();
  return category?.name ?? undefined;
}

/**
 * Customer accepts a quotation: the quotation is accepted, competing quotations on the same asset
 * are declined and the job (AWAITING_PAYMENT) is created, all in one transaction. Then the
 * PaymentIntent is started; a Stripe failure still returns the job with `paymentError`.
 */
export async function acceptQuotation(user: AuthUser, quotationId: string) {
  const quotation = await loadOwnQuotation(user, quotationId);
  if (quotation.status !== 'sent') throw conflict(`This quotation is already ${quotation.status}`);

  const [conversation, asset, customer, commissionBps, code] = await Promise.all([
    ConversationModel.findById(quotation.conversationId),
    quotation.assetId ? AssetModel.findById(quotation.assetId) : Promise.resolve(null),
    UserModel.findById(user.id),
    getSetting('commission.bps'),
    nextJobCode(),
  ]);
  const category = await categoryName(conversation?.category, asset?.categoryId);
  const totalCents = quotation.totalCents;
  const commissionCents = commissionOf(totalCents, commissionBps);

  const { job, declined } = await inTransaction(async (session) => {
    const current = await QuotationModel.findById(quotation._id).session(session);
    if (!current || current.status !== 'sent') throw conflict('This quotation is no longer open');
    const now = new Date();
    current.status = 'accepted';
    current.respondedAt = now;

    const [created] = await JobModel.create(
      [
        {
          code,
          customerId: current.customerId,
          provider: { type: current.provider.type, id: current.provider.id },
          quotationId: current._id,
          conversationId: current.conversationId,
          assetId: current.assetId ?? undefined,
          title: current.title,
          category,
          description: current.description ?? asset?.description ?? undefined,
          address: asset?.address ?? customer?.address ?? undefined,
          status: JobStatus.AwaitingPayment,
          statusHistory: [{ status: JobStatus.AwaitingPayment, at: now, by: new Types.ObjectId(user.id), note: 'Quotation accepted' }],
          amounts: {
            subtotalCents: current.subtotalCents,
            vatCents: current.vatCents,
            totalCents,
            commissionCents,
            providerAmountCents: totalCents - commissionCents,
            currency: current.currency ?? 'eur',
          },
        },
      ],
      { session },
    );
    if (!created) throw conflict('The job could not be created');
    current.jobId = created._id;
    await current.save({ session });

    let others: QuotationDocument[] = [];
    if (current.assetId) {
      others = await QuotationModel.find({ assetId: current.assetId, status: 'sent', _id: { $ne: current._id } }).session(session);
      for (const other of others) {
        other.status = 'declined';
        other.respondedAt = now;
        await other.save({ session });
      }
      await AssetModel.updateOne({ _id: current.assetId, status: 'open' }, { $set: { status: 'in_progress' } }, { session });
    }
    await ConversationModel.updateOne({ _id: current.conversationId }, { $set: { jobId: created._id } }, { session });
    quotation.set({ status: current.status, respondedAt: current.respondedAt, jobId: current.jobId });
    return { job: created, declined: others };
  });

  let payment: PaymentParams | null = null;
  let paymentError: string | undefined;
  try {
    payment = await startJobPayment(job);
  } catch (error) {
    logger.warn({ err: error, jobId: job.id }, 'PaymentIntent creation failed after acceptance');
    paymentError = PAYMENT_START_ERROR;
  }

  await emitQuotation(quotation);
  for (const other of declined) await emitQuotation(other);
  await notifyUsers(await providerUserIds(quotation.provider), {
    type: 'quotation.accepted',
    title: 'Quotation accepted',
    body: `Your quotation "${quotation.title}" was accepted (${job.code}). Waiting for the customer's payment.`,
    data: { quotationId: quotation.id as string, jobId: job.id as string },
  });
  for (const other of declined) {
    await notifyUsers(await providerUserIds(other.provider), {
      type: 'quotation.declined',
      title: 'Quotation declined',
      body: `Your quotation "${other.title}" was not selected.`,
      data: { quotationId: other.id as string },
    });
  }

  return { job: await toPublicJob(job, user), payment, ...(paymentError ? { paymentError } : {}) };
}

export async function declineQuotation(user: AuthUser, quotationId: string) {
  const quotation = await loadOwnQuotation(user, quotationId);
  if (quotation.status !== 'sent') throw conflict(`This quotation is already ${quotation.status}`);
  const updated = await QuotationModel.findOneAndUpdate(
    { _id: quotation._id, status: 'sent' },
    { $set: { status: 'declined', respondedAt: new Date() } },
    { new: true },
  );
  if (!updated) throw conflict('This quotation is no longer open');
  await emitQuotation(updated);
  await notifyUsers(await providerUserIds(updated.provider), {
    type: 'quotation.declined',
    title: 'Quotation declined',
    body: `Your quotation "${updated.title}" was declined.`,
    data: { quotationId: updated.id as string },
  });
  return toPublicQuotation(updated);
}
