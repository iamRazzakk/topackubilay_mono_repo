import { zodResolver } from '@hookform/resolvers/zod'
import { useForm } from 'react-hook-form'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'

import { useChangePassword } from '../hooks/useProfile'
import { passwordSchema, type PasswordValues } from '../schemas/profileSchemas'

const EMPTY: PasswordValues = { currentPassword: '', newPassword: '', confirmPassword: '' }

export default function PasswordForm({ isTemporary, onChanged }: { isTemporary?: boolean; onChanged?: () => void }) {
  const changePassword = useChangePassword()
  const {
    register,
    handleSubmit,
    reset,
    formState: { errors },
  } = useForm<PasswordValues>({ resolver: zodResolver(passwordSchema), defaultValues: EMPTY })

  const onSubmit = handleSubmit(({ currentPassword, newPassword }) =>
    changePassword.mutate(
      { currentPassword, newPassword },
      {
        onSuccess: () => {
          reset(EMPTY)
          onChanged?.()
        },
      },
    ),
  )

  return (
    <form onSubmit={onSubmit} noValidate className="space-y-4">
      {changePassword.isError && <Alert tone="danger">{getErrorMessage(changePassword.error)}</Alert>}
      <Input
        label={isTemporary ? 'Temporary password' : 'Current password'}
        type="password"
        autoComplete="current-password"
        required
        hint={isTemporary ? 'The password from your welcome email.' : undefined}
        error={errors.currentPassword?.message}
        {...register('currentPassword')}
      />
      <Input
        label="New password"
        type="password"
        autoComplete="new-password"
        required
        hint="At least 8 characters. Other devices will be signed out."
        error={errors.newPassword?.message}
        {...register('newPassword')}
      />
      <Input
        label="Confirm new password"
        type="password"
        autoComplete="new-password"
        required
        error={errors.confirmPassword?.message}
        {...register('confirmPassword')}
      />
      <div className="flex justify-end">
        <Button type="submit" isLoading={changePassword.isPending}>
          Change password
        </Button>
      </div>
    </form>
  )
}
