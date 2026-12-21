import { useEffect } from 'react'
import { Outlet, ScrollRestoration, useMatches } from 'react-router'

import { env } from '@/core/config/env'

import type { RouteHandle } from './routeHandle'

/** Tab title from the deepest route's handle.title. */
export default function RootLayout() {
  const matches = useMatches()
  const title = [...matches].reverse().find((match) => (match.handle as RouteHandle | undefined)?.title)?.handle as RouteHandle | undefined

  useEffect(() => {
    document.title = title?.title ? `${title.title} · ${env.appName}` : env.appName
  }, [title?.title])

  return (
    <>
      <Outlet />
      <ScrollRestoration />
    </>
  )
}
