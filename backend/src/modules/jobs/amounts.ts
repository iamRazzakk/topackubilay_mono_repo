import type { JobDocument } from '../../models/job.model.js';
import { conflict } from '../../shared/errors.js';

/** The job's money breakdown (always set at creation; typed optional by Mongoose). */
export function amountsOf(job: Pick<JobDocument, 'amounts' | 'code'>): NonNullable<JobDocument['amounts']> {
  if (!job.amounts) throw conflict(`Job ${job.code} has no amounts`);
  return job.amounts;
}
