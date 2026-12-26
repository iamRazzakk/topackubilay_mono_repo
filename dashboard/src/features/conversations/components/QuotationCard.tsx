import { FileText } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'

import ConfirmDialog from '@/core/components/ConfirmDialog'
import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'
import { cn } from '@/core/utils/cn'

import { QUOTATION_STATUS } from '../constants'
import { useWithdrawQuotation } from '../hooks/useQuotationMutations'
import type { Quotation } from '../types'
import QuotationBreakdown from './QuotationBreakdown'

export interface QuotationCardProps {
  quotation: Quotation
  /** The company sent it: it may withdraw it while it is still `sent`. */
  isOwn: boolean
  className?: string
}

export default function QuotationCard({ quotation, isOwn, className }: QuotationCardProps) {
  const { t } = useTranslation('conversations')
  const [isConfirmOpen, setConfirmOpen] = useState(false)
  const withdrawQuotation = useWithdrawQuotation(quotation.conversationId)
  const status = QUOTATION_STATUS[quotation.status]

  return (
    <div className={cn('w-full max-w-sm rounded-xl border border-slate-200 bg-white p-4 text-slate-800 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-100', className)}>
      <div className="mb-3 flex items-start justify-between gap-3">
        <div className="flex min-w-0 items-center gap-2">
          <span className="grid size-8 shrink-0 place-items-center rounded-lg bg-primary-soft text-primary dark:bg-primary/20">
            <FileText className="size-4" aria-hidden />
          </span>
          <div className="min-w-0">
            <p className="text-xs text-slate-500 dark:text-slate-400">{t('quotation.label')}</p>
            <p className="truncate font-semibold">{quotation.title}</p>
          </div>
        </div>
        <Badge tone={status.tone} variant="outline">
          {t(status.labelKey)}
        </Badge>
      </div>
      {quotation.description && <p className="mb-3 text-sm whitespace-pre-line text-slate-600 dark:text-slate-300">{quotation.description}</p>}
      <QuotationBreakdown values={quotation} currency={quotation.currency} />
      {isOwn && quotation.status === 'sent' && (
        <div className="mt-3 flex justify-end">
          <Button variant="outline" size="sm" onClick={() => setConfirmOpen(true)}>
            {t('quotation.withdraw')}
          </Button>
        </div>
      )}
      <ConfirmDialog
        open={isConfirmOpen}
        onClose={() => setConfirmOpen(false)}
        onConfirm={() => withdrawQuotation.mutate(quotation.id, { onSettled: () => setConfirmOpen(false) })}
        title={t('quotation.withdrawTitle')}
        description={t('quotation.withdrawDescription')}
        confirmLabel={t('quotation.withdrawConfirm')}
        tone="danger"
        isLoading={withdrawQuotation.isPending}
      />
    </div>
  )
}
