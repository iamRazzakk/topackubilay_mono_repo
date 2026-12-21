import { useCallback } from 'react'
import { useSearchParams } from 'react-router'

/** page + search kept in the URL (?page=&search=) so a reload or a shared link keeps the view. */
export function usePagination(defaultLimit = 10) {
  const [searchParams, setSearchParams] = useSearchParams()
  const page = Math.max(1, Number(searchParams.get('page')) || 1)
  const search = searchParams.get('search') ?? ''

  const update = useCallback(
    (changes: Record<string, string | number | null>) => {
      setSearchParams(
        (current) => {
          const next = new URLSearchParams(current)
          for (const [key, value] of Object.entries(changes)) {
            if (value === null || value === '' || (key === 'page' && value === 1)) next.delete(key)
            else next.set(key, String(value))
          }
          return next
        },
        { replace: true },
      )
    },
    [setSearchParams],
  )

  const setPage = useCallback((nextPage: number) => update({ page: nextPage }), [update])
  const setSearch = useCallback((value: string) => update({ search: value, page: null }), [update])

  return { page, limit: defaultLimit, search, setPage, setSearch, params: { page, limit: defaultLimit, search: search || undefined } }
}
