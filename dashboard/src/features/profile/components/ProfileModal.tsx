import { useTranslation } from 'react-i18next'

import Modal from '@/core/components/ui/Modal'
import { useAuthStore } from '@/core/store/authStore'
import { useUiStore } from '@/core/store/uiStore'

import PasswordForm from './PasswordForm'
import ProfileForm from './ProfileForm'

/** Company admin: name + password in one dialog (opened from the sidebar or the password banner). */
export default function ProfileModal() {
  const { t } = useTranslation('profile')
  const isOpen = useUiStore((state) => state.isAccountModalOpen)
  const close = useUiStore((state) => state.closeAccountModal)
  const user = useAuthStore((state) => state.user)
  if (!user) return null

  return (
    <Modal open={isOpen} onClose={close} title={t('modal.title')} description={user.email} size="lg">
      <div className="space-y-8">
        {!user.mustChangePassword && (
          <section>
            <h3 className="mb-3 text-sm font-semibold text-slate-900 dark:text-white">{t('modal.profile')}</h3>
            <ProfileForm user={user} />
          </section>
        )}
        <section>
          <h3 className="mb-1 text-sm font-semibold text-slate-900 dark:text-white">
            {user.mustChangePassword ? t('modal.chooseOwnPassword') : t('modal.password')}
          </h3>
          {user.mustChangePassword && (
            <p className="mb-3 text-sm text-slate-500 dark:text-slate-400">{t('modal.temporaryNotice')}</p>
          )}
          <PasswordForm isTemporary={user.mustChangePassword} onChanged={close} />
        </section>
      </div>
    </Modal>
  )
}
