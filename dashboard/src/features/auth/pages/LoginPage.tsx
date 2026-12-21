import { zodResolver } from '@hookform/resolvers/zod'
import { Eye, EyeOff, Lock, Mail } from 'lucide-react'
import { useState } from 'react'
import { useForm } from 'react-hook-form'
import { Link, useNavigate, useSearchParams } from 'react-router'

import { homePathFor, ROUTES } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'

import { useLogin } from '../hooks/useLogin'
import { loginSchema, type LoginValues } from '../schemas/authSchemas'

export default function LoginPage() {
  const navigate = useNavigate()
  const [searchParams] = useSearchParams()
  const [showPassword, setShowPassword] = useState(false)
  const login = useLogin()
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm<LoginValues>({ resolver: zodResolver(loginSchema), defaultValues: { email: '', password: '' } })

  const onSubmit = handleSubmit((values) =>
    login.mutate(values, {
      onSuccess: (session) => {
        const from = searchParams.get('from')
        const safeFrom = from && from.startsWith('/') && !from.startsWith('//') && !from.startsWith(ROUTES.LOGIN) ? from : null
        navigate(safeFrom ?? homePathFor(session.user.role), { replace: true })
      },
    }),
  )

  return (
    <div>
      <h1 className="text-2xl font-semibold tracking-tight text-slate-900 dark:text-white">Welcome back</h1>
      <p className="mt-1.5 text-sm text-slate-500 dark:text-slate-400">Sign in with your admin or company account.</p>

      <form onSubmit={onSubmit} noValidate className="mt-8 space-y-5">
        {login.isError && <Alert tone="danger">{getErrorMessage(login.error)}</Alert>}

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
        <Input
          label="Password"
          type={showPassword ? 'text' : 'password'}
          autoComplete="current-password"
          placeholder="Your password"
          leading={<Lock className="size-4" aria-hidden />}
          trailing={
            <button
              type="button"
              aria-label={showPassword ? 'Hide password' : 'Show password'}
              onClick={() => setShowPassword((value) => !value)}
              className="grid size-7 place-items-center rounded-md text-slate-400 hover:text-slate-700 dark:hover:text-white"
            >
              {showPassword ? <EyeOff className="size-4" aria-hidden /> : <Eye className="size-4" aria-hidden />}
            </button>
          }
          error={errors.password?.message}
          {...register('password')}
        />

        <div className="flex justify-end">
          <Link to={ROUTES.FORGOT_PASSWORD} className="text-sm font-medium text-primary hover:underline">
            Forgot password?
          </Link>
        </div>

        <Button type="submit" className="w-full" isLoading={login.isPending}>
          Sign in
        </Button>
      </form>
    </div>
  )
}
