import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'
import Select from '@/core/components/ui/Select'

import { GRANT_REGION_OPTIONS } from '../constants'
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
      title={grant ? 'Edit grant' : 'Add grant'}
      description="Subsidies shown to customers in the app."
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            Cancel
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={mutation.isPending}>
            {grant ? 'Save changes' : 'Add grant'}
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-5">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label="Title" required placeholder="e.g. Renovation premium" error={errors.title?.message} autoFocus {...register('title')} />
        <div className="grid gap-5 sm:grid-cols-2">
          <Input
            label="Amount (EUR)"
            required
            type="number"
            inputMode="decimal"
            min={0}
            step="0.01"
            placeholder="e.g. 1500"
            error={errors.amount?.message}
            {...register('amount', { valueAsNumber: true })}
          />
          <Select label="Region" required options={GRANT_REGION_OPTIONS} error={errors.category?.message} {...register('category')} />
        </div>
        <Input
          label="Subtitle"
          optional
          placeholder="e.g. For energy-saving renovations"
          error={errors.subtitle?.message}
          {...register('subtitle')}
        />
        <Input
          label="Subsidy for"
          optional
          placeholder="e.g. Heat pumps"
          hint="The kind of work the grant covers."
          error={errors.subsidyFor?.message}
          {...register('subsidyFor')}
        />
        <Input
          label="Learn more link"
          optional
          type="url"
          placeholder="e.g. https://www.energiesparen.be"
          error={errors.learnMoreUrl?.message}
          {...register('learnMoreUrl')}
        />
      </form>
    </Modal>
  )
}
