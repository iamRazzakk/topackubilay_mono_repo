import { Types } from 'mongoose';
import { CompanyModel } from '../../models/company.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import {
  ReviewAppealModel,
  ReviewModel,
  type ReviewAppealDocument,
  type ReviewDocument,
} from '../../models/review.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { getPublicUrl } from '../../infra/storage/storage.js';
import { badRequest, conflict, forbidden, notFound } from '../../shared/errors.js';
import { paginate, toPage } from '../../shared/http.js';
import { nextAppealCode, nextReviewCode } from '../../shared/utils/codes.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { actsFor, providerUserIds } from '../providers/provider.service.js';
import type { AppealsQuery, CreateAppealBody, CreateReviewBody, PageQuery, TargetReviewsQuery } from './reviews.schemas.js';

type TargetType = 'customer' | 'technician' | 'company';
interface Target {
  type: TargetType;
  id: string;
}

const isDuplicateKey = (error: unknown) => (error as { code?: number })?.code === 11000;

/** The review target the signed-in user speaks for (customer / technician / company), if any. */
function ownTarget(user: AuthUser): Target | null {
  if (user.role === Role.Customer) return { type: 'customer', id: user.id };
  if (user.role === Role.Technician) return { type: 'technician', id: user.id };
  if (user.role === Role.CompanyAdmin && user.companyId) return { type: 'company', id: user.companyId };
  return null;
}

// ---------------------------------------------------------------- presenters

interface Author {
  id: string;
  name: string;
  avatar?: string;
}

/** Authors in one query; company admins are shown under their company's name and logo. */
async function loadAuthors(reviews: ReviewDocument[]): Promise<Map<string, Author>> {
  const ids = [...new Set(reviews.map((review) => String(review.authorId)))];
  const users = await UserModel.find({ _id: { $in: ids } }).select('name avatarKey role companyId').lean();
  const companyIds = users.filter((user) => user.role === Role.CompanyAdmin && user.companyId).map((user) => String(user.companyId));
  const companies = companyIds.length ? await CompanyModel.find({ _id: { $in: companyIds } }).select('name logoKey').lean() : [];
  const companyById = new Map(companies.map((company) => [String(company._id), company]));
  const authors = new Map<string, Author>();
  for (const user of users) {
    const company = user.role === Role.CompanyAdmin && user.companyId ? companyById.get(String(user.companyId)) : undefined;
    authors.set(String(user._id), {
      id: String(user._id),
      name: company?.name ?? user.name,
      avatar: getPublicUrl(company ? company.logoKey : user.avatarKey),
    });
  }
  return authors;
}

function toPublicReview(review: ReviewDocument, authors: Map<string, Author>) {
  return {
    id: review.id as string,
    code: review.code,
    rating: review.rating,
    text: review.text ?? undefined,
    author: authors.get(String(review.authorId)) ?? { id: String(review.authorId), name: 'Belwork user' },
    createdAt: review.createdAt,
  };
}

async function presentReviews(reviews: ReviewDocument[]) {
  const authors = await loadAuthors(reviews);
  return reviews.map((review) => toPublicReview(review, authors));
}

function reviewSnippet(review: ReviewDocument | null | undefined) {
  return review ? { code: review.code, rating: review.rating, text: review.text ?? undefined } : null;
}

function toPublicAppeal(appeal: ReviewAppealDocument, review: ReviewDocument | null | undefined) {
  return {
    id: appeal.id as string,
    code: appeal.code,
    category: appeal.category,
    description: appeal.description ?? '',
    status: appeal.status,
    review: reviewSnippet(review),
    createdAt: appeal.createdAt,
  };
}

async function reviewsById(ids: Array<Types.ObjectId | string>): Promise<Map<string, ReviewDocument>> {
  const reviews = await ReviewModel.find({ _id: { $in: [...new Set(ids.map(String))] } });
  return new Map(reviews.map((review) => [review.id as string, review]));
}

// ---------------------------------------------------------------- ratings

/** Recomputes average/count from visible reviews and writes it on the target's model(s). */
export async function recalculateRating(target: Target): Promise<void> {
  const [row] = await ReviewModel.aggregate<{ average: number; count: number }>([
    { $match: { 'target.type': target.type, 'target.id': new Types.ObjectId(target.id), status: 'visible' } },
    { $group: { _id: null, average: { $avg: '$rating' }, count: { $sum: 1 } } },
  ]);
  const rating = { average: row ? Math.round(row.average * 10) / 10 : 0, count: row?.count ?? 0 };
  if (target.type === 'customer') {
    await UserModel.updateOne({ _id: target.id }, { $set: { rating } });
  } else if (target.type === 'technician') {
    await Promise.all([
      UserModel.updateOne({ _id: target.id }, { $set: { rating } }),
      TechnicianProfileModel.updateOne({ userId: target.id }, { $set: { rating } }),
    ]);
  } else {
    await CompanyModel.updateOne({ _id: target.id }, { $set: { rating } });
  }
}

