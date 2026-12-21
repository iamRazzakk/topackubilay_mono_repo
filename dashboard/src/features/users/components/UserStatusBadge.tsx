import Badge, { type BadgeTone } from '@/core/components/ui/Badge'
import type { UserStatus } from '@/types/user'

const TONES: Record<UserStatus, BadgeTone> = {
  active: 'success',
  blocked: 'danger',
  pending: 'warning',
  rejected: 'neutral',
}

const LABELS: Record<UserStatus, string> = {
  active: 'Active',
  blocked: 'Blocked',
  pending: 'Pending',
  rejected: 'Rejected',
}

export default function UserStatusBadge({ status }: { status: UserStatus }) {
  return (
    <Badge tone={TONES[status] ?? 'neutral'} variant="outline">
      {LABELS[status] ?? status}
    </Badge>
  )
}
