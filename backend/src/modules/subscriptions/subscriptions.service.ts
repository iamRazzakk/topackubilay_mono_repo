import { Types } from 'mongoose';
import type Stripe from 'stripe';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { getPublicUrl } from '../../infra/storage/storage.js';
import {
  SubscriptionModel,
  SubscriptionPackageModel,
  type SubscriptionDocument,
  type SubscriptionPackageDocument,
} from '../../models/subscription.model.js';
import { UserModel } from '../../models/user.model.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import { badRequest, conflict, forbidden, notFound } from '../../shared/errors.js';
import { toCents, toEuros } from '../../shared/utils/money.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { createEphemeralKey, ensureStripeCustomer, publishableKey, assertStripeConfigured } from '../payments/stripeCustomer.js';
import { getSetting, updatePlatformSettings } from '../settings/platformSettings.js';
import { FREE_ASSET_LIMIT, FREE_DAILY_MESSAGE_LIMIT, hasPremium } from './entitlements.js';
import type { CreatePackageBody, ListSubscribersQuery, UpdatePackageBody } from './subscriptions.schemas.js';
import { searchRegex, toPage } from '../../shared/http.js';

export const ACTIVE_STATUSES = ['active', 'trialing'];

const audienceOf = (role: string): 'customer' | 'technician' | 'company' | null =>
  role === Role.Customer ? 'customer' : role === Role.Technician ? 'technician' : role === Role.CompanyAdmin ? 'company' : null;

// ---------- Packages ----------

async function packageStats(packageIds: Types.ObjectId[]) {
  const rows = await SubscriptionModel.aggregate<{ _id: Types.ObjectId; count: number; userIds: Types.ObjectId[] }>([
    { $match: { packageId: { $in: packageIds }, status: { $in: ACTIVE_STATUSES } } },
    { $sort: { createdAt: -1 } },
    { $group: { _id: '$packageId', count: { $sum: 1 }, userIds: { $push: '$userId' } } },
    { $project: { count: 1, userIds: { $slice: ['$userIds', 5] } } },
  ]);
  const userIds = rows.flatMap((row) => row.userIds);
  const users = userIds.length ? await UserModel.find({ _id: { $in: userIds } }).select('avatarKey').lean() : [];
  const avatars = new Map(users.map((user) => [String(user._id), getPublicUrl(user.avatarKey)]));
  return new Map(
    rows.map((row) => [
      String(row._id),
      {
        activeUsers: row.count,
        activeUserAvatars: row.userIds.map((id) => avatars.get(String(id))).filter((url): url is string => Boolean(url)),
      },
    ]),
  );
}

export function toPublicPackage(pkg: SubscriptionPackageDocument, stats?: { activeUsers: number; activeUserAvatars: string[] }) {
  return {
    id: pkg.id as string,
    packageId: pkg.packageId,
    name: pkg.name,
    price: toEuros(pkg.priceCents),
    currency: (pkg.currency ?? 'eur').toUpperCase(),
    audience: pkg.audience,
    interval: pkg.interval,
    durationMonths: pkg.durationMonths,
    features: pkg.features,
    isActive: pkg.isActive,
    activeUsers: stats?.activeUsers ?? 0,
    activeUserAvatars: stats?.activeUserAvatars ?? [],
  };
}

/**
 * Admin: every package. Everyone else: only the active packages of their own audience
 * (customer / technician / company), the same rule checkout enforces; other roles get none.
 */
export async function listPackages(user: AuthUser) {
  let filter: Record<string, unknown> = {};
  if (user.role !== Role.Admin) {
    const audience = audienceOf(user.role);
    if (!audience) return [];
    filter = { isActive: true, audience };
  }
  const packages = await SubscriptionPackageModel.find(filter).sort({ audience: 1, priceCents: 1, createdAt: 1 });
  const stats = await packageStats(packages.map((pkg) => pkg._id));
  return packages.map((pkg) => toPublicPackage(pkg, stats.get(pkg.id as string)));
}

