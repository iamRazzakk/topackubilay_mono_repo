import { Check, Copy } from 'lucide-react'
import { useEffect, useState } from 'react'
import { useTranslation } from 'react-i18next'

import { toast } from '@/core/store/toastStore'

/** Shortened id + a copy-to-clipboard button. */
export default function CopyableId({ value, label }: { value: string; label: string }) {
  const { t } = useTranslation('payouts')
  const [copied, setCopied] = useState(false)

  useEffect(() => {
    if (!copied) return
    const timer = window.setTimeout(() => setCopied(false), 1500)
    return () => window.clearTimeout(timer)
  }, [copied])

  if (!value) return <span className="text-slate-400">—</span>

  const copy = async (event: React.MouseEvent) => {
    event.stopPropagation()
    try {
      await navigator.clipboard.writeText(value)
      setCopied(true)
      toast.success(t('copy.copied', { label }))
    } catch {
      toast.error(t('copy.failed'))
    }
  }

  return (
    <span className="inline-flex max-w-full items-center gap-1.5">
      <code title={value} className="truncate font-mono text-xs text-slate-700 dark:text-slate-200">
        {value.length > 18 ? `${value.slice(0, 10)}…${value.slice(-6)}` : value}
      </code>
      <button
        type="button"
        onClick={copy}
        aria-label={t('copy.ariaLabel', { label: label.toLowerCase(), value })}
        className="grid size-7 shrink-0 place-items-center rounded-md text-slate-400 hover:bg-slate-100 hover:text-slate-700 dark:hover:bg-slate-800 dark:hover:text-white"
      >
        {copied ? <Check className="size-3.5 text-success" aria-hidden /> : <Copy className="size-3.5" aria-hidden />}
      </button>
    </span>
  )
}
