import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { Controller, useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'
import Switch from '@/core/components/ui/Switch'

import { useCreateServiceCategory, useUpdateServiceCategory } from '../hooks/useServiceCategories'
import { serviceCategorySchema, type ServiceCategoryInput, type ServiceCategoryValues } from '../schemas/settingsSchemas'
import type { ServiceCategory } from '../types'

export interface ServiceCategoryFormModalProps {
  open: boolean
  onClose: () => void
  category?: ServiceCategory | null
}

const FORM_ID = 'service-category-form'

function toInput(category?: ServiceCategory | null): ServiceCategoryInput {
  return {
    name: category?.name ?? '',
    startingRate: category?.startingRate ?? '',
    sortOrder: category?.sortOrder ?? '',
    isActive: category?.isActive ?? true,
  }
}

export default function ServiceCategoryFormModal({ open, onClose, category }: ServiceCategoryFormModalProps) {
  const { t } = useTranslation('settings')
  const isEdit = Boolean(category)
  const createCategory = useCreateServiceCategory()
  const updateCategory = useUpdateServiceCategory()
  const mutation = isEdit ? updateCategory : createCategory
  const {
    register,
    control,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<ServiceCategoryInput, unknown, ServiceCategoryValues>({
    resolver: zodResolver(serviceCategorySchema),
    defaultValues: toInput(category),
  })

  useEffect(() => {
    if (open) {
      reset(toInput(category))
      createCategory.reset()
      updateCategory.reset()
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, category])

  const onSubmit = handleSubmit((values) => {
    if (category) {
      updateCategory.mutate(
        {
          id: category.id,
          body: {
            name: values.name,
            startingRate: values.startingRate ?? null,
            sortOrder: values.sortOrder,
            isActive: values.isActive,
          },
        },
        { onSuccess: onClose },
      )
    } else {
      createCategory.mutate(values, { onSuccess: onClose })
    }
  })

  return (
    <Modal
      open={open}
      onClose={mutation.isPending ? () => undefined : onClose}
      title={isEdit ? t('form.titleEdit') : t('form.titleAdd')}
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
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-4">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label={t('common:labels.name')} required placeholder={t('form.namePlaceholder')} error={errors.name?.message} autoFocus {...register('name')} />
        <div className="grid gap-4 sm:grid-cols-2">
          <Input
            label={t('form.startingRate')}
            optional
            type="number"
            min={0}
            step="0.01"
            placeholder={t('form.startingRatePlaceholder')}
            hint={t('form.startingRateHint')}
            error={errors.startingRate?.message}
            {...register('startingRate')}
          />
          <Input
            label={t('form.sortOrder')}
            optional
            type="number"
            min={0}
            step={1}
            placeholder={t('form.sortOrderPlaceholder')}
            hint={t('form.sortOrderHint')}
            error={errors.sortOrder?.message}
            {...register('sortOrder')}
          />
        </div>
        <Controller
          control={control}
          name="isActive"
          render={({ field }) => (
            <div className="flex items-center justify-between gap-4 rounded-xl border border-slate-200 px-4 py-3 dark:border-slate-700">
              <div>
                <p className="text-sm font-medium">{t('common:status.active')}</p>
                <p className="text-xs text-slate-500 dark:text-slate-400">{t('form.activeHint')}</p>
              </div>
              <Switch checked={Boolean(field.value)} onChange={field.onChange} label={t('common:status.active')} />
            </div>
          )}
        />
      </form>
    </Modal>
  )
}
