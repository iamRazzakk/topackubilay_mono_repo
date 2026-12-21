import bcrypt from 'bcryptjs';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { ServiceCategoryModel, SiteContentModel, ContentType } from '../../models/catalog.model.js';
import { SubscriptionPackageModel } from '../../models/subscription.model.js';
import { UserModel } from '../../models/user.model.js';
import { Role, UserStatus } from '../../modules/auth/auth.types.js';

const DEFAULT_CATEGORIES = [
  { name: 'Certified plumbers', startingRateCents: 6500 },
  { name: 'Electricians', startingRateCents: 7000 },
  { name: 'Heating & boilers', startingRateCents: 8000 },
  { name: 'Roofing', startingRateCents: 7500 },
  { name: 'Painting', startingRateCents: 4500 },
  { name: 'Locksmiths', startingRateCents: 6000 },
];

/** Idempotent first-boot data; safe on every start and on every replica. */
export async function seedDatabase(): Promise<void> {
  if (env.SEED_ADMIN_EMAIL && env.SEED_ADMIN_PASSWORD) {
    const hasAdmin = await UserModel.exists({ role: Role.Admin });
    if (!hasAdmin) {
      await UserModel.updateOne(
        { email: env.SEED_ADMIN_EMAIL.toLowerCase() },
        {
          $setOnInsert: {
            name: 'Super Admin',
            email: env.SEED_ADMIN_EMAIL.toLowerCase(),
            passwordHash: await bcrypt.hash(env.SEED_ADMIN_PASSWORD, 12),
            role: Role.Admin,
            status: UserStatus.Active,
          },
        },
        { upsert: true },
      );
      logger.info({ email: env.SEED_ADMIN_EMAIL }, 'Seeded Super Admin');
    }
  }

  if ((await ServiceCategoryModel.estimatedDocumentCount()) === 0) {
    await ServiceCategoryModel.insertMany(
      DEFAULT_CATEGORIES.map((category, index) => ({ ...category, nameLower: category.name.toLowerCase(), sortOrder: index })),
      { ordered: false },
    ).catch(() => undefined);
  }

  for (const type of ContentType) {
    await SiteContentModel.updateOne({ type }, { $setOnInsert: { type, content: '' } }, { upsert: true });
  }

  const packages = [
    { packageId: 'free', name: 'Free', priceCents: 0, audience: 'customer', features: ['Register up to 3 assets', '20 chat messages per day'] },
    {
      packageId: 'premium',
      name: 'Premium',
      priceCents: 499,
      audience: 'customer',
      features: ['Unlimited assets', 'Unlimited chat', 'Priority dispatch'],
    },
  ];
  for (const item of packages) {
    await SubscriptionPackageModel.updateOne({ packageId: item.packageId }, { $setOnInsert: { ...item, interval: 'monthly', durationMonths: 1 } }, { upsert: true });
  }
}
