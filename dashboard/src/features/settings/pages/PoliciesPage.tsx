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
  const [searchParams, setSearchParams] = useSearchParams()
  const tabParam = searchParams.get('tab')
  const type: ContentType = isContentType(tabParam) ? tabParam : 'privacy'

  return (
    <div>
      <HeroBanner title="Privacy & policies" subtitle="The legal pages shown in the Belwork app and to company admins." />
      <SectionCard>
        <ToggleGroup
          label="Page"
          className="mb-4"
          value={type}
          options={CONTENT_TABS}
          onChange={(value) => setSearchParams(value === 'privacy' ? {} : { tab: value }, { replace: true })}
        />
        <ContentEditor key={type} type={type} />
      </SectionCard>
    </div>
  )
}
