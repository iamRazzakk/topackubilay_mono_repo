import { useTranslation } from 'react-i18next'
import { isRouteErrorResponse, useRouteError } from 'react-router'

/** errorElement: a render crash, or a stale lazy chunk after a new deploy. */
export default function RouteErrorPage() {
  const { t } = useTranslation('errors')
  const error = useRouteError()
  const isStaleChunk =
    error instanceof Error && /dynamically imported module|Importing a module script failed|Failed to fetch/i.test(error.message)
  const message = isRouteErrorResponse(error)
    ? `${error.status} ${error.statusText}`
    : isStaleChunk
      ? t('route.updateMessage')
      : t('route.errorMessage')

  return (
    <main className="grid min-h-screen place-items-center px-6 text-center">
      <div className="max-w-md">
        <h1 className="text-2xl font-semibold">{isStaleChunk ? t('route.updateTitle') : t('route.errorTitle')}</h1>
        <p className="mt-2 text-slate-500 dark:text-slate-400">{message}</p>
        {error instanceof Error && !isStaleChunk && (
          <details className="mt-4 text-left text-xs text-slate-500">
            <summary className="cursor-pointer text-center">{t('route.technicalDetails')}</summary>
            <pre className="mt-2 overflow-x-auto rounded-lg bg-slate-100 p-3 whitespace-pre-wrap dark:bg-slate-900">{error.message}</pre>
          </details>
        )}
        <div className="mt-6 flex justify-center gap-3">
          <button
            type="button"
            onClick={() => window.location.reload()}
            className="inline-flex h-10 items-center rounded-lg bg-primary px-4 text-sm font-medium text-white hover:bg-primary-hover"
          >
            {t('route.reload')}
          </button>
          <a href="/" className="inline-flex h-10 items-center rounded-lg border border-slate-300 px-4 text-sm font-medium dark:border-slate-700">
            {t('route.goHome')}
          </a>
        </div>
      </div>
    </main>
  )
}
