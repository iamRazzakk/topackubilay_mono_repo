import { Types } from 'mongoose';
import { getPublicUrl, getSignedUrl } from '../../infra/storage/storage.js';
import { CompanyModel } from '../../models/company.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { ReviewModel } from '../../models/review.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { notFound } from '../../shared/errors.js';
import { escapeRegex, toPage, type Page } from '../../shared/http.js';
import { toEuros } from '../../shared/utils/money.js';
import { Role, UserStatus, type AuthUser } from '../auth/auth.types.js';
import { categoryNames, categoryRefs, fromPoint, type CategoryRef } from './technicians.service.js';
import type { ListArtisansQuery, ProjectsQuery } from './technicians.schemas.js';

/** Upper bound of providers ranked in memory per directory request. */
const MAX_CANDIDATES = 2000;
const DONE_STATUSES = [JobStatus.Completed, JobStatus.PaidOut];
const QUEUE_STATUSES = [JobStatus.EscrowFunded, JobStatus.Assigned, JobStatus.InProgress, JobStatus.EvidenceSubmitted];

interface LatLng {
  latitude: number;
  longitude: number;
}

interface Rating {
  average: number;
  count: number;
}

export interface ArtisanItem {
  id: string;
  type: 'technician' | 'company';
  name: string;
  avatar?: string;
  category?: string;
  categories: CategoryRef[];
  rating: Rating;
  priceFrom?: number;
  phone?: string;
  email?: string;
  address?: string;
  isVerified: boolean;
  completedJobs: number;
  distanceKm?: number;
}

function haversineKm(a: LatLng, b: LatLng): number {
  const rad = (deg: number) => (deg * Math.PI) / 180;
  const dLat = rad(b.latitude - a.latitude);
  const dLng = rad(b.longitude - a.longitude);
  const h = Math.sin(dLat / 2) ** 2 + Math.cos(rad(a.latitude)) * Math.cos(rad(b.latitude)) * Math.sin(dLng / 2) ** 2;
  return 6371 * 2 * Math.asin(Math.min(1, Math.sqrt(h)));
}

const distanceFrom = (origin: LatLng | null, point?: { coordinates?: number[] } | null): number | undefined => {
  const target = fromPoint(point);
  if (!origin || !target) return undefined;
  return Math.round(haversineKm(origin, target) * 10) / 10;
};

const pickRating = (...ratings: Array<{ average?: number | null; count?: number | null } | null | undefined>): Rating => {
  const found = ratings.find((rating) => (rating?.count ?? 0) > 0) ?? ratings[0];
  return { average: found?.average ?? 0, count: found?.count ?? 0 };
};

/** Search origin: explicit lat/lng, else the caller's saved location (user, technician profile, or company). */
async function originFor(user: AuthUser, lat?: number, lng?: number): Promise<LatLng | null> {
  if (lat !== undefined && lng !== undefined) return { latitude: lat, longitude: lng };
  const self = await UserModel.findById(user.id).select('location').lean();
  const own = fromPoint(self?.location);
  if (own) return own;
  if (user.role === Role.Technician) {
    const profile = await TechnicianProfileModel.findOne({ userId: user.id }).select('location').lean();
    return fromPoint(profile?.location);
  }
  if (user.companyId) {
    const company = await CompanyModel.findById(user.companyId).select('location').lean();
    return fromPoint(company?.location);
  }
  return null;
}

const providerTechnicianFilter: Record<string, unknown> = { role: Role.Technician, status: UserStatus.Active, deletedAt: null };
const providerCompanyFilter: Record<string, unknown> = { deletedAt: null, status: { $ne: 'inactive' }, 'verification.status': 'approved' };

