import { Check } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'

import type { VerificationStatus } from '../types'

/** Translation keys, translated at render. */
const STEPS = ['progress.steps.submit', 'progress.steps.review', 'progress.steps.verified']

function completedSteps(status: VerificationStatus): number {
  if (status === 'approved') return 3
  if (status === 'pending') return 1
  return 0
}

/** Compliance progress: submit → review → verified. */
export default function ValidationProgress({ status }: { status: VerificationStatus }) {
  const { t } = useTranslation('verification')
  const done = completedSteps(status)
  const percent = Math.round((done / STEPS.length) * 100)
  return (
    <div>
      <div className="mb-2 flex items-center justify-between text-sm">
        <span className="font-medium">{t('progress.title')}</span>
        <span className="text-slate-500 dark:text-slate-400">{percent}%</span>
      </div>
      <div
        role="progressbar"
        aria-valuemin={0}
        aria-valuemax={100}
        aria-valuenow={percent}
        aria-label={t('progress.title')}
        className="h-2 overflow-hidden rounded-full bg-slate-200 dark:bg-slate-800"
      >
        <div className={cn('h-full rounded-full transition-all', status === 'rejected' ? 'bg-danger' : 'bg-primary')} style={{ width: `${percent}%` }} />
      </div>
      <ol className="mt-4 grid gap-3 sm:grid-cols-3">
        {STEPS.map((step, index) => {
          const isDone = index < done
          const isCurrent = index === done && status !== 'approved'
          return (
            <li key={step} className="flex items-center gap-2 text-sm">
              <span
                className={cn(
                  'grid size-6 shrink-0 place-items-center rounded-full text-xs font-semibold',
                  isDone ? 'bg-primary text-white' : isCurrent ? 'border-2 border-primary text-primary' : 'bg-slate-200 text-slate-500 dark:bg-slate-800',
                )}
              >
                {isDone ? <Check className="size-3.5" aria-hidden /> : index + 1}
              </span>
              <span className={cn(isDone || isCurrent ? 'text-slate-900 dark:text-white' : 'text-slate-500')}>{t(step)}</span>
            </li>
          )
        })}
      </ol>
    </div>
  )
}
