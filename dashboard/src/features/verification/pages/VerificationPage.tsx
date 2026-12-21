import { zodResolver } from '@hookform/resolvers/zod'
import { ExternalLink, FileText } from 'lucide-react'
import { Controller, useForm } from 'react-hook-form'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import FormSkeleton from '@/core/components/FormSkeleton'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'
import Input from '@/core/components/ui/Input'
import { formatDate } from '@/core/utils/format'

import DocumentUpload from '../components/DocumentUpload'
import ValidationProgress from '../components/ValidationProgress'
import { VERIFICATION_STATUS } from '../constants'
import { useSubmitVerification, useVerification } from '../hooks/useVerification'
import { verificationSchema, type VerificationValues } from '../schemas/verificationSchemas'
import type { CompanyVerification, VerificationDocument } from '../types'

export default function VerificationPage() {
  const { data: verification, isLoading, error } = useVerification()
  const canSubmit = verification && (verification.status === 'not_submitted' || verification.status === 'rejected')

  return (
    <div className="space-y-6">
      <HeroBanner
        className="mb-0"
        title="Corporate identity"
        subtitle="Verify your company to receive work requests and payouts. We check your VAT number and two documents."
      />

      {error && <Alert tone="danger">{getErrorMessage(error)}</Alert>}

      <SectionCard
        title="Verification status"
        actions={verification && <Badge tone={VERIFICATION_STATUS[verification.status].tone}>{VERIFICATION_STATUS[verification.status].label}</Badge>}
      >
        {isLoading || !verification ? (
          <FormSkeleton fields={1} />
        ) : (
          <div className="space-y-4 rounded-xl bg-white p-5 dark:bg-slate-900">
            <ValidationProgress status={verification.status} />
            <StatusMessage verification={verification} />
          </div>
        )}
      </SectionCard>

      {isLoading ? (
        <SectionCard title="Documents">
          <FormSkeleton fields={3} />
        </SectionCard>
      ) : canSubmit ? (
        <SubmitForm defaultVatNumber={verification.vatNumber ?? ''} />
      ) : verification ? (
        <SubmittedDocuments verification={verification} />
      ) : null}
    </div>
  )
}

function StatusMessage({ verification }: { verification: CompanyVerification }) {
  switch (verification.status) {
    case 'approved':
      return <Alert tone="success" title="Your company is verified">Verified on {formatDate(verification.reviewedAt)}.</Alert>
    case 'pending':
      return (
        <Alert tone="info" title="We are reviewing your documents">
          Submitted on {formatDate(verification.submittedAt)}. You will get a notification when the review is done.
        </Alert>
      )
    case 'rejected':
      return (
        <Alert tone="danger" title="Your verification was rejected">
          {verification.rejectionReason ?? 'Please check your documents and submit them again.'}
        </Alert>
      )
    default:
      return <Alert tone="warning">Submit your VAT number and documents below to start the verification.</Alert>
  }
}

function SubmitForm({ defaultVatNumber }: { defaultVatNumber: string }) {
  const submitVerification = useSubmitVerification()
  const {
    register,
    control,
    handleSubmit,
    formState: { errors },
  } = useForm<VerificationValues>({
    resolver: zodResolver(verificationSchema),
    defaultValues: { vatNumber: defaultVatNumber },
  })

  const onSubmit = handleSubmit((values) => submitVerification.mutate(values))
  const busy = submitVerification.isPending

  return (
    <SectionCard title="Documents" description="Both documents are stored privately and only seen by the Belwork team.">
      <form onSubmit={onSubmit} noValidate className="space-y-5 rounded-xl bg-white p-5 dark:bg-slate-900">
        {submitVerification.isError && <Alert tone="danger">{getErrorMessage(submitVerification.error)}</Alert>}
        <Input
          label="VAT number"
          required
          placeholder="e.g. BE0123456789"
          hint="Your Belgian company number, as on your KBO/BCE registration."
          error={errors.vatNumber?.message}
          disabled={busy}
          containerClassName="max-w-md"
          {...register('vatNumber')}
        />
        <div className="grid gap-5 lg:grid-cols-2">
          <Controller
            control={control}
            name="registrationDocument"
            render={({ field, fieldState }) => (
              <DocumentUpload
                label="Company registration (KBO/BCE extract)"
                file={field.value ?? null}
                onChange={(file) => field.onChange(file ?? undefined)}
                error={fieldState.error?.message}
                disabled={busy}
              />
            )}
          />
          <Controller
            control={control}
            name="identityDocument"
            render={({ field, fieldState }) => (
              <DocumentUpload
                label="Identity document of the company manager"
                file={field.value ?? null}
                onChange={(file) => field.onChange(file ?? undefined)}
                error={fieldState.error?.message}
                disabled={busy}
              />
            )}
          />
        </div>
        <div className="flex justify-end">
          <Button type="submit" isLoading={busy}>
            Submit for review
          </Button>
        </div>
      </form>
    </SectionCard>
  )
}

function SubmittedDocuments({ verification }: { verification: CompanyVerification }) {
  const documents: Array<{ label: string; document: VerificationDocument | null }> = [
    { label: 'Company registration', document: verification.registrationDocument },
    { label: 'Identity document', document: verification.identityDocument },
  ]
  return (
    <SectionCard title="Submitted information">
      <div className="space-y-4 rounded-xl bg-white p-5 dark:bg-slate-900">
        <div>
          <p className="text-xs font-medium tracking-wide text-slate-500 uppercase">VAT number</p>
          <p className="mt-1 font-medium">{verification.vatNumber ?? '—'}</p>
        </div>
        <div className="grid gap-3 sm:grid-cols-2">
          {documents.map(({ label, document }) => (
            <div key={label} className="flex items-center gap-3 rounded-xl border border-slate-200 px-4 py-3 dark:border-slate-700">
              <FileText className="size-5 shrink-0 text-primary" aria-hidden />
              <div className="min-w-0 flex-1">
                <p className="text-xs text-slate-500">{label}</p>
                <p className="truncate text-sm font-medium">{document?.name || 'Missing'}</p>
              </div>
              {document?.url && (
                <a href={document.url} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 text-sm text-primary hover:underline">
                  Open <ExternalLink className="size-3.5" aria-hidden />
                </a>
              )}
            </div>
          ))}
        </div>
      </div>
    </SectionCard>
  )
}
