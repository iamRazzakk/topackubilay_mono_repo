import { useTranslation } from 'react-i18next'

import Badge, { type BadgeTone } from '@/core/components/ui/Badge'

import type { CompanyStatus, CompanyVerificationStatus } from '../types'

const STATUS_TONES: Record<CompanyStatus, BadgeTone> = { active: 'success', inactive: 'neutral', pending: 'warning' }
/** Translation keys, translated at render. */
const STATUS_LABELS: Record<CompanyStatus, string> = {
  active: 'common:status.active',
  inactive: 'common:status.inactive',
  pending: 'common:status.pending',
}

const VERIFICATION_TONES: Record<CompanyVerificationStatus, BadgeTone> = {
  not_submitted: 'neutral',
  pending: 'warning',
  approved: 'success',
  rejected: 'danger',
}
const VERIFICATION_LABELS: Record<CompanyVerificationStatus, string> = {
  not_submitted: 'companies:status.notSubmitted',
  pending: 'companies:status.toReview',
  approved: 'common:status.verified',
  rejected: 'common:status.rejected',
}

export default function CompanyStatusBadge({ status }: { status: CompanyStatus }) {
  const { t } = useTranslation('companies')
  return (
    <Badge tone={STATUS_TONES[status] ?? 'neutral'} variant="outline">
      {STATUS_LABELS[status] ? t(STATUS_LABELS[status]) : status}
    </Badge>
  )
}

export function CompanyVerificationBadge({ status }: { status: CompanyVerificationStatus }) {
  const { t } = useTranslation('companies')
  return <Badge tone={VERIFICATION_TONES[status] ?? 'neutral'}>{VERIFICATION_LABELS[status] ? t(VERIFICATION_LABELS[status]) : status}</Badge>
}
