import Badge from '@/core/components/ui/Badge'
import type { UserStatus } from '@/types/user'

export default function EmployeeStatusBadge({ status }: { status: UserStatus }) {
  return status === 'active' ? (
    <Badge tone="success" variant="outline">
      Active
    </Badge>
  ) : (
    <Badge tone="danger" variant="outline">
      Inactive
    </Badge>
  )
}
