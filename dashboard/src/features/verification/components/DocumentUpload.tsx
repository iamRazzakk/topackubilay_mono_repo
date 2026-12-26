import { FileText, UploadCloud, X } from 'lucide-react'
import { useId, useRef, useState, type DragEvent } from 'react'
import { useTranslation } from 'react-i18next'

import { translateMessage } from '@/core/i18n'

import { cn } from '@/core/utils/cn'

import { ACCEPT_ATTRIBUTE } from '../constants'
import { formatDecimal } from '@/core/utils/format'

export interface DocumentUploadProps {
  label: string
  description?: string
  file: File | null
  onChange: (file: File | null) => void
  error?: string
  disabled?: boolean
}

function formatSize(bytes: number) {
  return bytes >= 1024 * 1024 ? `${formatDecimal(bytes / 1024 / 1024)} MB` : `${Math.max(1, Math.round(bytes / 1024))} KB`
}

/** Drop zone / file picker for one document (PDF or image). */
export default function DocumentUpload({ label, description, file, onChange, error, disabled }: DocumentUploadProps) {
  const { t } = useTranslation('verification')
  const inputId = useId()
  const inputRef = useRef<HTMLInputElement>(null)
  const [isDragging, setDragging] = useState(false)

  const onDrop = (event: DragEvent<HTMLLabelElement>) => {
    event.preventDefault()
    setDragging(false)
    if (disabled) return
    const dropped = event.dataTransfer.files?.[0]
    if (dropped) onChange(dropped)
  }

  return (
    <div className="space-y-1.5">
      <p className="text-sm font-medium text-slate-700 dark:text-slate-200">
        {label}
        <span className="ml-0.5 text-danger" aria-hidden>
          *
        </span>
      </p>
      {file ? (
        <div className="flex items-center gap-3 rounded-xl border border-slate-200 bg-white px-4 py-3 dark:border-slate-700 dark:bg-slate-900">
          <span className="grid size-10 shrink-0 place-items-center rounded-lg bg-primary-soft text-primary dark:bg-primary/20">
            <FileText className="size-5" aria-hidden />
          </span>
          <div className="min-w-0 flex-1">
            <p className="truncate text-sm font-medium">{file.name}</p>
            <p className="text-xs text-slate-500">{formatSize(file.size)}</p>
          </div>
          <button
            type="button"
            aria-label={t('upload.remove', { name: file.name })}
            disabled={disabled}
            onClick={() => {
              onChange(null)
              if (inputRef.current) inputRef.current.value = ''
            }}
            className="grid size-8 place-items-center rounded-lg text-slate-500 hover:bg-slate-100 hover:text-danger dark:hover:bg-slate-800"
          >
            <X className="size-4" aria-hidden />
          </button>
        </div>
      ) : (
        <label
          htmlFor={inputId}
          onDragOver={(event) => {
            event.preventDefault()
            setDragging(true)
          }}
          onDragLeave={() => setDragging(false)}
          onDrop={onDrop}
          className={cn(
            'flex cursor-pointer flex-col items-center justify-center rounded-xl border-2 border-dashed px-4 py-8 text-center transition',
            isDragging ? 'border-primary bg-primary-soft/60 dark:bg-primary/10' : 'border-slate-300 bg-white hover:border-primary dark:border-slate-700 dark:bg-slate-900',
            error && 'border-danger',
            disabled && 'pointer-events-none opacity-60',
          )}
        >
          <UploadCloud className="size-7 text-primary" aria-hidden />
          <span className="mt-2 text-sm font-medium">
            <span className="text-primary">{t('upload.chooseFile')}</span> {t('upload.orDragHere')}
          </span>
          <span className="mt-1 text-xs text-slate-500">{description ?? t('upload.formats')}</span>
        </label>
      )}
      <input
        ref={inputRef}
        id={inputId}
        type="file"
        accept={ACCEPT_ATTRIBUTE}
        className="sr-only"
        disabled={disabled}
        aria-invalid={error ? true : undefined}
        onChange={(event) => onChange(event.target.files?.[0] ?? null)}
      />
      {error && (
        <p role="alert" className="text-xs font-medium text-danger">
          {translateMessage(error)}
        </p>
      )}
    </div>
  )
}
