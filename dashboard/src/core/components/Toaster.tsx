import { AlertCircle, CheckCircle2, Info, X } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { useToastStore, type ToastTone } from '@/core/store/toastStore'
import { cn } from '@/core/utils/cn'

const ICONS: Record<ToastTone, typeof Info> = { success: CheckCircle2, error: AlertCircle, info: Info }
const TONES: Record<ToastTone, string> = { success: 'text-success', error: 'text-danger', info: 'text-sky-500' }

/** Mounted once in App.tsx. */
export default function Toaster() {
  const { t } = useTranslation()
  const toasts = useToastStore((state) => state.toasts)
  const dismiss = useToastStore((state) => state.dismiss)

  return (
    <div aria-live="polite" className="pointer-events-none fixed right-4 bottom-4 z-[60] flex w-[calc(100%-2rem)] max-w-sm flex-col gap-2">
      {toasts.map((item) => {
        const Icon = ICONS[item.tone]
        return (
          <div
            key={item.id}
            role={item.tone === 'error' ? 'alert' : 'status'}
            className="pointer-events-auto flex animate-toast-in items-start gap-3 rounded-xl border border-slate-200 bg-white px-4 py-3 text-sm shadow-lg dark:border-slate-700 dark:bg-slate-900"
          >
            <Icon className={cn('mt-0.5 size-4.5 shrink-0', TONES[item.tone])} aria-hidden />
            <p className="flex-1 text-slate-800 dark:text-slate-100">{item.message}</p>
            <button type="button" aria-label={t('common:components.toaster.dismiss')} onClick={() => dismiss(item.id)} className="text-slate-400 hover:text-slate-700 dark:hover:text-white">
              <X className="size-4" aria-hidden />
            </button>
          </div>
        )
      })}
    </div>
  )
}
