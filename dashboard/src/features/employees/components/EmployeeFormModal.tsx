import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'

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
      title={isEdit ? 'Edit employee' : 'Add employee'}
      description={isEdit ? undefined : 'We email the employee a temporary password so they can sign in to the Belwork app.'}
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
            Cancel
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={mutation.isPending}>
            {isEdit ? 'Save changes' : 'Add employee'}
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-4">
        {mutation.isError && <Alert tone="danger">{getErrorMessage(mutation.error)}</Alert>}
        <Input label="Full name" required placeholder="e.g. Lucas Peeters" error={errors.name?.message} autoFocus {...register('name')} />
        <Input label="Email" type="email" required placeholder="e.g. lucas@company.be" error={errors.email?.message} {...register('email')} />
        <div className="grid gap-4 sm:grid-cols-2">
          <Input label="Phone" optional type="tel" placeholder="e.g. +32 470 12 34 56" error={errors.phone?.message} {...register('phone')} />
          <Input label="Skill" optional placeholder="e.g. Electrician" error={errors.skill?.message} {...register('skill')} />
        </div>
        <Input label="Note" optional placeholder="e.g. Works Mondays to Thursdays" hint="Only visible to your company." error={errors.note?.message} {...register('note')} />
      </form>
    </Modal>
  )
}
