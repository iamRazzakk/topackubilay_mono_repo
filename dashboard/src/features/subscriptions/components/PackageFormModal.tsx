import { zodResolver } from '@hookform/resolvers/zod'
import { Plus, Trash2 } from 'lucide-react'
import { useEffect } from 'react'
import { Controller, useFieldArray, useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'
import Select from '@/core/components/ui/Select'
import Switch from '@/core/components/ui/Switch'
import { translateMessage } from '@/core/i18n'

import { AUDIENCES, DURATIONS, INTERVALS } from '../constants'
import { useCreatePackage, useUpdatePackage } from '../hooks/usePackageMutations'
import { packageFormSchema, type PackageFormValues } from '../schemas/subscriptionSchemas'
import type { PackageBody, PackageDurationMonths, SubscriptionPackage } from '../types'

export interface PackageFormModalProps {
  open: boolean
  onClose: () => void
  /** Edit this package; create a new one when null. */
  subscriptionPackage: SubscriptionPackage | null
}

const FORM_ID = 'package-form'

function toFormValues(subscriptionPackage: SubscriptionPackage | null): PackageFormValues {
  if (!subscriptionPackage) {
    return { name: '', price: Number.NaN, audience: 'customer', interval: 'monthly', durationMonths: '1', features: [{ value: '' }], isActive: true }
  }
  return {
    name: subscriptionPackage.name,
    price: subscriptionPackage.price,
    audience: subscriptionPackage.audience,
    interval: subscriptionPackage.interval,
    durationMonths: String(subscriptionPackage.durationMonths) as PackageFormValues['durationMonths'],
    features: subscriptionPackage.features.map((value) => ({ value })),
    isActive: subscriptionPackage.isActive,
  }
}

function toBody(values: PackageFormValues): PackageBody {
  return {
    name: values.name,
    price: values.price,
    audience: values.audience,
    interval: values.interval,
    durationMonths: (values.interval === 'yearly' ? 12 : Number(values.durationMonths)) as PackageDurationMonths,
    features: values.features.map((feature) => feature.value),
    isActive: values.isActive,
  }
}

export default function PackageFormModal({ open, onClose, subscriptionPackage }: PackageFormModalProps) {
  const { t } = useTranslation('subscriptions')
  const isEdit = Boolean(subscriptionPackage)
  const createPackage = useCreatePackage()
  const updatePackage = useUpdatePackage()
  const mutation = isEdit ? updatePackage : createPackage

  const {
    register,
    control,
    handleSubmit,
    reset,
    watch,
    formState: { errors },
  } = useForm<PackageFormValues>({ resolver: zodResolver(packageFormSchema), defaultValues: toFormValues(subscriptionPackage) })
  const { fields, append, remove } = useFieldArray({ control, name: 'features' })
  const interval = watch('interval')

  const audienceOptions = AUDIENCES.map((value) => ({ value, label: t(`audience.${value}`) }))
  const intervalOptions = INTERVALS.map((value) => ({ value, label: t(`interval.${value}`) }))
  const durationOptions = DURATIONS.map((months) => ({ value: String(months), label: t('duration.every', { count: months }) }))

  useEffect(() => {
    if (!open) return
    reset(toFormValues(subscriptionPackage))
    createPackage.reset()
    updatePackage.reset()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, subscriptionPackage, reset])

  const onSubmit = handleSubmit((values) => {
    const body = toBody(values)
    if (subscriptionPackage) updatePackage.mutate({ id: subscriptionPackage.id, body }, { onSuccess: onClose })
    else createPackage.mutate(body, { onSuccess: onClose })
  })

  return (
    <Modal
      open={open}
      onClose={onClose}
      size="lg"
      title={isEdit ? t('form.editTitle') : t('form.addTitle')}
      description={isEdit ? t('form.editDescription') : t('form.addDescription')}
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            {t('common:actions.cancel')}
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={mutation.isPending}>
            {isEdit ? t('common:actions.saveChanges') : t('form.submitAdd')}
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-5">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}

        <div className="grid gap-5 sm:grid-cols-2">
          <Input label={t('form.name')} required placeholder={t('form.namePlaceholder')} error={errors.name?.message} autoFocus {...register('name')} />
          <Input
            label={t('form.price')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder={t('form.pricePlaceholder')}
            hint={t('form.priceHint')}
            error={errors.price?.message}
            {...register('price', { valueAsNumber: true })}
          />
          <Select label={t('form.audience')} required options={audienceOptions} error={errors.audience?.message} {...register('audience')} />
          <Select label={t('form.interval')} required options={intervalOptions} error={errors.interval?.message} {...register('interval')} />
          {interval === 'monthly' && (
            <Select
              label={t('form.duration')}
              required
              options={durationOptions}
              hint={t('form.durationHint')}
              error={errors.durationMonths?.message}
              containerClassName="sm:col-span-2"
              {...register('durationMonths')}
            />
          )}
        </div>

        <fieldset className="space-y-3">
          <legend className="text-sm font-medium text-slate-700 dark:text-slate-200">
            {t('form.features')} <span className="font-normal text-slate-400">({t('common:optional')})</span>
          </legend>
          {fields.map((field, index) => (
            <div key={field.id} className="flex items-start gap-2">
              <Input
                aria-label={t('form.feature', { number: index + 1 })}
                placeholder={t('form.featurePlaceholder')}
                containerClassName="flex-1"
                error={errors.features?.[index]?.value?.message}
                {...register(`features.${index}.value` as const)}
              />
              <Button variant="ghost" size="icon" aria-label={t('form.removeFeature', { number: index + 1 })} onClick={() => remove(index)}>
                <Trash2 className="size-4" aria-hidden />
              </Button>
            </div>
          ))}
          {errors.features?.message && <p className="text-xs font-medium text-danger">{translateMessage(errors.features.message)}</p>}
          <Button variant="outline-primary" size="sm" onClick={() => append({ value: '' })} disabled={fields.length >= 30}>
            <Plus className="size-4" aria-hidden /> {t('form.addFeature')}
          </Button>
        </fieldset>

        <div className="flex items-center justify-between gap-4 rounded-xl border border-slate-200 px-4 py-3 dark:border-slate-800">
          <div>
            <p className="text-sm font-medium text-slate-800 dark:text-slate-100">{t('form.active')}</p>
            <p className="text-xs text-slate-500 dark:text-slate-400">{t('form.activeHint')}</p>
          </div>
          <Controller
            control={control}
            name="isActive"
            render={({ field }) => <Switch checked={field.value} onChange={field.onChange} label={t('form.active')} />}
          />
        </div>
      </form>
    </Modal>
  )
}
