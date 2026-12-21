import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'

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
      title={isEditing ? 'Edit company' : 'Add company'}
      description={
        isEditing
          ? 'Changing the email does not change the company admin’s login.'
          : 'We create the company admin login and email a temporary password to this address.'
      }
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            Cancel
          </Button>
          <Button type="submit" form="company-form" isLoading={mutation.isPending}>
            {isEditing ? 'Save changes' : 'Add company'}
          </Button>
        </>
      }
    >
      <form id="company-form" noValidate onSubmit={onSubmit} className="space-y-4">
        {mutation.error && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label="Company name" required placeholder="e.g. Brussels Plumbing SRL" error={errors.name?.message} autoFocus {...register('name')} />
        <Input
          label="Email"
          type="email"
          required
          placeholder="e.g. contact@brusselsplumbing.be"
          hint={isEditing ? undefined : 'The company admin signs in with this email.'}
          error={errors.email?.message}
          {...register('email')}
        />
        <Input label="Phone" type="tel" optional placeholder="e.g. +32 470 12 34 56" error={errors.phone?.message} {...register('phone')} />
        <Input
          label="Note"
          optional
          placeholder="e.g. Partner since 2024"
          hint="Only visible to admins. Up to 120 characters."
          error={errors.note?.message}
          {...register('note')}
        />
      </form>
    </Modal>
  )
}