const slugify = (value: string) =>
  value
    .toLowerCase()
    .normalize('NFKD')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 50) || 'package';

function recurringOf(pkg: Pick<SubscriptionPackageDocument, 'interval' | 'durationMonths'>): Stripe.PriceCreateParams.Recurring {
  if (pkg.interval === 'yearly') return { interval: 'year', interval_count: 1 };
  return { interval: 'month', interval_count: pkg.durationMonths ?? 1 };
}

/** Creates the Stripe Product (once) and a new Price for a paid package. */
async function syncStripePrice(pkg: SubscriptionPackageDocument): Promise<void> {
  if (!stripeConfigured || pkg.priceCents <= 0) return;
  if (!pkg.stripeProductId) {
    const product = await stripe.products.create(
      { name: pkg.name, metadata: { packageId: pkg.packageId, id: pkg.id as string } },
      { idempotencyKey: `product:${pkg.id as string}` },
    );
    pkg.stripeProductId = product.id;
  }
  const previous = pkg.stripePriceId;
  const price = await stripe.prices.create({
    product: pkg.stripeProductId,
    unit_amount: pkg.priceCents,
    currency: pkg.currency ?? 'eur',
    recurring: recurringOf(pkg),
    metadata: { packageId: pkg.packageId },
  });
  pkg.stripePriceId = price.id;
  await pkg.save();
  if (previous) await stripe.prices.update(previous, { active: false }).catch(() => undefined);
}

export async function createPackage(body: CreatePackageBody) {
  const packageId = body.packageId ?? `${slugify(body.name)}-${body.audience}`;
  if (await SubscriptionPackageModel.exists({ packageId })) throw conflict('A package with this id already exists');
  const pkg = await SubscriptionPackageModel.create({
    packageId,
    name: body.name,
    priceCents: toCents(body.price),
    audience: body.audience,
    interval: body.interval,
    durationMonths: body.durationMonths,
    features: body.features,
    isActive: body.isActive,
  });
  try {
    await syncStripePrice(pkg);
  } catch (error) {
    logger.error({ err: error, packageId }, 'Stripe product/price creation failed');
    await pkg.deleteOne();
    throw badRequest('The package could not be created in Stripe. Check the Stripe configuration and try again.');
  }
  return toPublicPackage(pkg);
}

async function loadPackage(id: string): Promise<SubscriptionPackageDocument> {
  const pkg = Types.ObjectId.isValid(id) ? await SubscriptionPackageModel.findById(id) : await SubscriptionPackageModel.findOne({ packageId: id });
  if (!pkg) throw notFound('Package not found');
  return pkg;
}

export async function updatePackage(id: string, body: UpdatePackageBody) {
  const pkg = await loadPackage(id);
  const priceCents = body.price !== undefined ? toCents(body.price) : pkg.priceCents;
  const priceChanged =
    priceCents !== pkg.priceCents ||
    (body.interval !== undefined && body.interval !== pkg.interval) ||
    (body.durationMonths !== undefined && body.durationMonths !== pkg.durationMonths);
  const nameChanged = body.name !== undefined && body.name !== pkg.name;

  if (body.name !== undefined) pkg.name = body.name;
  if (body.audience !== undefined) pkg.audience = body.audience;
  if (body.interval !== undefined) pkg.interval = body.interval;
  if (body.durationMonths !== undefined) pkg.durationMonths = body.durationMonths;
  if (body.features !== undefined) pkg.features = body.features;
  if (body.isActive !== undefined) pkg.isActive = body.isActive;
  pkg.priceCents = priceCents;
  await pkg.save();

  if (stripeConfigured) {
    try {
      // Prices are immutable: a changed price / interval gets a new Price.
      if (pkg.priceCents > 0 && (priceChanged || !pkg.stripePriceId)) await syncStripePrice(pkg);
      if (pkg.stripeProductId && (nameChanged || body.isActive !== undefined)) {
        await stripe.products.update(pkg.stripeProductId, { name: pkg.name, active: pkg.isActive });
      }
    } catch (error) {
      logger.error({ err: error, packageId: pkg.packageId }, 'Stripe package sync failed');
      throw badRequest('The package was saved but could not be synced with Stripe. Try saving again.');
    }
  }
  return toPublicPackage(pkg, (await packageStats([pkg._id])).get(pkg.id as string));
}

