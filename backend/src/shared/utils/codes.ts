import { nextSequence } from '../../models/catalog.model.js';

/** Human-readable sequential codes: JOB-2026-000002, RV-000001, APP-00001, INV-2026-1. */
export async function nextJobCode(): Promise<string> {
  const year = new Date().getUTCFullYear();
  const seq = await nextSequence(`job:${year}`);
  return `JOB-${year}-${String(seq).padStart(6, '0')}`;
}

export async function nextReviewCode(): Promise<string> {
  return `RV-${String(await nextSequence('review')).padStart(6, '0')}`;
}

export async function nextAppealCode(): Promise<string> {
  return `APP-${String(await nextSequence('appeal')).padStart(5, '0')}`;
}

export async function nextInvoiceNumber(): Promise<string> {
  const year = new Date().getUTCFullYear();
  return `INV-${year}-${await nextSequence(`invoice:${year}`)}`;
}
