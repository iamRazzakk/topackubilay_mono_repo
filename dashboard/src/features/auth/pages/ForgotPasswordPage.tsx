import { zodResolver } from '@hookform/resolvers/zod'
import { ArrowLeft, Mail } from 'lucide-react'
import { useState } from 'react'
import { useForm } from 'react-hook-form'
import { Link, useNavigate } from 'react-router'

import { ROUTES } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'

import { useForgotPassword, useResetPassword } from '../hooks/useForgotPassword'
import {
  forgotPasswordSchema,
  resetPasswordSchema,
  type ForgotPasswordValues,
  type ResetPasswordValues,
} from '../schemas/authSchemas'

export default function ForgotPasswordPage() {
  const [email, setEmail] = useState<string | null>(null)

  return (
    <div>
      <Link to={ROUTES.LOGIN} className="mb-6 inline-flex items-center gap-1.5 text-sm font-medium text-slate-500 hover:text-slate-900 dark:hover:text-white">
        <ArrowLeft className="size-4" aria-hidden /> Back to sign in
      </Link>
      {email ? <ResetStep email={email} onChangeEmail={() => setEmail(null)} /> : <EmailStep onSent={setEmail} />}
    </div>
  )
}

function EmailStep({ onSent }: { onSent: (email: string) => void }) {
  const forgotPassword = useForgotPassword()
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm<ForgotPasswordValues>({ resolver: zodResolver(forgotPasswordSchema), defaultValues: { email: '' } })

  const onSubmit = handleSubmit(({ email }) => forgotPassword.mutate(email, { onSuccess: () => onSent(email) }))

  return (
    <>
      <h1 className="text-2xl font-semibold tracking-tight">Forgot your password?</h1>
      <p className="mt-1.5 text-sm text-slate-500 dark:text-slate-400">Enter your email and we will send you a 6-digit code.</p>
      <form onSubmit={onSubmit} noValidate className="mt-8 space-y-5">
        {forgotPassword.isError && <Alert tone="danger">{getErrorMessage(forgotPassword.error)}</Alert>}
        <Input
          label="Email"
          type="email"
          autoComplete="email"
          placeholder="e.g. admin@belwork.be"
          leading={<Mail className="size-4" aria-hidden />}
          error={errors.email?.message}
          autoFocus
          {...register('email')}
        />
        <Button type="submit" className="w-full" isLoading={forgotPassword.isPending}>
          Send code
        </Button>
      </form>
    </>
  )
}

function ResetStep({ email, onChangeEmail }: { email: string; onChangeEmail: () => void }) {
  const navigate = useNavigate()
  const resetPassword = useResetPassword()
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm<ResetPasswordValues>({
    resolver: zodResolver(resetPasswordSchema),
    defaultValues: { code: '', newPassword: '', confirmPassword: '' },
  })

  const onSubmit = handleSubmit(({ code, newPassword }) =>
    resetPassword.mutate({ email, code, newPassword }, { onSuccess: () => navigate(ROUTES.LOGIN, { replace: true }) }),
  )

  return (
    <>
      <h1 className="text-2xl font-semibold tracking-tight">Check your email</h1>
      <p className="mt-1.5 text-sm text-slate-500 dark:text-slate-400">
        If an account exists for <span className="font-medium text-slate-900 dark:text-white">{email}</span>, a code is on its way.{' '}
        <button type="button" onClick={onChangeEmail} className="font-medium text-primary hover:underline">
          Use another email
        </button>
      </p>
      <form onSubmit={onSubmit} noValidate className="mt-8 space-y-5">
        {resetPassword.isError && <Alert tone="danger">{getErrorMessage(resetPassword.error)}</Alert>}
        <Input
          label="Code"
          inputMode="numeric"
          autoComplete="one-time-code"
          maxLength={6}
          placeholder="e.g. 482913"
          required
          error={errors.code?.message}
          autoFocus
          {...register('code')}
        />
        <Input
          label="New password"
          type="password"
          autoComplete="new-password"
          required
          hint="At least 8 characters."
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
        <Button type="submit" className="w-full" isLoading={resetPassword.isPending}>
          Update password
        </Button>
      </form>
    </>
  )
}