export async function deactivatePackage(id: string) {
  const pkg = await loadPackage(id);
  pkg.isActive = false;
  await pkg.save();
  if (stripeConfigured && pkg.stripeProductId) {
    await stripe.products.update(pkg.stripeProductId, { active: false }).catch((error: unknown) => logger.warn({ err: error }, 'Stripe product deactivate failed'));
  }
  return toPublicPackage(pkg);
}

// ---------- Settings ----------

export async function subscriptionSettings() {
  return { enabled: await getSetting('subscriptions.enabled') };
}

export async function updateSubscriptionSettings(enabled: boolean) {
  const settings = await updatePlatformSettings({ 'subscriptions.enabled': enabled });
  return { enabled: settings['subscriptions.enabled'] };
}

// ---------- Subscriber ----------

function toPublicSubscription(subscription: SubscriptionDocument) {
  return {
    id: subscription.id as string,
    packageId: String(subscription.packageId),
    status: subscription.status,
    currentPeriodEnd: subscription.currentPeriodEnd ?? undefined,
    cancelAtPeriodEnd: subscription.cancelAtPeriodEnd,
    stripeSubscriptionId: subscription.stripeSubscriptionId ?? undefined,
    createdAt: subscription.createdAt,
  };
}

async function currentSubscription(userId: string): Promise<SubscriptionDocument | null> {
  const active = await SubscriptionModel.findOne({ userId, status: { $in: ACTIVE_STATUSES } }).sort({ createdAt: -1 });
  if (active) return active;
  return SubscriptionModel.findOne({ userId, status: { $in: ['past_due'] } }).sort({ createdAt: -1 });
}

export async function mySubscription(user: AuthUser) {
  const [subscription, enabled, premium] = await Promise.all([currentSubscription(user.id), getSetting('subscriptions.enabled'), hasPremium(user.id)]);
  const pkg = subscription ? await SubscriptionPackageModel.findById(subscription.packageId) : null;
  const limited = enabled && !premium;
  return {
    enabled,
    subscription: subscription ? toPublicSubscription(subscription) : null,
    package: pkg ? toPublicPackage(pkg) : null,
    entitlements: {
      premium,
      tier: premium ? 'premium' : 'free',
      maxAssets: limited ? FREE_ASSET_LIMIT : null,
      dailyMessages: limited ? FREE_DAILY_MESSAGE_LIMIT : null,
      features: pkg?.features ?? [],
    },
  };
}

/** Checks the package can be bought by this user and that it has a Stripe Price. */
async function purchasablePackage(user: AuthUser, packageRef: string): Promise<SubscriptionPackageDocument> {
  assertStripeConfigured();
  if (!(await getSetting('subscriptions.enabled'))) throw badRequest('Subscriptions are currently disabled');
  const pkg = await loadPackage(packageRef);
  if (!pkg.isActive) throw notFound('Package not found');
  const audience = audienceOf(user.role);
  if (!audience || pkg.audience !== audience) throw forbidden('This package is not available for your account type');
  if (pkg.priceCents <= 0) throw badRequest('The free package needs no checkout');
  if (await SubscriptionModel.exists({ userId: user.id, status: { $in: ACTIVE_STATUSES } })) {
    throw conflict('You already have an active subscription. Manage it from the billing portal.');
  }
  if (!pkg.stripePriceId) await syncStripePrice(pkg);
  if (!pkg.stripePriceId) throw badRequest('This package is not available for purchase yet');
  return pkg;
}

