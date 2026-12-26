import { useState, type ReactNode } from 'react'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Modal from '@/core/components/ui/Modal'
import { formatDate, formatDateTime } from '@/core/utils/format'

import { APPEAL_CATEGORY_LABELS, PARTY_ROLE_LABELS } from '../constants'
import { useResolveAppeal } from '../hooks/useResolveAppeal'
import type { AppealDecision, ReviewAppeal } from '../types'
import AppealStatusBadge from './AppealStatusBadge'
import StarRating from './StarRating'

export interface AppealDetailsModalProps {
  appeal: ReviewAppeal | null
  onClose: () => void
}

function DetailItem({ label, children }: { label: string; children: ReactNode }) {
  return (
    <div>
      <dt className="text-xs font-medium tracking-wide text-slate-500 uppercase dark:text-slate-400">{label}</dt>
      <dd className="mt-1 text-sm break-words text-slate-900 dark:text-slate-100">{children || '—'}</dd>
    </div>
  )
}

/** Appeal + the appealed review; remove the review or dismiss the appeal while it is open. */
export default function AppealDetailsModal({ appeal, onClose }: AppealDetailsModalProps) {
  const { t } = useTranslation('reviews')
  const resolveAppeal = useResolveAppeal()
  const [decision, setDecision] = useState<AppealDecision | null>(null)
  const isOpen = appeal?.status === 'open'

  const close = () => {
    resolveAppeal.reset()
    setDecision(null)
    onClose()
  }

  const decide = (nextDecision: AppealDecision) => {
    if (!appeal) return
    setDecision(nextDecision)
    resolveAppeal.mutate({ id: appeal.id, decision: nextDecision }, { onSuccess: close })
  }

  return (
    <Modal
      open={Boolean(appeal)}
      onClose={resolveAppeal.isPending ? () => undefined : close}
      size="lg"
      title={appeal ? t('modal.title', { code: appeal.code }) : t('modal.titleFallback')}
      description={appeal ? t('modal.submitted', { date: formatDateTime(appeal.createdAt) }) : undefined}
      footer={
        isOpen ? (
          <>
            <Button
              variant="outline-primary"
              onClick={() => decide('dismiss')}
              disabled={resolveAppeal.isPending}
              isLoading={resolveAppeal.isPending && decision === 'dismiss'}
            >
              {t('modal.dismiss')}
            </Button>
            <Button
              variant="danger"
              onClick={() => decide('remove_review')}
              disabled={resolveAppeal.isPending || !appeal?.review}
              isLoading={resolveAppeal.isPending && decision === 'remove_review'}
            >
              {t('modal.removeReview')}
            </Button>
          </>
        ) : (
          <Button variant="outline" onClick={close}>
            {t('common:actions.close')}
          </Button>
        )
      }
    >
      {appeal && (
        <div className="space-y-6">
          {resolveAppeal.error && <Alert tone="danger">{getErrorMessage(resolveAppeal.error)}</Alert>}

          <dl className="grid gap-x-6 gap-y-4 sm:grid-cols-2">
            <DetailItem label={t('common:labels.status')}>
              <AppealStatusBadge status={appeal.status} />
            </DetailItem>
            <DetailItem label={t('modal.category')}>
              {APPEAL_CATEGORY_LABELS[appeal.category] ? t(APPEAL_CATEGORY_LABELS[appeal.category]) : appeal.category}
            </DetailItem>
            <DetailItem label={t('modal.appealedBy')}>
              {appeal.appellant.name} ({PARTY_ROLE_LABELS[appeal.appellant.role] ? t(PARTY_ROLE_LABELS[appeal.appellant.role]) : appeal.appellant.role})
            </DetailItem>
            <DetailItem label={t('modal.decided')}>{appeal.decidedAt ? formatDateTime(appeal.decidedAt) : null}</DetailItem>
            <div className="sm:col-span-2">
              <DetailItem label={t('modal.explanation')}>{appeal.description}</DetailItem>
            </div>
          </dl>

          <div>
            <h3 className="mb-3 text-sm font-semibold text-slate-900 dark:text-white">{t('modal.appealedReview')}</h3>
            {appeal.review ? (
              <figure className="rounded-xl border border-slate-200 bg-slate-50 p-4 dark:border-slate-800 dark:bg-slate-950">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <StarRating rating={appeal.review.rating} />
                  <span className="text-xs text-slate-500 dark:text-slate-400">
                    {appeal.review.code} · {formatDate(appeal.review.createdAt)}
                    {appeal.review.status === 'removed' && ` · ${t('modal.removed')}`}
                  </span>
                </div>
                <blockquote className="mt-3 text-sm whitespace-pre-line text-slate-700 dark:text-slate-200">
                  {appeal.review.text || <span className="text-slate-400 italic">{t('modal.noComment')}</span>}
                </blockquote>
                <figcaption className="mt-3 text-xs text-slate-500 dark:text-slate-400">— {appeal.review.author.name}</figcaption>
              </figure>
            ) : (
              <p className="text-sm text-slate-500 dark:text-slate-400">{t('modal.reviewGone')}</p>
            )}
          </div>

          {isOpen && (
            <p className="text-xs text-slate-500 dark:text-slate-400">
              {t('modal.footnote')}
            </p>
          )}
        </div>
      )}
    </Modal>
  )
}
