import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm, useWatch } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'
import Select from '@/core/components/ui/Select'
import Textarea from '@/core/components/ui/Textarea'

import { VAT_RATE_OPTIONS } from '../constants'
import { useCreateQuotation } from '../hooks/useQuotationMutations'
import { calculateQuotation } from '../quotationTotals'
import { quotationSchema, type QuotationValues } from '../schemas/quotationSchemas'
import QuotationBreakdown from './QuotationBreakdown'

export interface QuotationFormModalProps {
  open: boolean
  onClose: () => void
  conversationId: string
  /** Pre-fills the title (e.g. the work request name). */
  defaultTitle?: string
  onSent?: () => void
}

const emptyValues = (title = ''): QuotationValues => ({
  title,
  description: '',
  laborHours: 1,
  hourlyRate: 0,
  partsPrice: 0,
  materialCost: 0,
  vatRate: 21,
})

/** Devis: labour × rate + parts + materials, then 6% or 21% VAT; the live preview uses the server's maths. */
export default function QuotationFormModal({ open, onClose, conversationId, defaultTitle, onSent }: QuotationFormModalProps) {
  const { t } = useTranslation('conversations')
  const createQuotation = useCreateQuotation(conversationId)
  const vatRateOptions = VAT_RATE_OPTIONS.map((option) => ({ value: option.value, label: t(option.labelKey) }))
  const {
    register,
    handleSubmit,
    reset,
    control,
    formState: { errors },
  } = useForm<QuotationValues>({ resolver: zodResolver(quotationSchema), defaultValues: emptyValues(defaultTitle) })

  useEffect(() => {
    if (open) {
      reset(emptyValues(defaultTitle))
      createQuotation.reset()
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, defaultTitle])

  const watched = useWatch({ control })
  const input = {
    laborHours: Number(watched.laborHours) || 0,
    hourlyRate: Number(watched.hourlyRate) || 0,
    partsPrice: Number(watched.partsPrice) || 0,
    materialCost: Number(watched.materialCost) || 0,
    vatRate: Number(watched.vatRate) || 21,
  }
  const totals = calculateQuotation(input)

  const onSubmit = handleSubmit((values) =>
    createQuotation.mutate(
      {
        title: values.title || undefined,
        description: values.description || undefined,
        laborHours: values.laborHours,
        hourlyRate: values.hourlyRate,
        partsPrice: values.partsPrice,
        materialCost: values.materialCost,
        vatRate: values.vatRate,
      },
      {
        onSuccess: () => {
          onSent?.()
          onClose()
        },
      },
    ),
  )

  const close = createQuotation.isPending ? () => undefined : onClose

  return (
    <Modal
      open={open}
      onClose={close}
      title={t('form.title')}
      description={t('form.description')}
      size="lg"
      footer={
        <>
          <Button variant="outline" onClick={close} disabled={createQuotation.isPending}>
            {t('common:actions.cancel')}
          </Button>
          <Button type="submit" form="quotation-form" isLoading={createQuotation.isPending}>
            {t('form.submit')}
          </Button>
        </>
      }
    >
      <form id="quotation-form" onSubmit={onSubmit} noValidate className="space-y-5">
        {createQuotation.isError && <Alert tone="danger">{getErrorMessage(createQuotation.error)}</Alert>}

        <Input
          label={t('form.titleLabel')}
          optional
          placeholder={t('form.titlePlaceholder')}
          hint={t('form.titleHint')}
          error={errors.title?.message}
          {...register('title')}
        />
        <Textarea
          label={t('form.descriptionLabel')}
          optional
          rows={3}
          placeholder={t('form.descriptionPlaceholder')}
          error={errors.description?.message}
          {...register('description')}
        />

        <div className="grid gap-4 sm:grid-cols-2">
          <Input
            label={t('form.laborHoursLabel')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.25"
            placeholder={t('form.laborHoursPlaceholder')}
            error={errors.laborHours?.message}
            {...register('laborHours', { valueAsNumber: true })}
          />
          <Input
            label={t('form.hourlyRateLabel')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder={t('form.hourlyRatePlaceholder')}
            error={errors.hourlyRate?.message}
            {...register('hourlyRate', { valueAsNumber: true })}
          />
          <Input
            label={t('form.partsLabel')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder={t('form.partsPlaceholder')}
            hint={t('form.zeroIfNone')}
            error={errors.partsPrice?.message}
            {...register('partsPrice', { valueAsNumber: true })}
          />
          <Input
            label={t('form.materialsLabel')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder={t('form.materialsPlaceholder')}
            hint={t('form.zeroIfNone')}
            error={errors.materialCost?.message}
            {...register('materialCost', { valueAsNumber: true })}
          />
        </div>

        <Select
          label={t('form.vatRateLabel')}
          required
          options={vatRateOptions}
          hint={t('form.vatRateHint')}
          error={errors.vatRate?.message}
          {...register('vatRate', { valueAsNumber: true })}
        />

        <div className="rounded-xl bg-slate-50 p-4 dark:bg-slate-800/60">
          <p className="mb-2 text-sm font-semibold text-slate-900 dark:text-white">{t('form.preview')}</p>
          <QuotationBreakdown values={{ ...input, ...totals }} />
        </div>
      </form>
    </Modal>
  )
}