/** PaymentSheet flow (app): incomplete subscription + the first invoice's client secret. */
export async function startCheckout(user: AuthUser, packageRef: string) {
  const pkg = await purchasablePackage(user, packageRef);
  const customerId = await ensureStripeCustomer(user.id);
  const subscription = await stripe.subscriptions.create({
    customer: customerId,
    items: [{ price: pkg.stripePriceId! }],
    payment_behavior: 'default_incomplete',
    payment_settings: { save_default_payment_method: 'on_subscription' },
    expand: ['latest_invoice.confirmation_secret'],
    metadata: { userId: user.id, packageId: pkg.id as string },
  });
  const invoice = subscription.latest_invoice;
  const clientSecret = invoice && typeof invoice !== 'string' ? (invoice.confirmation_secret?.client_secret ?? '') : '';

  await SubscriptionModel.updateOne(
    { stripeSubscriptionId: subscription.id },
    {
      $set: {
        userId: new Types.ObjectId(user.id),
        packageId: pkg._id,
        stripeCustomerId: customerId,
        status: subscription.status,
        currentPeriodEnd: periodEndOf(subscription),
        cancelAtPeriodEnd: subscription.cancel_at_period_end,
      },
    },
    { upsert: true },
  );

  return {
    subscriptionId: subscription.id,
    clientSecret,
    ephemeralKey: await createEphemeralKey(customerId),
    customerId,
    publishableKey: publishableKey(),
  };
}

/** Hosted Checkout (web). */
export async function startCheckoutSession(user: AuthUser, input: { packageId: string; successUrl?: string; cancelUrl?: string }) {
  const pkg = await purchasablePackage(user, input.packageId);
  const customerId = await ensureStripeCustomer(user.id);
  const base = user.role === Role.CompanyAdmin ? env.DASHBOARD_URL.replace(/\/+$/, '') + '/company' : env.DASHBOARD_URL.replace(/\/+$/, '');
  const session = await stripe.checkout.sessions.create({
    mode: 'subscription',
    customer: customerId,
    client_reference_id: user.id,
    line_items: [{ price: pkg.stripePriceId!, quantity: 1 }],
    success_url: input.successUrl ?? `${base}?subscription=success`,
    cancel_url: input.cancelUrl ?? `${base}?subscription=cancelled`,
    subscription_data: { metadata: { userId: user.id, packageId: pkg.id as string } },
  });
  if (!session.url) throw badRequest('Stripe did not return a checkout URL');
  return { url: session.url };
}

export async function cancelMySubscription(user: AuthUser) {
  const subscription = await SubscriptionModel.findOne({ userId: user.id, status: { $in: [...ACTIVE_STATUSES, 'past_due'] } }).sort({ createdAt: -1 });
  if (!subscription) throw notFound('You have no active subscription');
  if (subscription.stripeSubscriptionId) {
    assertStripeConfigured();
    const updated = await stripe.subscriptions.update(subscription.stripeSubscriptionId, { cancel_at_period_end: true });
    subscription.cancelAtPeriodEnd = updated.cancel_at_period_end;
    subscription.currentPeriodEnd = periodEndOf(updated) ?? subscription.currentPeriodEnd;
  } else {
    subscription.cancelAtPeriodEnd = true;
  }
  await subscription.save();
  return toPublicSubscription(subscription);
}

export async function billingPortal(user: AuthUser, returnUrl?: string) {
  assertStripeConfigured();
  const account = await UserModel.findById(user.id).select('stripeCustomerId').lean();
  if (!account?.stripeCustomerId) throw badRequest('No billing account yet. Subscribe to a package first.');
  const fallback = user.role === Role.CompanyAdmin ? `${env.DASHBOARD_URL.replace(/\/+$/, '')}/company` : env.APP_DEEP_LINK_URL;
  const session = await stripe.billingPortal.sessions.create({ customer: account.stripeCustomerId, return_url: returnUrl ?? fallback });
  return { url: session.url };
}

