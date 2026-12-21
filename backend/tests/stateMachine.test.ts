import { describe, expect, it } from 'vitest';
import { JobStatus } from '../src/models/job.model.js';
import { allowedTransitions, canTransition } from '../src/modules/jobs/stateMachine.js';

describe('job state machine', () => {
  it('follows the happy path', () => {
    const path = [
      JobStatus.AwaitingPayment,
      JobStatus.EscrowFunded,
      JobStatus.Assigned,
      JobStatus.InProgress,
      JobStatus.EvidenceSubmitted,
      JobStatus.Completed,
      JobStatus.PaidOut,
    ];
    for (let index = 0; index < path.length - 1; index += 1) {
      expect(canTransition(path[index]!, path[index + 1]!)).toBe(true);
    }
  });

  it('allows a revision loop', () => {
    expect(canTransition(JobStatus.EvidenceSubmitted, JobStatus.InProgress)).toBe(true);
  });

  it('never releases money before work is evidenced or disputed', () => {
    expect(canTransition(JobStatus.AwaitingPayment, JobStatus.Completed)).toBe(false);
    expect(canTransition(JobStatus.EscrowFunded, JobStatus.Completed)).toBe(false);
    expect(canTransition(JobStatus.InProgress, JobStatus.Completed)).toBe(false);
  });

  it('treats paid out, refunded and cancelled as final', () => {
    for (const status of [JobStatus.PaidOut, JobStatus.Refunded, JobStatus.Cancelled]) {
      expect(allowedTransitions[status]).toEqual([]);
    }
  });

  it('lets an admin resolve a dispute either way', () => {
    expect(canTransition(JobStatus.Disputed, JobStatus.Completed)).toBe(true);
    expect(canTransition(JobStatus.Disputed, JobStatus.Refunded)).toBe(true);
  });
});
