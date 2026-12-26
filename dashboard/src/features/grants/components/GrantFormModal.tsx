import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'
import Select from '@/core/components/ui/Select'

import { GRANT_REGIONS } from '../constants'
import { useCreateGrant, useUpdateGrant } from '../hooks/useGrantMutations'
import { grantFormSchema, type GrantFormValues } from '../schemas/grantSchemas'
import type { Grant, GrantBody } from '../types'

export interface GrantFormModalProps {
  open: boolean
  onClose: () => void
  /** Edit this grant; add a new one when null. */
  grant: Grant | null
}

const FORM_ID = 'grant-form'

function toFormValues(grant: Grant | null): GrantFormValues {
  return {
    title: grant?.title ?? '',
    amount: grant?.amount ?? Number.NaN,
    category: grant?.category ?? 'all',
    subtitle: grant?.subtitle ?? '',
    subsidyFor: grant?.subsidyFor ?? '',
    learnMoreUrl: grant?.learnMoreUrl ?? '',
  }
}

export default function GrantFormModal({ open, onClose, grant }: GrantFormModalProps) {
  const { t } = useTranslation('grants')
  const createGrant = useCreateGrant()
  const updateGrant = useUpdateGrant()
  const mutation = grant ? updateGrant : createGrant

  const {
    register,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<GrantFormValues>({ resolver: zodResolver(grantFormSchema), defaultValues: toFormValues(grant) })

  useEffect(() => {
    if (!open) return
    reset(toFormValues(grant))
    createGrant.reset()
    updateGrant.reset()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, grant, reset])

  const regionOptions = GRANT_REGIONS.map((value) => ({ value, label: t(`region.${value}`) }))

  const onSubmit = handleSubmit((values) => {
    if (grant) {
      // An empty link clears it on update.
      updateGrant.mutate({ id: grant.id, body: values }, { onSuccess: onClose })
      return
    }
    const body: GrantBody = {
      title: values.title,
      amount: values.amount,
      category: values.category,
      subtitle: values.subtitle || undefined,
      subsidyFor: values.subsidyFor || undefined,
      learnMoreUrl: values.learnMoreUrl || undefined,
    }
    createGrant.mutate(body, { onSuccess: onClose })
  })

  return (
    <Modal
      open={open}
      onClose={onClose}
      title={grant ? t('form.editTitle') : t('form.addTitle')}
      description={t('form.description')}
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            {t('common:actions.cancel')}
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={mutation.isPending}>
            {grant ? t('common:actions.saveChanges') : t('form.submitAdd')}
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-5">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label={t('form.title')} required placeholder={t('form.titlePlaceholder')} error={errors.title?.message} autoFocus {...register('title')} />
        <div className="grid gap-5 sm:grid-cols-2">
          <Input
            label={t('form.amount')}
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder={t('form.amountPlaceholder')}
            error={errors.amount?.message}
            {...register('amount', { valueAsNumber: true })}
          />
          <Select label={t('form.region')} required options={regionOptions} error={errors.category?.message} {...register('category')} />
        </div>
        <Input
          label={t('form.subtitle')}
          optional
          placeholder={t('form.subtitlePlaceholder')}
          error={errors.subtitle?.message}
          {...register('subtitle')}
        />
        <Input
          label={t('form.subsidyFor')}
          optional
          placeholder={t('form.subsidyForPlaceholder')}
          hint={t('form.subsidyForHint')}
          error={errors.subsidyFor?.message}
          {...register('subsidyFor')}
        />
        <Input
          label={t('form.learnMoreUrl')}
          optional
          type="url"
          placeholder={t('form.learnMoreUrlPlaceholder')}
          error={errors.learnMoreUrl?.message}
          {...register('learnMoreUrl')}
        />
      </form>
    </Modal>
  )
}
