import { zodResolver } from '@hookform/resolvers/zod'
import { ArrowLeft, Mail } from 'lucide-react'
import { useState } from 'react'
import { useForm } from 'react-hook-form'
import { Trans, useTranslation } from 'react-i18next'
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
  const { t } = useTranslation('auth')
  const [email, setEmail] = useState<string | null>(null)

  return (
    <div>
      <Link to={ROUTES.LOGIN} className="mb-6 inline-flex items-center gap-1.5 text-sm font-medium text-slate-500 hover:text-slate-900 dark:hover:text-white">
        <ArrowLeft className="size-4" aria-hidden /> {t('forgot.backToSignIn')}
      </Link>
      {email ? <ResetStep email={email} onChangeEmail={() => setEmail(null)} /> : <EmailStep onSent={setEmail} />}
    </div>
  )
}

function EmailStep({ onSent }: { onSent: (email: string) => void }) {
  const { t } = useTranslation('auth')
  const forgotPassword = useForgotPassword()
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm<ForgotPasswordValues>({ resolver: zodResolver(forgotPasswordSchema), defaultValues: { email: '' } })

  const onSubmit = handleSubmit(({ email }) => forgotPassword.mutate(email, { onSuccess: () => onSent(email) }))

  return (
    <>
      <h1 className="text-2xl font-semibold tracking-tight">{t('forgot.title')}</h1>
      <p className="mt-1.5 text-sm text-slate-500 dark:text-slate-400">{t('forgot.subtitle')}</p>
      <form onSubmit={onSubmit} noValidate className="mt-8 space-y-5">
        {forgotPassword.isError && <Alert tone="danger">{getErrorMessage(forgotPassword.error)}</Alert>}
        <Input
          label={t('login.emailLabel')}
          type="email"
          autoComplete="email"
          placeholder={t('login.emailPlaceholder')}
          leading={<Mail className="size-4" aria-hidden />}
          error={errors.email?.message}
          autoFocus
          {...register('email')}
        />
        <Button type="submit" className="w-full" isLoading={forgotPassword.isPending}>
          {t('forgot.submit')}
        </Button>
      </form>
    </>
  )
}

function ResetStep({ email, onChangeEmail }: { email: string; onChangeEmail: () => void }) {
  const { t } = useTranslation('auth')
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
      <h1 className="text-2xl font-semibold tracking-tight">{t('reset.title')}</h1>
      <p className="mt-1.5 text-sm text-slate-500 dark:text-slate-400">
        <Trans
          t={t}
          i18nKey="reset.codeSent"
          values={{ email }}
          components={{ email: <span className="font-medium text-slate-900 dark:text-white" /> }}
        />{' '}
        <button type="button" onClick={onChangeEmail} className="font-medium text-primary hover:underline">
          {t('reset.useAnotherEmail')}
        </button>
      </p>
      <form onSubmit={onSubmit} noValidate className="mt-8 space-y-5">
        {resetPassword.isError && <Alert tone="danger">{getErrorMessage(resetPassword.error)}</Alert>}
        <Input
          label={t('reset.codeLabel')}
          inputMode="numeric"
          autoComplete="one-time-code"
          maxLength={6}
          placeholder={t('reset.codePlaceholder')}
          required
          error={errors.code?.message}
          autoFocus
          {...register('code')}
        />
        <Input
          label={t('reset.newPasswordLabel')}
          type="password"
          autoComplete="new-password"
          required
          hint={t('reset.newPasswordHint')}
          error={errors.newPassword?.message}
          {...register('newPassword')}
        />
        <Input
          label={t('reset.confirmPasswordLabel')}
          type="password"
          autoComplete="new-password"
          required
          error={errors.confirmPassword?.message}
          {...register('confirmPassword')}
        />
        <Button type="submit" className="w-full" isLoading={resetPassword.isPending}>
          {t('reset.submit')}
        </Button>
      </form>
    </>
  )
}
