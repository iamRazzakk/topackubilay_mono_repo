import { useTranslation } from 'react-i18next'

/** Spinner for app boot (HydrateFallback) only. Pages use skeletons. */
export default function Loader() {
  const { t } = useTranslation()
  return (
    <div role="status" aria-label={t('common:components.loading.label')} className="grid min-h-screen place-items-center">
      <span aria-hidden className="size-8 animate-spin rounded-full border-3 border-primary border-r-transparent" />
    </div>
  )
}
