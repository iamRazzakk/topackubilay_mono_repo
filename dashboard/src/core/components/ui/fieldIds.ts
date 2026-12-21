/** ids that link a field to its hint / error via aria-describedby. */
export function fieldIds(id: string) {
  return { hintId: `${id}-hint`, errorId: `${id}-error` }
}

export function describedBy(id: string, hasHint: boolean, hasError: boolean): string | undefined {
  const { hintId, errorId } = fieldIds(id)
  const ids = [hasHint && hintId, hasError && errorId].filter(Boolean)
  return ids.length ? ids.join(' ') : undefined
}
