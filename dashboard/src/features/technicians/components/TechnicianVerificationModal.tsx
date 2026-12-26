import { useTranslation } from 'react-i18next'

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
  const { t } = useTranslation('technicians')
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
      title={technician?.name ?? t('common:labels.technician')}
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
              { label: t('common:labels.status'), value: <TechnicianStatusBadge status={technician.status} /> },
              { label: t('common:labels.phone'), value: technician.phone },
              { label: t('modal.vatNumber'), value: technician.vatNumber },
              { label: t('common:labels.address'), value: technician.address },
              { label: t('modal.submitted'), value: formatDate(technician.submittedAt ?? technician.createdAt) },
              { label: t('modal.categories'), value: technician.categories?.map((category) => category.name).join(', ') },
              {
                label: t('modal.services'),
                value: technician.services?.map((service) => `${service.name} (${formatCurrency(service.price)})`).join(', '),
              },
              ...(technician.rejectionReason ? [{ label: t('modal.rejectionReason'), value: technician.rejectionReason }] : []),
            ]
          : []
      }
      documents={
        technician?.cbeDocument
          ? [{ label: t('modal.cbeDocument'), url: technician.cbeDocument.url, fileName: technician.cbeDocument.name }]
          : []
      }
    />
  )
}
