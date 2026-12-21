import VerificationModal from '@/core/components/VerificationModal'
import { getErrorMessage } from '@/core/api/apiError'
import { formatDate } from '@/core/utils/format'

import { useApproveCompanyVerification, useRejectCompanyVerification } from '../hooks/useCompanyMutations'
import type { Company } from '../types'
import { CompanyVerificationBadge } from './CompanyStatusBadge'

export interface CompanyVerificationModalProps {
  company: Company | null
  onClose: () => void
}

/** company.verification (VAT + both documents); approve / reject only while pending. */
export default function CompanyVerificationModal({ company, onClose }: CompanyVerificationModalProps) {
  const approveVerification = useApproveCompanyVerification()
  const rejectVerification = useRejectCompanyVerification()
  const mutationError = approveVerification.error ?? rejectVerification.error
  const verification = company?.verification

  const close = () => {
    approveVerification.reset()
    rejectVerification.reset()
    onClose()
  }

  return (
    <VerificationModal
      open={Boolean(company)}
      onClose={close}
      title={company?.name ?? 'Company'}
      subtitle={company?.email}
      readOnly={verification?.status !== 'pending'}
      rejectReason="required"
      isApproving={approveVerification.isPending}
      isRejecting={rejectVerification.isPending}
      error={mutationError ? getErrorMessage(mutationError) : null}
      onApprove={() => company && approveVerification.mutate(company.id, { onSuccess: close })}
      onReject={(reason) => company && rejectVerification.mutate({ id: company.id, reason: reason ?? '' }, { onSuccess: close })}
      details={
        company && verification
          ? [
              { label: 'Verification', value: <CompanyVerificationBadge status={verification.status} /> },
              { label: 'VAT number', value: verification.vatNumber },
              { label: 'Phone', value: company.phone },
              { label: 'Address', value: company.address },
              { label: 'Submitted', value: formatDate(verification.submittedAt) },
              { label: 'Reviewed', value: formatDate(verification.reviewedAt) },
              ...(verification.rejectionReason ? [{ label: 'Rejection reason', value: verification.rejectionReason }] : []),
            ]
          : []
      }
      documents={
        verification
          ? [
              {
                label: 'Registration document',
                url: verification.registrationDocument?.url,
                fileName: verification.registrationDocument?.name,
              },
              {
                label: 'Identity document',
                url: verification.identityDocument?.url,
                fileName: verification.identityDocument?.name,
              },
            ]
          : []
      }
    />
  )
}
