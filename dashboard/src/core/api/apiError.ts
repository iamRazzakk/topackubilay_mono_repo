import { isAxiosError } from 'axios'

import i18n from '@/core/i18n'

interface ErrorBody {
  message?: string
  errors?: Array<{ path?: string; message?: string }>
}

/** Turns any thrown value into a readable message (server messages are shown as sent). */
export function getErrorMessage(error: unknown, fallback?: string): string {
  const fallbackMessage = fallback ?? i18n.t('common:errors.generic')
  if (isAxiosError<ErrorBody>(error)) {
    if (!error.response) {
      return error.code === 'ECONNABORTED'
        ? i18n.t('common:errors.timeout')
        : i18n.t('common:errors.unreachable')
    }
    const body = error.response.data
    const firstFieldError = body?.errors?.find((item) => item.message)?.message
    return firstFieldError ?? body?.message ?? fallbackMessage
  }
  if (error instanceof Error && error.message) return error.message
  return fallbackMessage
}