// ---------- Stripe sync (webhooks, expiry check) ----------

export function periodEndOf(subscription: Stripe.Subscription): Date | undefined {
  const fromItem = subscription.items?.data?.[0]?.current_period_end;
  const legacy = (subscription as unknown as { current_period_end?: number }).current_period_end;
  const seconds = fromItem ?? legacy;
  return seconds ? new Date(seconds * 1000) : undefined;
}

/** Upserts the local copy of a Stripe subscription (user by metadata or stripeCustomerId, package by price). */
export async function syncSubscriptionFromStripe(subscription: Stripe.Subscription, overrideStatus?: string): Promise<void> {
  const customerId = typeof subscription.customer === 'string' ? subscription.customer : subscription.customer.id;
  const existing = await SubscriptionModel.findOne({ stripeSubscriptionId: subscription.id });

  let userId = existing?.userId ? String(existing.userId) : undefined;
  if (!userId && subscription.metadata?.userId && Types.ObjectId.isValid(subscription.metadata.userId)) userId = subscription.metadata.userId;
  if (!userId) {
    const user = await UserModel.findOne({ stripeCustomerId: customerId }).select('_id').lean();
    userId = user ? String(user._id) : undefined;
  }

  const priceId = subscription.items?.data?.[0]?.price?.id;
  let packageId = priceId ? (await SubscriptionPackageModel.findOne({ stripePriceId: priceId }).select('_id').lean())?._id : undefined;
  if (!packageId && subscription.metadata?.packageId && Types.ObjectId.isValid(subscription.metadata.packageId)) {
    packageId = new Types.ObjectId(subscription.metadata.packageId);
  }
  packageId ??= existing?.packageId ?? undefined;

  if (!userId || !packageId) {
    logger.warn({ subscriptionId: subscription.id, customerId, priceId }, 'Stripe subscription without a known user or package');
    return;
  }

  await SubscriptionModel.updateOne(
    { stripeSubscriptionId: subscription.id },
    {
      $set: {
        userId: new Types.ObjectId(userId),
        packageId,
        stripeCustomerId: customerId,
        status: overrideStatus ?? subscription.status,
        currentPeriodEnd: periodEndOf(subscription),
        cancelAtPeriodEnd: Boolean(subscription.cancel_at_period_end),
      },
    },
    { upsert: true },
  );
}

// ---------- Admin: subscribers ----------

const STATUS_GROUPS: Record<ListSubscribersQuery['status'] & string, string[]> = {
  active: ACTIVE_STATUSES,
  past_due: ['past_due', 'unpaid'],
  canceled: ['canceled', 'incomplete_expired'],
  incomplete: ['incomplete'],
};

/** Every subscription with its user and package, newest first, for the dashboard. */
export async function listSubscribers(input: ListSubscribersQuery) {
  const filter: Record<string, unknown> = {};
  if (input.status) filter.status = { $in: STATUS_GROUPS[input.status] };

  if (input.packageId || input.audience) {
    const pkgFilter: Record<string, unknown> = {};
    if (input.packageId) pkgFilter._id = input.packageId;
    if (input.audience) pkgFilter.audience = input.audience;
    const pkgIds = await SubscriptionPackageModel.find(pkgFilter).distinct('_id');
    filter.packageId = { $in: pkgIds };
  }

  const search = searchRegex(input.search);
  if (search) {
    const userIds = await UserModel.find({ $or: [{ name: search }, { email: search }] }).distinct('_id');
    filter.userId = { $in: userIds };
  }

  const [docs, total] = await Promise.all([
    SubscriptionModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((input.page - 1) * input.limit)
      .limit(input.limit),
    SubscriptionModel.countDocuments(filter),
  ]);

  const [users, packages] = await Promise.all([
    UserModel.find({ _id: { $in: docs.map((doc) => doc.userId) } }).select('name email role avatarKey deletedAt').lean(),
    SubscriptionPackageModel.find({ _id: { $in: docs.map((doc) => doc.packageId) } }),
  ]);
  const userById = new Map(users.map((user) => [String(user._id), user]));
  const pkgById = new Map(packages.map((pkg) => [String(pkg._id), pkg]));

  const items = docs.map((doc) => {
    const user = userById.get(String(doc.userId));
    const pkg = pkgById.get(String(doc.packageId));
    return {
      ...toPublicSubscription(doc),
      user: user
        ? {
            id: String(user._id),
            name: user.name,
            email: user.email,
            role: user.role,
            avatar: getPublicUrl(user.avatarKey),
            deleted: Boolean(user.deletedAt),
          }
        : null,
      package: pkg
        ? { id: pkg.id as string, name: pkg.name, audience: pkg.audience, price: toEuros(pkg.priceCents), interval: pkg.interval }
        : null,
    };
  });
  return toPage(items, input.page, input.limit, total);
}

