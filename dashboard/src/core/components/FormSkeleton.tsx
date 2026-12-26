import { useTranslation } from 'react-i18next'

import { LoadingRegion, Skeleton } from './ui/Skeleton'

/** Field rows (+ an editor block) while a form loads its data. */
export default function FormSkeleton({ fields = 3, withEditor = false }: { fields?: number; withEditor?: boolean }) {
  const { t } = useTranslation()
  return (
    <LoadingRegion label={t('common:components.loading.form')} className="space-y-5">
      {Array.from({ length: fields }, (_, index) => (
        <div key={index} className="space-y-2">
          <Skeleton className="h-4 w-28" />
          <Skeleton className="h-10 w-full" />
        </div>
      ))}
      {withEditor && <Skeleton className="h-64 w-full" />}
    </LoadingRegion>
  )
}
