import { zodResolver } from '@hookform/resolvers/zod'
import { useEffect } from 'react'
import { useForm } from 'react-hook-form'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import type { User } from '@/types/user'

import { useUpdateProfile } from '../hooks/useProfile'
import { profileSchema, type ProfileValues } from '../schemas/profileSchemas'

export default function ProfileForm({ user, onSaved }: { user: User; onSaved?: () => void }) {
  const { t } = useTranslation('profile')
  const updateProfile = useUpdateProfile()
  const {
    register,
    handleSubmit,
    reset,
    formState: { errors, isDirty },
  } = useForm<ProfileValues>({ resolver: zodResolver(profileSchema), defaultValues: { name: user.name, phone: user.phone ?? '' } })

  useEffect(() => {
    reset({ name: user.name, phone: user.phone ?? '' })
  }, [user.name, user.phone, reset])

  const onSubmit = handleSubmit((values) =>
    updateProfile.mutate({ name: values.name, phone: values.phone || undefined }, { onSuccess: () => onSaved?.() }),
  )

  return (
    <form onSubmit={onSubmit} noValidate className="space-y-4">
      {updateProfile.isError && <Alert tone="danger">{getErrorMessage(updateProfile.error)}</Alert>}
      <Input label={t('form.nameLabel')} required placeholder={t('form.namePlaceholder')} error={errors.name?.message} {...register('name')} />
      <Input label={t('form.emailLabel')} type="email" value={user.email} disabled readOnly hint={t('form.emailHint')} />
      <Input label={t('form.phoneLabel')} optional type="tel" placeholder={t('form.phonePlaceholder')} error={errors.phone?.message} {...register('phone')} />
      <div className="flex justify-end">
        <Button type="submit" isLoading={updateProfile.isPending} disabled={!isDirty}>
          {t('form.saveProfile')}
        </Button>
      </div>
    </form>
  )
}
