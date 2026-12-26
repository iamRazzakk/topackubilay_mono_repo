import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'

import { useCreateCompany, useUpdateCompany } from '../hooks/useCompanyMutations'
import { companyFormSchema, type CompanyFormValues } from '../schemas/companySchemas'
import type { Company } from '../types'

export interface CompanyFormModalProps {
  open: boolean
  /** Edit this company; null/undefined adds a new one. */
  company?: Company | null
  onClose: () => void
}

const EMPTY_VALUES: CompanyFormValues = { name: '', email: '', phone: '', note: '' }

export default function CompanyFormModal({ open, company, onClose }: CompanyFormModalProps) {
  const { t } = useTranslation('companies')
  const isEditing = Boolean(company)
  const createCompany = useCreateCompany()
  const updateCompany = useUpdateCompany()
  const mutation = isEditing ? updateCompany : createCompany

  const {
    register,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<CompanyFormValues>({ resolver: zodResolver(companyFormSchema), defaultValues: EMPTY_VALUES })

  useEffect(() => {
    if (!open) return
    createCompany.reset()
    updateCompany.reset()
    reset(
      company
        ? { name: company.name, email: company.email, phone: company.phone ?? '', note: company.note ?? '' }
        : EMPTY_VALUES,
    )
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, company, reset])

  const onSubmit = handleSubmit((values) => {
    if (company) {
      updateCompany.mutate({ id: company.id, body: values }, { onSuccess: onClose })
    } else {
      createCompany.mutate(
        {
          name: values.name,
          email: values.email,
          phone: values.phone || undefined,
          note: values.note || undefined,
        },
        { onSuccess: onClose },
      )
    }
  })

  return (
    <Modal
      open={open}
      onClose={mutation.isPending ? () => undefined : onClose}
      title={isEditing ? t('form.editTitle') : t('form.addTitle')}
      description={
        isEditing ? t('form.editDescription') : t('form.addDescription')
      }
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            {t('common:actions.cancel')}
          </Button>
          <Button type="submit" form="company-form" isLoading={mutation.isPending}>
            {isEditing ? t('common:actions.saveChanges') : t('form.addTitle')}
          </Button>
        </>
      }
    >
      <form id="company-form" noValidate onSubmit={onSubmit} className="space-y-4">
        {mutation.error && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label={t('form.nameLabel')} required placeholder={t('form.namePlaceholder')} error={errors.name?.message} autoFocus {...register('name')} />
        <Input
          label={t('common:labels.email')}
          type="email"
          required
          placeholder={t('form.emailPlaceholder')}
          hint={isEditing ? undefined : t('form.emailHint')}
          error={errors.email?.message}
          {...register('email')}
        />
        <Input label={t('common:labels.phone')} type="tel" optional placeholder={t('form.phonePlaceholder')} error={errors.phone?.message} {...register('phone')} />
        <Input
          label={t('form.noteLabel')}
          optional
          placeholder={t('form.notePlaceholder')}
          hint={t('form.noteHint')}
          error={errors.note?.message}
          {...register('note')}
        />
      </form>
    </Modal>
  )
}