async function targetUserIds(target: Target): Promise<string[]> {
  if (target.type === 'customer') return [target.id];
  return providerUserIds({ type: target.type, id: target.id });
}

// ---------------------------------------------------------------- reviews

/** Reviews about the signed-in user (or their company), with the latest appeal per review. */
export async function listMyReviews(user: AuthUser, query: PageQuery) {
  const target = ownTarget(user);
  if (!target) return toPage([], query.page, query.limit, 0);
  const filter = { 'target.type': target.type, 'target.id': target.id };
  const [reviews, total] = await Promise.all([
    ReviewModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((query.page - 1) * query.limit)
      .limit(query.limit),
    ReviewModel.countDocuments(filter),
  ]);
  const [authors, appeals] = await Promise.all([
    loadAuthors(reviews),
    ReviewAppealModel.find({ reviewId: { $in: reviews.map((review) => review._id) } }).sort({ createdAt: -1 }),
  ]);
  const latestAppeal = new Map<string, ReviewAppealDocument>();
  for (const appeal of appeals) {
    const key = String(appeal.reviewId);
    if (!latestAppeal.has(key)) latestAppeal.set(key, appeal);
  }
  const items = reviews.map((review) => {
    const appeal = latestAppeal.get(review.id as string);
    return {
      ...toPublicReview(review, authors),
      status: review.status,
      appeal: appeal ? { id: appeal.id as string, code: appeal.code, status: appeal.status, category: appeal.category } : null,
    };
  });
  return toPage(items, query.page, query.limit, total);
}

export async function listTargetReviews(query: TargetReviewsQuery) {
  const filter: Record<string, unknown> = { 'target.type': query.targetType, 'target.id': query.targetId, status: 'visible' };
  const [reviews, total] = await Promise.all([
    ReviewModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((query.page - 1) * query.limit)
      .limit(query.limit),
    ReviewModel.countDocuments(filter),
  ]);
  return toPage(await presentReviews(reviews), query.page, query.limit, total);
}

/**
 * Two-way review after a completed job: the customer reviews the provider,
 * the technician / company admin reviews the customer. One review per side.
 */
export async function createReview(user: AuthUser, input: CreateReviewBody) {
  const job = await JobModel.findById(input.jobId);
  if (!job) throw notFound('Job not found');

  const isCustomer = user.role === Role.Customer && String(job.customerId) === user.id;
  const isProvider = (user.role === Role.Technician || user.role === Role.CompanyAdmin) && actsFor(user, job.provider);
  if (!isCustomer && !isProvider) throw notFound('Job not found');

  if (job.status !== JobStatus.Completed && job.status !== JobStatus.PaidOut) {
    throw conflict('You can review only after the job is completed');
  }
  if (isCustomer ? job.reviewedByCustomer : job.reviewedByProvider) throw conflict('You have already reviewed this job');

  const target: Target = isCustomer
    ? { type: job.provider.type === ProviderType.Company ? 'company' : 'technician', id: String(job.provider.id) }
    : { type: 'customer', id: String(job.customerId) };

  let review: ReviewDocument;
  try {
    review = await ReviewModel.create({
      code: await nextReviewCode(),
      jobId: job._id,
      authorId: user.id,
      authorRole: user.role,
      target,
      rating: input.rating,
      text: input.text || undefined,
    });
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('You have already reviewed this job');
    throw error;
  }

  await JobModel.updateOne({ _id: job._id }, { $set: isCustomer ? { reviewedByCustomer: true } : { reviewedByProvider: true } });
  await recalculateRating(target);

  const [presented] = await presentReviews([review]);
  await notifyUsers(await targetUserIds(target), {
    type: 'review_received',
    title: 'New review',
    body: `${presented?.author.name ?? 'Someone'} rated you ${input.rating}/5 for job ${job.code}.`,
    data: { reviewId: review.id as string, jobId: String(job._id) },
  });
  return presented!;
}

// ---------------------------------------------------------------- appeals

