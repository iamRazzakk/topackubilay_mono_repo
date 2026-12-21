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

export const CONTENT_TABS: Array<{ value: ContentType; label: string }> = [
  { value: 'privacy', label: 'Privacy policy' },
  { value: 'terms', label: 'Terms & conditions' },
  { value: 'about', label: 'About us' },
]
