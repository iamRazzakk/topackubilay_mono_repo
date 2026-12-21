import Badge, { type BadgeTone } from '@/core/components/ui/Badge'

import type { CompanyStatus, CompanyVerificationStatus } from '../types'

const STATUS_TONES: Record<CompanyStatus, BadgeTone> = { active: 'success', inactive: 'neutral', pending: 'warning' }
const STATUS_LABELS: Record<CompanyStatus, string> = { active: 'Active', inactive: 'Inactive', pending: 'Pending' }

const VERIFICATION_TONES: Record<CompanyVerificationStatus, BadgeTone> = {
  not_submitted: 'neutral',
  pending: 'warning',
  approved: 'success',
  rejected: 'danger',
}
const VERIFICATION_LABELS: Record<CompanyVerificationStatus, string> = {
  not_submitted: 'Not submitted',
  pending: 'To review',
  approved: 'Verified',
  rejected: 'Rejected',
}

export default function CompanyStatusBadge({ status }: { status: CompanyStatus }) {
  return (
    <Badge tone={STATUS_TONES[status] ?? 'neutral'} variant="outline">
      {STATUS_LABELS[status] ?? status}
    </Badge>
  )
}

export function CompanyVerificationBadge({ status }: { status: CompanyVerificationStatus }) {
  return <Badge tone={VERIFICATION_TONES[status] ?? 'neutral'}>{VERIFICATION_LABELS[status] ?? status}</Badge>
}