/** Only the review's target may appeal, once at a time. */
export async function createAppeal(user: AuthUser, reviewId: string, input: CreateAppealBody) {
  const review = await ReviewModel.findById(reviewId);
  if (!review) throw notFound('Review not found');
  const target = ownTarget(user);
  if (!target || !review.target || target.type !== review.target.type || target.id !== String(review.target.id)) {
    throw forbidden('Only the reviewed party can appeal this review');
  }
  if (review.status !== 'visible') throw conflict('This review has already been removed');
  if (await ReviewAppealModel.exists({ reviewId: review._id, status: 'open' })) {
    throw conflict('An appeal for this review is already open');
  }

  const appellant = await UserModel.findById(user.id).select('name').lean();
  const appeal = await ReviewAppealModel.create({
    code: await nextAppealCode(),
    reviewId: review._id,
    appellantId: user.id,
    appellantName: appellant?.name ?? 'Belwork user',
    appellantRole: target.type,
    category: input.category,
    description: input.description ?? '',
  });

  const admins = await UserModel.find({ role: Role.Admin, deletedAt: null }).select('_id').lean();
  await notifyUsers(
    admins.map((admin) => String(admin._id)),
    {
      type: 'review_appeal_submitted',
      title: 'New review appeal',
      body: `${appeal.appellantName} appealed review ${review.code}.`,
      data: { appealId: appeal.id as string, reviewId: review.id as string },
    },
  );
  return toPublicAppeal(appeal, review);
}

export async function listMyAppeals(user: AuthUser, query: PageQuery) {
  const filter = { appellantId: user.id };
  const [appeals, total] = await Promise.all([
    ReviewAppealModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((query.page - 1) * query.limit)
      .limit(query.limit),
    ReviewAppealModel.countDocuments(filter),
  ]);
  const reviews = await reviewsById(appeals.map((appeal) => appeal.reviewId));
  const items = appeals.map((appeal) => toPublicAppeal(appeal, reviews.get(String(appeal.reviewId))));
  return toPage(items, query.page, query.limit, total);
}

async function toAdminAppeal(appeal: ReviewAppealDocument, review: ReviewDocument | undefined, authors: Map<string, Author>) {
  return {
    ...toPublicAppeal(appeal, review),
    appellant: { id: String(appeal.appellantId), name: appeal.appellantName, role: appeal.appellantRole },
    review: review
      ? {
          id: review.id as string,
          code: review.code,
          rating: review.rating,
          text: review.text ?? undefined,
          status: review.status,
          author: authors.get(String(review.authorId)) ?? { id: String(review.authorId), name: 'Belwork user' },
          createdAt: review.createdAt,
        }
      : null,
    decidedAt: appeal.decidedAt ?? undefined,
  };
}

/** Super Admin appeal queue. */
export async function listAppeals(query: AppealsQuery) {
  const filter: Record<string, unknown> = {};
  if (query.status) filter.status = query.status;
  if (query.search) {
    const regex = new RegExp(query.search.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'i');
    filter.$or = [{ code: regex }, { appellantName: regex }];
  }
  const page = await paginate(ReviewAppealModel, filter, { page: query.page, limit: query.limit }, (appeal: ReviewAppealDocument) => appeal);
  const reviews = await reviewsById(page.items.map((appeal) => appeal.reviewId));
  const authors = await loadAuthors([...reviews.values()]);
  const items = await Promise.all(page.items.map((appeal) => toAdminAppeal(appeal, reviews.get(String(appeal.reviewId)), authors)));
  return { items, meta: page.meta };
}

/** Accept (remove the review, recompute the rating) or dismiss an open appeal. */
export async function resolveAppeal(adminId: string, appealId: string, decision: 'remove_review' | 'dismiss') {
  const appeal = await ReviewAppealModel.findById(appealId);
  if (!appeal) throw notFound('Appeal not found');
  if (appeal.status !== 'open') throw conflict('This appeal has already been decided');
  const review = await ReviewModel.findById(appeal.reviewId);
  if (!review && decision === 'remove_review') throw badRequest('The review no longer exists');

  if (decision === 'remove_review' && review) {
    review.status = 'removed';
    await review.save();
    if (review.target) await recalculateRating({ type: review.target.type, id: String(review.target.id) });
  }
  appeal.status = decision === 'remove_review' ? 'review_removed' : 'dismissed';
  appeal.decidedBy = new Types.ObjectId(adminId);
  appeal.decidedAt = new Date();
  await appeal.save();

  await notifyUsers([String(appeal.appellantId)], {
    type: 'review_appeal_decided',
    title: decision === 'remove_review' ? 'Appeal accepted' : 'Appeal rejected',
    body:
      decision === 'remove_review'
        ? `Your appeal ${appeal.code} was accepted and the review was removed.`
        : `Your appeal ${appeal.code} was reviewed and the review stays.`,
    data: { appealId: appeal.id as string, status: appeal.status },
  });

  const authors = review ? await loadAuthors([review]) : new Map<string, Author>();
  return toAdminAppeal(appeal, review ?? undefined, authors);
}
