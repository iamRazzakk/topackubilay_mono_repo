import { localeOf } from '@/core/i18n'

/** Locale of the current interface language (en-GB, fr-BE, nl-BE). */
const locale = () => localeOf()

function toDate(value: string | number | Date | null | undefined): Date | null {
  if (value === null || value === undefined || value === '') return null
  const date = value instanceof Date ? value : new Date(value)
  return Number.isNaN(date.getTime()) ? null : date
}

/** 21 Dec 2026 */
export function formatDate(value: string | number | Date | null | undefined, fallback = '—'): string {
  const date = toDate(value)
  return date ? date.toLocaleDateString(locale(), { day: '2-digit', month: 'short', year: 'numeric' }) : fallback
}

/** 21-12-2026 */
export function formatDateNumeric(value: string | number | Date | null | undefined, fallback = '—'): string {
  const date = toDate(value)
  if (!date) return fallback
  const day = String(date.getDate()).padStart(2, '0')
  const month = String(date.getMonth() + 1).padStart(2, '0')
  return `${day}-${month}-${date.getFullYear()}`
}

/** 21 Dec 2026, 14:05 */
export function formatDateTime(value: string | number | Date | null | undefined, fallback = '—'): string {
  const date = toDate(value)
  return date
    ? date.toLocaleString(locale(), { day: '2-digit', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' })
    : fallback
}

/** 14:05 */
export function formatTime(value: string | number | Date | null | undefined, fallback = ''): string {
  const date = toDate(value)
  return date ? date.toLocaleTimeString(locale(), { hour: '2-digit', minute: '2-digit' }) : fallback
}

export function formatNumber(value: number | null | undefined): string {
  return new Intl.NumberFormat(locale()).format(value ?? 0)
}

/** Amounts from the API are euros (numbers). */
export function formatCurrency(value: number | null | undefined, currency = 'EUR'): string {
  return new Intl.NumberFormat(locale(), { style: 'currency', currency, minimumFractionDigits: 2 }).format(value ?? 0)
}

/** 4.5 / 4,5: a number with fixed decimals in the current language. */
export function formatDecimal(value: number | null | undefined, digits = 1): string {
  return new Intl.NumberFormat(locale(), { minimumFractionDigits: digits, maximumFractionDigits: digits }).format(value ?? 0)
}

/** 12.3K */
export function formatCompact(value: number | null | undefined): string {
  return new Intl.NumberFormat(locale(), { notation: 'compact', maximumFractionDigits: 1 }).format(value ?? 0)
}
