export type ContentType = 'privacy' | 'terms' | 'about'

/** GET/PUT /settings/content/:type */
export interface SiteContent {
  type: ContentType
  content: string
  updatedAt: string | null
}

/** GET /service-categories item (toPublicCategory). startingRate in euros. */
export interface ServiceCategory {
  id: string
  name: string
  icon?: string
  startingRate?: number
  sortOrder: number
  isActive: boolean
}

/** `labelKey` is a translation key, translated at render. */
export const CONTENT_TABS: Array<{ value: ContentType; labelKey: string }> = [
  { value: 'privacy', labelKey: 'settings:contentTabs.privacy' },
  { value: 'terms', labelKey: 'settings:contentTabs.terms' },
  { value: 'about', labelKey: 'settings:contentTabs.about' },
]
