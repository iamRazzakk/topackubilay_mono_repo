import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'

import { useCreateEmployee, useUpdateEmployee } from '../hooks/useEmployeeMutations'
import { employeeSchema, type EmployeeValues } from '../schemas/employeeSchemas'
import type { Employee } from '../types'

export interface EmployeeFormModalProps {
  open: boolean
  onClose: () => void
  /** Edit this employee; add a new one when missing. */
  employee?: Employee | null
}

const FORM_ID = 'employee-form'

function toValues(employee?: Employee | null): EmployeeValues {
  return {
    name: employee?.name ?? '',
    email: employee?.email ?? '',
    phone: employee?.phone ?? '',
    skill: employee?.skill ?? '',
    note: employee?.note ?? '',
  }
}

/** Empty optional fields are left out of the request. */
function toBody(values: EmployeeValues) {
  return {
    name: values.name,
    email: values.email,
    phone: values.phone || undefined,
    skill: values.skill || undefined,
    note: values.note || undefined,
  }
}

export default function EmployeeFormModal({ open, onClose, employee }: EmployeeFormModalProps) {
  const { t } = useTranslation('employees')
  const isEdit = Boolean(employee)
  const createEmployee = useCreateEmployee()
  const updateEmployee = useUpdateEmployee()
  const mutation = isEdit ? updateEmployee : createEmployee
  const {
    register,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<EmployeeValues>({ resolver: zodResolver(employeeSchema), defaultValues: toValues(employee) })

  useEffect(() => {
    if (open) {
      reset(toValues(employee))
      createEmployee.reset()
      updateEmployee.reset()
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, employee])

  const onSubmit = handleSubmit((values) => {
    const body = toBody(values)
    if (employee) updateEmployee.mutate({ id: employee.id, body }, { onSuccess: onClose })
    else createEmployee.mutate(body, { onSuccess: onClose })
  })

  return (
    <Modal
      open={open}
      onClose={mutation.isPending ? () => undefined : onClose}
      title={isEdit ? t('form.editTitle') : t('form.addTitle')}
      description={isEdit ? undefined : t('form.addDescription')}
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            {t('common:actions.cancel')}
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={mutation.isPending}>
            {isEdit ? t('common:actions.saveChanges') : t('form.addTitle')}
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-4">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label={t('form.nameLabel')} required placeholder={t('form.namePlaceholder')} error={errors.name?.message} autoFocus {...register('name')} />
        <Input label={t('common:labels.email')} type="email" required placeholder={t('form.emailPlaceholder')} error={errors.email?.message} {...register('email')} />
        <div className="grid gap-4 sm:grid-cols-2">
          <Input label={t('common:labels.phone')} optional type="tel" placeholder={t('form.phonePlaceholder')} error={errors.phone?.message} {...register('phone')} />
          <Input label={t('form.skillLabel')} optional placeholder={t('form.skillPlaceholder')} error={errors.skill?.message} {...register('skill')} />
        </div>
        <Input label={t('form.noteLabel')} optional placeholder={t('form.notePlaceholder')} hint={t('form.noteHint')} error={errors.note?.message} {...register('note')} />
      </form>
    </Modal>
  )
}
