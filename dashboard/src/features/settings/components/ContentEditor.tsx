import { useEffect, useState } from 'react'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import FormSkeleton from '@/core/components/FormSkeleton'
import RichTextEditor from '@/core/components/RichTextEditor'
import Button from '@/core/components/ui/Button'
import { formatDateTime } from '@/core/utils/format'

import { useContent, useSaveContent } from '../hooks/useContent'
import { CONTENT_TABS, type ContentType } from '../types'

/** Loads one content page into the editor and saves it. */
export default function ContentEditor({ type }: { type: ContentType }) {
  const { data, isLoading, error } = useContent(type)
  const saveContent = useSaveContent(type)
  const [draft, setDraft] = useState('')
  const label = CONTENT_TABS.find((tab) => tab.value === type)?.label ?? 'Content'

  useEffect(() => {
    if (data) setDraft(data.content)
  }, [data])

  if (isLoading) return <FormSkeleton fields={0} withEditor />
  if (error) return <Alert tone="danger">{getErrorMessage(error)}</Alert>

  const isDirty = draft !== (data?.content ?? '')

  return (
    <div className="space-y-4">
      {saveContent.isError && <Alert tone="danger">{getErrorMessage(saveContent.error)}</Alert>}
      <RichTextEditor value={draft} onChange={setDraft} label={label} placeholder={`Write the ${label.toLowerCase()} here…`} />
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="text-xs text-slate-500 dark:text-slate-400">
          {data?.updatedAt ? `Last saved ${formatDateTime(data.updatedAt)}` : 'Not published yet'}
        </p>
        <div className="flex gap-2">
          <Button variant="outline" disabled={!isDirty || saveContent.isPending} onClick={() => setDraft(data?.content ?? '')}>
            Discard changes
          </Button>
          <Button isLoading={saveContent.isPending} disabled={!isDirty} onClick={() => saveContent.mutate(draft)}>
            Save
          </Button>
        </div>
      </div>
    </div>
  )
}
