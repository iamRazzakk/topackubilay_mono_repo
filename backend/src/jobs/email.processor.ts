import type { Job } from 'bullmq';
import { logger } from '../config/logger.js';
import { sendEmail } from '../infra/mail/mailer.js';
import type { EmailJob } from '../infra/queue/queues.js';

export async function processEmail(job: Job<EmailJob>): Promise<void> {
  const messageId = await sendEmail(job.data);
  logger.info({ jobId: job.id, template: job.data.template, messageId }, 'Email sent');
}