async function technicianItems(origin: LatLng | null, categoryId?: string): Promise<ArtisanItem[]> {
  const profileFilter: Record<string, unknown> = {};
  if (categoryId) profileFilter.categories = new Types.ObjectId(categoryId);
  const users = await UserModel.find(providerTechnicianFilter).select('name email phone avatarKey address rating').limit(MAX_CANDIDATES).lean();
  if (!users.length) return [];
  const profiles = await TechnicianProfileModel.find({ ...profileFilter, userId: { $in: users.map((user) => user._id) } }).lean();
  const names = await categoryNames(profiles.flatMap((profile) => profile.categories));
  const byUser = new Map(users.map((user) => [String(user._id), user]));
  return profiles.flatMap((profile) => {
    const user = byUser.get(String(profile.userId));
    if (!user) return [];
    const categories = categoryRefs(profile.categories, names);
    const prices = profile.services.map((service) => service.priceCents);
    return [
      {
        id: String(user._id),
        type: 'technician' as const,
        name: user.name,
        avatar: getPublicUrl(user.avatarKey),
        category: categories[0]?.name,
        categories,
        rating: pickRating(profile.rating, user.rating),
        priceFrom: prices.length ? toEuros(Math.min(...prices)) : undefined,
        phone: user.phone ?? undefined,
        email: user.email,
        address: user.address ?? undefined,
        isVerified: true,
        completedJobs: profile.completedJobs ?? 0,
        distanceKm: distanceFrom(origin, profile.location ?? user.location),
      },
    ];
  });
}

async function companyItems(origin: LatLng | null, categoryId?: string): Promise<ArtisanItem[]> {
  const filter: Record<string, unknown> = { ...providerCompanyFilter };
  if (categoryId) filter.categories = new Types.ObjectId(categoryId);
  const companies = await CompanyModel.find(filter).limit(MAX_CANDIDATES).lean();
  const names = await categoryNames(companies.flatMap((company) => company.categories));
  return companies.map((company) => {
    const categories = categoryRefs(company.categories, names);
    return {
      id: String(company._id),
      type: 'company' as const,
      name: company.name,
      avatar: getPublicUrl(company.logoKey),
      category: categories[0]?.name,
      categories,
      rating: pickRating(company.rating),
      phone: company.phone ?? undefined,
      email: company.email,
      address: company.address ?? undefined,
      isVerified: true,
      completedJobs: company.completedJobs ?? 0,
      distanceKm: distanceFrom(origin, company.location),
    };
  });
}

/** Combined directory of active technicians and verified companies, nearest first. */
export async function listArtisans(user: AuthUser, input: ListArtisansQuery): Promise<Page<ArtisanItem>> {
  const origin = await originFor(user, input.lat, input.lng);
  const [technicians, companies] = await Promise.all([
    input.type === 'company' ? [] : technicianItems(origin, input.categoryId),
    input.type === 'technician' ? [] : companyItems(origin, input.categoryId),
  ]);
  let items = [...technicians, ...companies];
  if (input.search) {
    const regex = new RegExp(escapeRegex(input.search), 'i');
    items = items.filter((item) => regex.test(item.name) || item.categories.some((category) => regex.test(category.name)));
  }
  items.sort(
    (a, b) =>
      (a.distanceKm ?? Number.POSITIVE_INFINITY) - (b.distanceKm ?? Number.POSITIVE_INFINITY) ||
      b.rating.average - a.rating.average ||
      a.name.localeCompare(b.name),
  );
  const start = (input.page - 1) * input.limit;
  return toPage(items.slice(start, start + input.limit), input.page, input.limit, items.length);
}

async function jobCounts(type: string, id: string) {
  const provider = { 'provider.type': type, 'provider.id': new Types.ObjectId(id) };
  const queued: Record<string, unknown> = { ...provider, status: { $in: QUEUE_STATUSES } };
  const done: Record<string, unknown> = { ...provider, status: { $in: DONE_STATUSES } };
  const [inQueue, projectsCompleted] = await Promise.all([JobModel.countDocuments(queued), JobModel.countDocuments(done)]);
  return { inQueue, projectsCompleted };
}

