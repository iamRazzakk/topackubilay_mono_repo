import { GrantModel, type GrantDocument } from '../../models/catalog.model.js';
import { notFound } from '../../shared/errors.js';
import { toCents, toEuros } from '../../shared/utils/money.js';
import type { CreateGrantBody, ListGrantsQuery, UpdateGrantBody } from './catalog.schemas.js';

export function toPublicGrant(grant: GrantDocument) {
  return {
    id: grant.id as string,
    amount: toEuros(grant.amountCents),
    title: grant.title,
    subtitle: grant.subtitle ?? undefined,
    learnMoreUrl: grant.learnMoreUrl ?? undefined,
    category: grant.category,
    subsidyFor: grant.subsidyFor ?? undefined,
    createdAt: grant.createdAt,
  };
}

export async function listGrants(input: ListGrantsQuery) {
  const filter = input.category ? { category: input.category } : {};
  const grants = await GrantModel.find(filter).sort({ createdAt: -1 }).limit(500);
  return grants.map(toPublicGrant);
}

export async function createGrant(input: CreateGrantBody) {
  const grant = await GrantModel.create({
    amountCents: toCents(input.amount),
    title: input.title,
    subtitle: input.subtitle,
    learnMoreUrl: input.learnMoreUrl,
    category: input.category,
    subsidyFor: input.subsidyFor,
  });
  return toPublicGrant(grant);
}

export async function updateGrant(id: string, input: UpdateGrantBody) {
  const grant = await GrantModel.findById(id);
  if (!grant) throw notFound('Grant not found');
  if (input.amount !== undefined) grant.amountCents = toCents(input.amount);
  if (input.title !== undefined) grant.title = input.title;
  if (input.subtitle !== undefined) grant.subtitle = input.subtitle;
  if (input.learnMoreUrl !== undefined) grant.set('learnMoreUrl', input.learnMoreUrl || undefined);
  if (input.category !== undefined) grant.category = input.category;
  if (input.subsidyFor !== undefined) grant.subsidyFor = input.subsidyFor;
  await grant.save();
  return toPublicGrant(grant);
}

export async function deleteGrant(id: string): Promise<void> {
  const grant = await GrantModel.findByIdAndDelete(id);
  if (!grant) throw notFound('Grant not found');
}
