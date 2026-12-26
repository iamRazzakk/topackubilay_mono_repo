import { useTranslation } from 'react-i18next'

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
  const { t } = useTranslation('companies')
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
      title={company?.name ?? t('verification.fallbackTitle')}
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
              { label: t('verification.verification'), value: <CompanyVerificationBadge status={verification.status} /> },
              { label: t('verification.vatNumber'), value: verification.vatNumber },
              { label: t('common:labels.phone'), value: company.phone },
              { label: t('common:labels.address'), value: company.address },
              { label: t('verification.submitted'), value: formatDate(verification.submittedAt) },
              { label: t('verification.reviewed'), value: formatDate(verification.reviewedAt) },
              ...(verification.rejectionReason ? [{ label: t('verification.rejectionReason'), value: verification.rejectionReason }] : []),
            ]
          : []
      }
      documents={
        verification
          ? [
              {
                label: t('verification.registrationDocument'),
                url: verification.registrationDocument?.url,
                fileName: verification.registrationDocument?.name,
              },
              {
                label: t('verification.identityDocument'),
                url: verification.identityDocument?.url,
                fileName: verification.identityDocument?.name,
              },
            ]
          : []
      }
    />
  )
}
