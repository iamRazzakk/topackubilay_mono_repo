import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import ToggleGroup from '@/core/components/ui/ToggleGroup'

import ContentEditor from '../components/ContentEditor'
import { CONTENT_TABS, type ContentType } from '../types'

function isContentType(value: string | null): value is ContentType {
  return CONTENT_TABS.some((tab) => tab.value === value)
}

export default function PoliciesPage() {
  const { t } = useTranslation('settings')
  const [searchParams, setSearchParams] = useSearchParams()
  const tabParam = searchParams.get('tab')
  const type: ContentType = isContentType(tabParam) ? tabParam : 'privacy'

  return (
    <div>
      <HeroBanner title={t('policies.title')} subtitle={t('policies.subtitle')} />
      <SectionCard>
        <ToggleGroup
          label={t('policies.pageLabel')}
          className="mb-4"
          value={type}
          options={CONTENT_TABS.map((tab) => ({ value: tab.value, label: t(tab.labelKey) }))}
          onChange={(value) => setSearchParams(value === 'privacy' ? {} : { tab: value }, { replace: true })}
        />
        <ContentEditor key={type} type={type} />
      </SectionCard>
    </div>
  )
}