/**
 * Admin: one subscription in full: the subscriber (with the services a technician
 * or company offers) and the package they bought, plus their earlier subscriptions.
 */
export async function getSubscriber(id: string) {
  const subscription = await SubscriptionModel.findById(id);
  if (!subscription) throw notFound('Subscription not found');
  const [user, pkg, history] = await Promise.all([
    UserModel.findById(subscription.userId).lean(),
    SubscriptionPackageModel.findById(subscription.packageId),
    SubscriptionModel.find({ userId: subscription.userId, _id: { $ne: subscription._id } }).sort({ createdAt: -1 }).limit(10),
  ]);

  let services: { name: string; category?: string; price: number; level: string }[] = [];
  let categoryIds: Types.ObjectId[] = [];
  let company: { id: string; name: string } | undefined;
  let rating: { average: number; count: number } | undefined;
  let completedJobs: number | undefined;
  if (user?.role === Role.Technician) {
    const profile = await TechnicianProfileModel.findOne({ userId: user._id }).lean();
    if (profile) {
      categoryIds = [...(profile.categories ?? []), ...(profile.services ?? []).flatMap((service) => (service.categoryId ? [service.categoryId] : []))];
      rating = { average: profile.rating?.average ?? 0, count: profile.rating?.count ?? 0 };
      completedJobs = profile.completedJobs ?? 0;
      services = (profile.services ?? []).map((service) => ({
        name: service.name,
        category: service.categoryId ? String(service.categoryId) : undefined,
        price: toEuros(service.priceCents),
        level: service.level ?? 'regular',
      }));
    }
  } else if (user?.role === Role.CompanyAdmin && user.companyId) {
    const found = await CompanyModel.findById(user.companyId).lean();
    if (found) {
      company = { id: String(found._id), name: found.name };
      categoryIds = found.categories ?? [];
    }
  }
  const categories = categoryIds.length
    ? await ServiceCategoryModel.find({ _id: { $in: categoryIds } }).select('name').lean()
    : [];
  const categoryName = new Map(categories.map((category) => [String(category._id), category.name]));
  const ownCategoryIds = new Set(categoryIds.map(String));

  return {
    ...toPublicSubscription(subscription),
    user: user
      ? {
          id: String(user._id),
          name: user.name,
          email: user.email,
          phone: user.phone ?? undefined,
          address: user.address ?? undefined,
          role: user.role,
          avatar: getPublicUrl(user.avatarKey),
          deleted: Boolean(user.deletedAt),
          joinedAt: user.createdAt,
          company,
          rating,
          completedJobs,
          categories: [...ownCategoryIds].map((key) => categoryName.get(key)).filter((name): name is string => Boolean(name)),
          services: services.map((service) => ({ ...service, category: service.category ? categoryName.get(service.category) : undefined })),
        }
      : null,
    package: pkg ? toPublicPackage(pkg) : null,
    history: history.map(toPublicSubscription),
  };
}
