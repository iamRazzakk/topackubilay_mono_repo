import { KeyRound } from 'lucide-react'
import { Link } from 'react-router'

import { ROUTES } from '@/app/router/routes'
import Button from '@/core/components/ui/Button'
import { useAuthStore } from '@/core/store/authStore'
import { useUiStore } from '@/core/store/uiStore'

/** Shown while the account still uses an emailed temporary password. */
export default function PasswordChangeBanner() {
  const user = useAuthStore((state) => state.user)
  const openAccountModal = useUiStore((state) => state.openAccountModal)
  if (!user?.mustChangePassword) return null

  return (
    <div role="status" className="mb-6 flex flex-col gap-3 rounded-2xl border border-warning/40 bg-warning/10 px-5 py-4 sm:flex-row sm:items-center sm:justify-between">
      <div className="flex items-start gap-3">
        <KeyRound className="mt-0.5 size-5 shrink-0 text-amber-600" aria-hidden />
        <div>
          <p className="font-semibold text-amber-900 dark:text-amber-100">Choose your own password</p>
          <p className="text-sm text-amber-800 dark:text-amber-200">You signed in with a temporary password from your email. Set a new one to secure your account.</p>
        </div>
      </div>
      {user.role === 'company_admin' ? (
        <Button size="sm" onClick={openAccountModal}>
          Change password
        </Button>
      ) : (
        <Link to={ROUTES.PROFILE} className="inline-flex h-8 items-center rounded-lg bg-primary px-3 text-xs font-medium text-white hover:bg-primary-hover">
          Change password
        </Link>
      )}
    </div>
  )
}
