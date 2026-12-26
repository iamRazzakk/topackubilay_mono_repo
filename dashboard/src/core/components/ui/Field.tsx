import type { ReactNode } from 'react'
import { useTranslation } from 'react-i18next'

import { translateMessage } from '@/core/i18n'

import { cn } from '@/core/utils/cn'

import { fieldIds } from './fieldIds'

export interface FieldProps {
  id: string
  label?: ReactNode
  required?: boolean
  optional?: boolean
  hint?: ReactNode
  error?: string
  className?: string
  children: ReactNode
}

/** Label (+ required * / optional), the control, hint and error. Shared by Input / Select / Textarea. */
export default function Field({ id, label, required, optional, hint, error, className, children }: FieldProps) {
  const { t } = useTranslation()
  const { hintId, errorId } = fieldIds(id)
  return (
    <div className={cn('space-y-1.5', className)}>
      {label && (
        <label htmlFor={id} className="block text-sm font-medium text-slate-700 dark:text-slate-200">
          {label}
          {required && (
            <span className="ml-0.5 text-danger" aria-hidden>
              *
            </span>
          )}
          {optional && <span className="ml-1 font-normal text-slate-400">({t('common:optional')})</span>}
        </label>
      )}
      {children}
      {hint && !error && (
        <p id={hintId} className="text-xs text-slate-500 dark:text-slate-400">
          {hint}
        </p>
      )}
      {error && (
        <p id={errorId} role="alert" className="text-xs font-medium text-danger">
          {translateMessage(error)}
        </p>
      )}
    </div>
  )
}
