import { useTranslation } from 'react-i18next'

import Badge from '@/core/components/ui/Badge'
import type { UserStatus } from '@/types/user'

export default function EmployeeStatusBadge({ status }: { status: UserStatus }) {
  const { t } = useTranslation('employees')
  return status === 'active' ? (
    <Badge tone="success" variant="outline">
      {t('common:status.active')}
    </Badge>
  ) : (
    <Badge tone="danger" variant="outline">
      {t('common:status.inactive')}
    </Badge>
  )
}
