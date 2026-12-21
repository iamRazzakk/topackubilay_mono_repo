import { isAxiosError } from 'axios'

interface ErrorBody {
  message?: string
  errors?: Array<{ path?: string; message?: string }>
}

/** Turns any thrown value into a readable message. */
export function getErrorMessage(error: unknown, fallback = 'Something went wrong. Please try again.'): string {
  if (isAxiosError<ErrorBody>(error)) {
    if (!error.response) {
      return error.code === 'ECONNABORTED'
        ? 'The server took too long to answer. Please try again.'
        : 'Cannot reach the server. Check your connection.'
    }
    const body = error.response.data
    const firstFieldError = body?.errors?.find((item) => item.message)?.message
    return firstFieldError ?? body?.message ?? fallback
  }
  if (error instanceof Error && error.message) return error.message
  return fallback
}
