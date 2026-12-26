import i18n from 'i18next'
import { initReactI18next } from 'react-i18next'

import { STORAGE_KEYS } from '@/core/constants/storageKeys'

/**
 * Dashboard translations: English, French, Dutch.
 *
 * Every `locales/<language>/<namespace>.json` file is picked up automatically:
 * one namespace per feature (`companies`, `payouts`, ...) plus `common` (shared
 * words, statuses, validation) and `nav` (sidebar + tab titles).
 *
 * In components: `const { t } = useTranslation('companies')` → `t('title')`,
 * shared words with `t('common:actions.save')`. Outside React (hooks' toasts,
 * Zod messages resolved by Field): `i18n.t('companies:toast.deleted')`.
 */
export const LANGUAGES = [
  { code: 'en', label: 'English', short: 'EN', locale: 'en-GB' },
  { code: 'fr', label: 'Français', short: 'FR', locale: 'fr-BE' },
  { code: 'nl', label: 'Nederlands', short: 'NL', locale: 'nl-BE' },
] as const

export type LanguageCode = (typeof LANGUAGES)[number]['code']

export const DEFAULT_LANGUAGE: LanguageCode = 'en'

const isLanguage = (value: unknown): value is LanguageCode => LANGUAGES.some((language) => language.code === value)

/** Saved choice (ui store) → browser language (fr / nl) → English. */
function initialLanguage(): LanguageCode {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEYS.ui) ?? 'null')?.state?.language
    if (isLanguage(saved)) return saved
  } catch {
    // Ignore a broken saved value.
  }
  const browser = (navigator.language ?? '').slice(0, 2).toLowerCase()
  return isLanguage(browser) ? browser : DEFAULT_LANGUAGE
}

type Resources = Record<string, Record<string, Record<string, unknown>>>

const files = import.meta.glob<{ default: Record<string, unknown> }>('./locales/*/*.json', { eager: true })

const resources: Resources = {}
for (const [path, module] of Object.entries(files)) {
  const match = /\.\/locales\/([^/]+)\/([^/]+)\.json$/.exec(path)
  if (!match) continue
  const [, language, namespace] = match
  resources[language] ??= {}
  resources[language][namespace] = module.default
}

export function localeOf(language: string = i18n.language): string {
  return LANGUAGES.find((entry) => entry.code === language)?.locale ?? 'en-GB'
}

void i18n.use(initReactI18next).init({
  resources,
  lng: initialLanguage(),
  fallbackLng: DEFAULT_LANGUAGE,
  supportedLngs: LANGUAGES.map((language) => language.code),
  defaultNS: 'common',
  ns: Object.keys(resources[DEFAULT_LANGUAGE] ?? { common: {} }),
  interpolation: { escapeValue: false }, // React escapes
  returnNull: false,
})

const syncDocumentLanguage = (language: string) => {
  document.documentElement.lang = language
}
syncDocumentLanguage(i18n.language)
i18n.on('languageChanged', syncDocumentLanguage)

/**
 * Translates a message that may be a translation key (`common:validation.required`)
 * or plain text (a server error): unknown keys come back unchanged.
 */
export function translateMessage(message: string | undefined): string | undefined {
  if (!message) return message
  if (!/^[a-z][\w-]*:[\w.-]+$/i.test(message)) return message
  return i18n.t(message, { defaultValue: message })
}

export default i18n
