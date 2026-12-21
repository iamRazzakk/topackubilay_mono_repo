import mongoose, { type ClientSession } from 'mongoose';

/** Runs `work` inside a Mongo transaction (needs the replica set); retries transient errors. */
export async function inTransaction<T>(work: (session: ClientSession) => Promise<T>): Promise<T> {
  const session = await mongoose.startSession();
  try {
    let result: T | undefined;
    await session.withTransaction(async () => {
      result = await work(session);
    });
    return result as T;
  } finally {
    await session.endSession();
  }
}
