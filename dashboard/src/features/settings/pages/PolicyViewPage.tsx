import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import EmptyState from '@/core/components/EmptyState'
import FormSkeleton from '@/core/components/FormSkeleton'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { formatDate } from '@/core/utils/format'
import { sanitizeHtml } from '@/core/utils/sanitizeHtml'

import { useContent } from '../hooks/useContent'
import { CONTENT_TABS, type ContentType } from '../types'

function isContentType(value: string | null): value is ContentType {
  return CONTENT_TABS.some((tab) => tab.value === value)
}

/** Read-only policies for company admins. */
export default function PolicyViewPage() {
  const { t } = useTranslation('settings')
  const [searchParams, setSearchParams] = useSearchParams()
  const tabParam = searchParams.get('tab')
  const type: ContentType = isContentType(tabParam) ? tabParam : 'privacy'
  const { data, isLoading, error } = useContent(type)

  return (
    <div>
      <HeroBanner title={t('policyView.title')} subtitle={t('policyView.subtitle')} />
      <SectionCard>
        <ToggleGroup
          label={t('policies.pageLabel')}
          className="mb-4"
          value={type}
          options={CONTENT_TABS.map((tab) => ({ value: tab.value, label: t(tab.labelKey) }))}
          onChange={(value) => setSearchParams(value === 'privacy' ? {} : { tab: value }, { replace: true })}
        />
        <article className="rounded-xl bg-white p-6 dark:bg-slate-900">
          {isLoading ? (
            <FormSkeleton fields={0} withEditor />
          ) : error ? (
            <Alert tone="danger">{getErrorMessage(error)}</Alert>
          ) : !data?.content ? (
            <EmptyState title={t('policyView.emptyTitle')} description={t('policyView.emptyDescription')} />
          ) : (
            <>
              {data.updatedAt && <p className="mb-4 text-xs text-slate-500 dark:text-slate-400">{t('policyView.lastUpdated', { date: formatDate(data.updatedAt) })}</p>}
              <div
                className="max-w-3xl text-sm leading-relaxed text-slate-700 dark:text-slate-200 [&_a]:text-primary [&_a]:underline [&_h2]:mt-6 [&_h2]:mb-2 [&_h2]:text-lg [&_h2]:font-semibold [&_h2]:text-slate-900 dark:[&_h2]:text-white [&_ol]:list-decimal [&_ol]:pl-6 [&_p]:my-2 [&_ul]:list-disc [&_ul]:pl-6"
                dangerouslySetInnerHTML={{ __html: sanitizeHtml(data.content) }}
              />
            </>
          )}
        </article>
      </SectionCard>
    </div>
  )
}
