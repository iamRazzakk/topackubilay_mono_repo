import type { Job } from 'bullmq';
import { cert, getApp, initializeApp, type App } from 'firebase-admin/app';
import { getMessaging } from 'firebase-admin/messaging';
import { env } from '../config/env.js';
import { logger } from '../config/logger.js';
import type { NotificationJob } from '../infra/queue/queues.js';
import { DeviceTokenModel } from '../models/notification.model.js';

const FIREBASE_APP_NAME = 'belwork';
const STALE_TOKEN_CODES = new Set([
  'messaging/registration-token-not-registered',
  'messaging/invalid-registration-token',
  'messaging/invalid-argument',
]);

let firebaseApp: App | null | undefined;

/** Lazily initialised; returns null when FCM is not configured (push is then skipped). */
function getFirebaseApp(): App | null {
  if (firebaseApp !== undefined) return firebaseApp;
  if (!env.FCM_SERVICE_ACCOUNT_JSON) {
    firebaseApp = null;
    return firebaseApp;
  }
  try {
    firebaseApp = getApp(FIREBASE_APP_NAME);
  } catch {
    firebaseApp = initializeApp({ credential: cert(JSON.parse(env.FCM_SERVICE_ACCOUNT_JSON)) }, FIREBASE_APP_NAME);
  }
  return firebaseApp;
}

/** Sends a push to every registered device of the user and prunes dead tokens. */
export async function processNotification(job: Job<NotificationJob>): Promise<void> {
  const app = getFirebaseApp();
  if (!app) {
    logger.debug({ jobId: job.id }, 'Push skipped: FCM not configured');
    return;
  }

  const devices = await DeviceTokenModel.find({ userId: job.data.userId }).select('token').lean();
  if (!devices.length) return;

  const tokens = devices.map((device) => device.token);
  const result = await getMessaging(app).sendEachForMulticast({
    tokens,
    notification: { title: job.data.title, body: job.data.body },
    data: { type: job.data.type, ...(job.data.data ?? {}) },
    android: { priority: 'high' },
    apns: { payload: { aps: { sound: 'default' } } },
  });

  const staleTokens = result.responses
    .map((sendResponse, index) => (!sendResponse.success && STALE_TOKEN_CODES.has(sendResponse.error?.code ?? '') ? tokens[index] : null))
    .filter((token): token is string => Boolean(token));
  if (staleTokens.length) await DeviceTokenModel.deleteMany({ token: { $in: staleTokens } });

  logger.debug({ userId: job.data.userId, sent: result.successCount, failed: result.failureCount }, 'Push sent');
}
