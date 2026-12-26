import { ExternalLink, FileText } from 'lucide-react'
import { useEffect, useState, type ReactNode } from 'react'
import { useTranslation } from 'react-i18next'

import Alert from './Alert'
import Button from './ui/Button'
import Modal from './ui/Modal'
import Textarea from './ui/Textarea'

export interface VerificationDetail {
  label: string
  value: ReactNode
}

export interface VerificationDocument {
  label: string
  url?: string | null
  fileName?: string | null
}

export interface VerificationModalProps {
  open: boolean
  onClose: () => void
  title: string
  subtitle?: ReactNode
  details: VerificationDetail[]
  documents: VerificationDocument[]
  /** optional: the reject reason may be empty. required: it must be filled in. */
  rejectReason?: 'optional' | 'required'
  onApprove: () => void
  onReject: (reason: string | undefined) => void
  isApproving?: boolean
  isRejecting?: boolean
  /** Hide the decision buttons (already decided). */
  readOnly?: boolean
  error?: string | null
}

function isImage(url: string, fileName?: string | null) {
  return /\.(png|jpe?g|gif|webp|svg)(\?|$)/i.test(fileName ?? url)
}

/** Applicant details + document previews + Approve / Reject with a reason. */
export default function VerificationModal({
  open,
  onClose,
  title,
  subtitle,
  details,
  documents,
  rejectReason = 'optional',
  onApprove,
  onReject,
  isApproving,
  isRejecting,
  readOnly,
  error,
}: VerificationModalProps) {
  const { t } = useTranslation()
  const [isRejectMode, setRejectMode] = useState(false)
  const [reason, setReason] = useState('')
  const [reasonError, setReasonError] = useState<string>()

  useEffect(() => {
    if (open) {
      setRejectMode(false)
      setReason('')
      setReasonError(undefined)
    }
  }, [open])

  const submitReject = () => {
    const trimmed = reason.trim()
    if (rejectReason === 'required' && trimmed.length < 3) {
      setReasonError(t('common:components.verification.reasonTooShort'))
      return
    }
    onReject(trimmed || undefined)
  }

  const busy = isApproving || isRejecting

  return (
    <Modal
      open={open}
      onClose={busy ? () => undefined : onClose}
      title={title}
      description={subtitle}
      size="lg"
      footer={
        readOnly ? (
          <Button variant="outline" onClick={onClose}>
            {t('common:actions.close')}
          </Button>
        ) : isRejectMode ? (
          <>
            <Button variant="outline" onClick={() => setRejectMode(false)} disabled={busy}>
              {t('common:actions.back')}
            </Button>
            <Button variant="danger" onClick={submitReject} isLoading={isRejecting}>
              {t('common:components.verification.rejectApplication')}
            </Button>
          </>
        ) : (
          <>
            <Button variant="outline-primary" onClick={() => setRejectMode(true)} disabled={busy}>
              {t('common:actions.reject')}
            </Button>
            <Button onClick={onApprove} isLoading={isApproving}>
              {t('common:actions.approve')}
            </Button>
          </>
        )
      }
    >
      <div className="space-y-6">
        {error && <Alert tone="danger">{error}</Alert>}

        <dl className="grid gap-x-6 gap-y-4 sm:grid-cols-2">
          {details.map((detail) => (
            <div key={detail.label}>
              <dt className="text-xs font-medium tracking-wide text-slate-500 uppercase dark:text-slate-400">{detail.label}</dt>
              <dd className="mt-1 text-sm break-words text-slate-900 dark:text-slate-100">{detail.value || '—'}</dd>
            </div>
          ))}
        </dl>

        <div>
          <h3 className="mb-3 text-sm font-semibold text-slate-900 dark:text-white">{t('common:components.verification.documents')}</h3>
          {documents.length === 0 ? (
            <p className="text-sm text-slate-500">{t('common:components.verification.noDocuments')}</p>
          ) : (
            <div className="grid gap-4 sm:grid-cols-2">
              {documents.map((document) => (
                <figure key={document.label} className="overflow-hidden rounded-xl border border-slate-200 dark:border-slate-800">
                  <div className="grid h-44 place-items-center bg-slate-50 dark:bg-slate-950">
                    {document.url && isImage(document.url, document.fileName) ? (
                      <img src={document.url} alt={document.label} className="size-full object-contain" />
                    ) : (
                      <FileText className="size-10 text-slate-400" aria-hidden />
                    )}
                  </div>
                  <figcaption className="flex items-center justify-between gap-2 px-3 py-2 text-sm">
                    <span className="truncate font-medium">{document.label}</span>
                    {document.url ? (
                      <a href={document.url} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 text-primary hover:underline">
                        {t('common:components.verification.open')} <ExternalLink className="size-3.5" aria-hidden />
                      </a>
                    ) : (
                      <span className="text-slate-400">{t('common:components.verification.missing')}</span>
                    )}
                  </figcaption>
                </figure>
              ))}
            </div>
          )}
        </div>

        {isRejectMode && (
          <Textarea
            label={t('common:components.verification.reasonLabel')}
            required={rejectReason === 'required'}
            optional={rejectReason === 'optional'}
            placeholder={t('common:components.verification.reasonPlaceholder')}
            hint={t('common:components.verification.reasonHint')}
            value={reason}
            onChange={(event) => {
              setReason(event.target.value)
              setReasonError(undefined)
            }}
            error={reasonError}
            autoFocus
          />
        )}
      </div>
    </Modal>
  )
}
