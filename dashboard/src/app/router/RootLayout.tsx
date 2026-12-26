import { useEffect } from 'react'
import { useTranslation } from 'react-i18next'
import { Outlet, ScrollRestoration, useMatches } from 'react-router'

import { env } from '@/core/config/env'

import type { RouteHandle } from './routeHandle'

/** Tab title from the deepest route's handle.title. */
export default function RootLayout() {
  const { t, i18n } = useTranslation()
  const matches = useMatches()
  const title = [...matches].reverse().find((match) => (match.handle as RouteHandle | undefined)?.title)?.handle as RouteHandle | undefined

  const translatedTitle = title?.title ? t(title.title) : ''
  useEffect(() => {
    document.title = translatedTitle ? `${translatedTitle} · ${env.appName}` : env.appName
  }, [translatedTitle, i18n.language])

  return (
    <>
      <Outlet />
      <ScrollRestoration />
    </>
  )
}
