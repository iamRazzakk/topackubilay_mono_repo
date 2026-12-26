// Merges lib/l10n/parts/<part>/app_<language>.arb into lib/l10n/app_<language>.arb.
//
//   node tool/l10n/merge_arb.mjs          merge + check
//   node tool/l10n/merge_arb.mjs --check  check only (no write)
//
// Each feature owns one part folder, so features never edit the same file. English is the
// template: every key (and its "@key" metadata) is defined in the part's app_en.arb; the other
// languages give the same keys with the same {placeholders}. Duplicate keys across parts fail.
import { readFileSync, readdirSync, writeFileSync, existsSync, statSync } from 'node:fs'
import { join, dirname } from 'node:path'
import { fileURLToPath } from 'node:url'

export const LANGUAGES = ['en', 'fr', 'nl', 'de', 'pl', 'uk', 'bg', 'ar', 'tr', 'ro', 'es', 'it', 'pt']

const root = join(dirname(fileURLToPath(import.meta.url)), '..', '..')
const l10nDir = join(root, 'lib', 'l10n')
const partsDir = join(l10nDir, 'parts')
const checkOnly = process.argv.includes('--check')

const parts = readdirSync(partsDir).filter((name) => statSync(join(partsDir, name)).isDirectory()).sort()
const problems = []
const placeholders = (text) =>
  [...String(text).matchAll(/\{(\w+)[},]/g)].map((match) => match[1]).filter((name, index, all) => all.indexOf(name) === index).sort().join(',')

const merged = Object.fromEntries(LANGUAGES.map((language) => [language, { '@@locale': language }]))
const owner = {}

for (const part of parts) {
  const read = (language) => {
    const file = join(partsDir, part, `app_${language}.arb`)
    if (!existsSync(file)) {
      problems.push(`${part}: missing app_${language}.arb`)
      return null
    }
    try {
      return JSON.parse(readFileSync(file, 'utf8'))
    } catch (error) {
      problems.push(`${part}: invalid JSON in app_${language}.arb (${error.message})`)
      return null
    }
  }
  const english = read('en')
  if (!english) continue
  const keys = Object.keys(english).filter((key) => !key.startsWith('@'))
  for (const key of keys) {
    if (owner[key]) problems.push(`duplicate key "${key}" in parts ${owner[key]} and ${part}`)
    owner[key] = part
    merged.en[key] = english[key]
    if (english[`@${key}`]) merged.en[`@${key}`] = english[`@${key}`]
  }
  for (const language of LANGUAGES.slice(1)) {
    const other = read(language)
    if (!other) continue
    for (const key of keys) {
      const text = other[key]
      if (typeof text !== 'string' || !text.trim()) {
        problems.push(`${part}: ${language} missing "${key}"`)
        continue
      }
      if (placeholders(text) !== placeholders(english[key])) problems.push(`${part}: ${language} "${key}" placeholders differ`)
      merged[language][key] = text
    }
    for (const key of Object.keys(other)) {
      if (!key.startsWith('@') && !(key in english)) problems.push(`${part}: ${language} has extra "${key}"`)
    }
  }
}

if (!checkOnly) {
  for (const language of LANGUAGES) {
    writeFileSync(join(l10nDir, `app_${language}.arb`), `${JSON.stringify(merged[language], null, 2)}\n`)
  }
}

const count = Object.keys(owner).length
if (problems.length) {
  console.log(problems.map((problem) => `✗ ${problem}`).join('\n'))
  console.log(`${problems.length} problem(s); ${count} keys in ${parts.length} parts`)
  process.exit(1)
}
console.log(`OK: ${count} keys in ${parts.length} parts × ${LANGUAGES.length} languages${checkOnly ? '' : ' (merged)'}`)
