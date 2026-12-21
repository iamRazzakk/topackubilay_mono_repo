import { zodResolver } from '@hookform/resolvers/zod'
import { Plus, Trash2 } from 'lucide-react'
import { useEffect } from 'react'
import { useFieldArray, useForm } from 'react-hook-form'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import Modal from '@/core/components/ui/Modal'

import { costItemsOf, toSummaryBody } from '../costItems'
import { useSaveCostSummary } from '../hooks/useCostSummary'
import { costsFormSchema, type CostsFormValues } from '../schemas/costSchemas'
import type { CostSummary } from '../types'

export interface CostsFormModalProps {
  open: boolean
  onClose: () => void
  summary: CostSummary | undefined
}

const FORM_ID = 'costs-form'

function toFormValues(summary: CostSummary | undefined): CostsFormValues {
  const items = costItemsOf(summary)
  return { items: items.length ? items : [{ label: '', amount: Number.NaN }] }
}

export default function CostsFormModal({ open, onClose, summary }: CostsFormModalProps) {
  const saveCosts = useSaveCostSummary()
  const {
    register,
    control,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<CostsFormValues>({ resolver: zodResolver(costsFormSchema), defaultValues: toFormValues(summary) })
  const { fields, append, remove } = useFieldArray({ control, name: 'items' })

  useEffect(() => {
    if (!open) return
    reset(toFormValues(summary))
    saveCosts.reset()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, summary, reset])

  const onSubmit = handleSubmit(({ items }) =>
    saveCosts.mutate(
      toSummaryBody(
        summary,
        items.map((item) => ({ label: item.label.trim(), amount: item.amount })),
      ),
      { onSuccess: onClose },
    ),
  )

  return (
    <Modal
      open={open}
      onClose={onClose}
      size="lg"
      title="Edit monthly costs"
      description="One row per cost. The total is the sum of the rows."
      footer={
        <>
          <Button variant="outline" onClick={onClose} disabled={saveCosts.isPending}>
            Cancel
          </Button>
          <Button type="submit" form={FORM_ID} isLoading={saveCosts.isPending}>
            Save costs
          </Button>
        </>
      }
    >
      <form id={FORM_ID} onSubmit={onSubmit} noValidate className="space-y-4">
        {saveCosts.isError && <Alert tone="danger">{getErrorMessage(saveCosts.error)}</Alert>}
        {fields.map((field, index) => (
          <div key={field.id} className="flex items-start gap-3">
            <Input
              label={index === 0 ? 'Cost' : undefined}
              aria-label={`Cost ${index + 1} name`}
              required
              placeholder="e.g. Hosting"
              containerClassName="flex-1"
              error={errors.items?.[index]?.label?.message}
              {...register(`items.${index}.label` as const)}
            />
            <Input
              label={index === 0 ? 'Amount (EUR)' : undefined}
              aria-label={`Cost ${index + 1} amount`}
              required
              type="number"
              inputMode="decimal"
              min={0}
              step="0.01"
              placeholder="e.g. 49.90"
              containerClassName="w-36"
              error={errors.items?.[index]?.amount?.message}
              {...register(`items.${index}.amount` as const, { valueAsNumber: true })}
            />
            <Button
              variant="ghost"
              size="icon"
              aria-label={`Remove cost ${index + 1}`}
              onClick={() => remove(index)}
              className={index === 0 ? 'mt-7' : undefined}
            >
              <Trash2 className="size-4" aria-hidden />
            </Button>
          </div>
        ))}
        <Button variant="outline-primary" size="sm" onClick={() => append({ label: '', amount: Number.NaN })}>
          <Plus className="size-4" aria-hidden /> Add cost
        </Button>
      </form>
    </Modal>
  )
}
