import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import FormSkeleton from '@/core/components/FormSkeleton'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Avatar from '@/core/components/ui/Avatar'
import Badge from '@/core/components/ui/Badge'
import { useAuthStore } from '@/core/store/authStore'
import { formatDate } from '@/core/utils/format'

import PasswordForm from '../components/PasswordForm'
import ProfileForm from '../components/ProfileForm'
import { useProfile } from '../hooks/useProfile'

export default function ProfilePage() {
  const { data, isLoading, error } = useProfile()
  const storedUser = useAuthStore((state) => state.user)
  const user = data ?? storedUser

  return (
    <div className="space-y-6">
      <HeroBanner className="mb-0" title="Profile" subtitle="Your admin account details and password." />
      {error && <Alert tone="danger">{getErrorMessage(error)}</Alert>}

      {user && (
        <div className="flex items-center gap-4 rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
          <Avatar name={user.name} src={user.avatar} size="lg" />
          <div className="min-w-0">
            <p className="truncate text-lg font-semibold">{user.name}</p>
            <p className="truncate text-sm text-slate-500 dark:text-slate-400">{user.email}</p>
            <div className="mt-1.5 flex flex-wrap items-center gap-2 text-xs text-slate-500">
              <Badge tone="primary">Platform admin</Badge>
              <span>Member since {formatDate(user.createdAt)}</span>
            </div>
          </div>
        </div>
      )}

      <div className="grid gap-6 xl:grid-cols-2">
        <SectionCard title="Personal details">
          <div className="rounded-xl bg-white p-5 dark:bg-slate-900">
            {isLoading && !user ? <FormSkeleton fields={3} /> : user && <ProfileForm user={user} />}
          </div>
        </SectionCard>
        <SectionCard title="Change password">
          <div className="rounded-xl bg-white p-5 dark:bg-slate-900">
            <PasswordForm isTemporary={user?.mustChangePassword} />
          </div>
        </SectionCard>
      </div>
    </div>
  )
}
