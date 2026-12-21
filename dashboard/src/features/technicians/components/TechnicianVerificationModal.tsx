import VerificationModal from '@/core/components/VerificationModal'
import { getErrorMessage } from '@/core/api/apiError'
import { formatDate, formatCurrency } from '@/core/utils/format'

import { useApproveTechnician, useRejectTechnician } from '../hooks/useTechnicianMutations'
import type { Technician } from '../types'
import TechnicianStatusBadge from './TechnicianStatusBadge'

export interface TechnicianVerificationModalProps {
  technician: Technician | null
  onClose: () => void
}

/** Application details + CBE document; approve / reject only while pending. */
export default function TechnicianVerificationModal({ technician, onClose }: TechnicianVerificationModalProps) {
  const approveTechnician = useApproveTechnician()
  const rejectTechnician = useRejectTechnician()
  const mutationError = approveTechnician.error ?? rejectTechnician.error

  const close = () => {
    approveTechnician.reset()
    rejectTechnician.reset()
    onClose()
  }

  return (
    <VerificationModal
      open={Boolean(technician)}
      onClose={close}
      title={technician?.name ?? 'Technician'}
      subtitle={technician?.email}
      readOnly={technician?.status !== 'pending'}
      rejectReason="required"
      isApproving={approveTechnician.isPending}
      isRejecting={rejectTechnician.isPending}
      error={mutationError ? getErrorMessage(mutationError) : null}
      onApprove={() => technician && approveTechnician.mutate(technician.id, { onSuccess: close })}
      onReject={(reason) => technician && rejectTechnician.mutate({ id: technician.id, reason: reason ?? '' }, { onSuccess: close })}
      details={
        technician
          ? [
              { label: 'Status', value: <TechnicianStatusBadge status={technician.status} /> },
              { label: 'Phone', value: technician.phone },
              { label: 'VAT number', value: technician.vatNumber },
              { label: 'Address', value: technician.address },
              { label: 'Submitted', value: formatDate(technician.submittedAt ?? technician.createdAt) },
              { label: 'Categories', value: technician.categories?.map((category) => category.name).join(', ') },
              {
                label: 'Services',
                value: technician.services?.map((service) => `${service.name} (${formatCurrency(service.price)})`).join(', '),
              },
              ...(technician.rejectionReason ? [{ label: 'Rejection reason', value: technician.rejectionReason }] : []),
            ]
          : []
      }
      documents={
        technician?.cbeDocument
          ? [{ label: 'CBE document', url: technician.cbeDocument.url, fileName: technician.cbeDocument.name }]
          : []
      }
    />
  )
}
