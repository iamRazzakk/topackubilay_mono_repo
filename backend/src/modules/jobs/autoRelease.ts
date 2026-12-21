import { logger } from '../../config/logger.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { getSetting } from '../settings/platformSettings.js';
import { completeJob } from './jobs.service.js';

/** Completes jobs left in EVIDENCE_SUBMITTED longer than escrow.autoReleaseHours. Idempotent. */
export async function runEscrowAutoRelease(): Promise<void> {
  const hours = await getSetting('escrow.autoReleaseHours');
  const cutoff = new Date(Date.now() - hours * 3600 * 1000);
  const jobs = await JobModel.find({ status: JobStatus.EvidenceSubmitted, evidenceSubmittedAt: { $lte: cutoff } }).limit(200);
  for (const job of jobs) {
    try {
      await completeJob(job, null, 'Auto-released');
      logger.info({ jobId: job.id, code: job.code }, 'Escrow auto-released');
    } catch (error) {
      // A concurrent validation makes the transition a 409; the next run skips the job.
      logger.warn({ err: error, jobId: job.id }, 'Escrow auto-release failed');
    }
  }
}
