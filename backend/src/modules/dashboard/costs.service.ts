import { getRawSetting, setRawSetting } from '../settings/platformSettings.js';

const KEY = 'costs.summary';

type CostSummary = Record<string, unknown>;

/** Adds `total` (sum of numeric entries) when the stored object does not carry one. */
function withTotal(summary: CostSummary): CostSummary {
  if (typeof summary.total === 'number') return summary;
  const total = Object.values(summary).reduce<number>((sum, value) => (typeof value === 'number' && Number.isFinite(value) ? sum + value : sum), 0);
  return { ...summary, total: Math.round(total * 100) / 100 };
}

export async function getCostSummary(): Promise<CostSummary> {
  const stored = await getRawSetting<CostSummary>(KEY, {});
  return withTotal(stored && typeof stored === 'object' && !Array.isArray(stored) ? stored : {});
}

export async function saveCostSummary(summary: CostSummary): Promise<CostSummary> {
  return withTotal(await setRawSetting(KEY, summary));
}