export async function getArtisan(user: AuthUser, type: 'technician' | 'company', id: string, lat?: number, lng?: number) {
  const origin = await originFor(user, lat, lng);
  if (type === ProviderType.Technician) {
    const technician = await UserModel.findOne({ _id: id, ...providerTechnicianFilter }).lean();
    const profile = technician ? await TechnicianProfileModel.findOne({ userId: id }).lean() : null;
    if (!technician || !profile) throw notFound('Artisan not found');
    const names = await categoryNames(profile.categories);
    const categories = categoryRefs(profile.categories, names);
    const prices = profile.services.map((service) => service.priceCents);
    return {
      id,
      type,
      name: technician.name,
      avatar: getPublicUrl(technician.avatarKey),
      email: technician.email,
      phone: technician.phone ?? undefined,
      bio: technician.bio ?? undefined,
      address: technician.address ?? undefined,
      category: categories[0]?.name,
      categories,
      rating: pickRating(profile.rating, technician.rating),
      priceFrom: prices.length ? toEuros(Math.min(...prices)) : undefined,
      isVerified: true,
      openHour: profile.openHour,
      closeHour: profile.closeHour,
      dispatchZoneKm: profile.dispatchZoneKm,
      ...(await jobCounts(type, id)),
      services: profile.services.map((service) => ({
        id: String(service._id),
        name: service.name,
        price: toEuros(service.priceCents),
        level: service.level ?? 'regular',
      })),
      distanceKm: distanceFrom(origin, profile.location ?? technician.location),
    };
  }

  const company = await CompanyModel.findOne({ _id: id, ...providerCompanyFilter }).lean();
  if (!company) throw notFound('Artisan not found');
  const names = await categoryNames(company.categories);
  const categories = categoryRefs(company.categories, names);
  return {
    id,
    type,
    name: company.name,
    avatar: getPublicUrl(company.logoKey),
    email: company.email,
    phone: company.phone ?? undefined,
    bio: company.bio ?? undefined,
    address: company.address ?? undefined,
    category: categories[0]?.name,
    categories,
    rating: pickRating(company.rating),
    isVerified: true,
    dispatchZoneKm: company.dispatchZoneKm,
    ...(await jobCounts(type, id)),
    services: [],
    distanceKm: distanceFrom(origin, company.location),
  };
}

/** Completed jobs of a provider (portfolio), newest first. */
export async function listArtisanProjects(type: 'technician' | 'company', id: string, input: ProjectsQuery) {
  const filter: Record<string, unknown> = { 'provider.type': type, 'provider.id': new Types.ObjectId(id), status: { $in: DONE_STATUSES } };
  const [jobs, total] = await Promise.all([
    JobModel.find(filter)
      .sort({ completedAt: -1, createdAt: -1 })
      .skip((input.page - 1) * input.limit)
      .limit(input.limit)
      .select('title description startedAt completedAt status evidence')
      .lean(),
    JobModel.countDocuments(filter),
  ]);
  const reviews = await ReviewModel.find({
    jobId: { $in: jobs.map((job) => job._id) },
    'target.type': type,
    'target.id': id,
    status: 'visible',
  })
    .select('jobId rating text')
    .lean();
  const reviewByJob = new Map(reviews.map((review) => [String(review.jobId), review]));
  const items = jobs.map((job) => {
    const review = reviewByJob.get(String(job._id));
    return {
      id: String(job._id),
      title: job.title,
      description: job.description ?? undefined,
      startedAt: job.startedAt ?? undefined,
      completedAt: job.completedAt ?? undefined,
      status: job.status,
      photos: (job.evidence ?? []).flatMap((evidence) => evidence.photoKeys ?? []).map((key) => getSignedUrl(key, 3600)),
      rating: review?.rating,
      review: review?.text ?? undefined,
    };
  });
  return toPage(items, input.page, input.limit, total);
}
