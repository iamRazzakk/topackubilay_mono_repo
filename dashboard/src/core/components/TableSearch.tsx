import { Search } from 'lucide-react'
import { useEffect, useState } from 'react'
import { useTranslation } from 'react-i18next'

import { useDebounce } from '@/core/hooks/useDebounce'
import { cn } from '@/core/utils/cn'

import { fieldClass } from './ui/Input'

export interface TableSearchProps {
  value: string
  onChange: (value: string) => void
  placeholder?: string
  className?: string
}

/** Debounced (300 ms) search box, bound to usePagination's search. */
export default function TableSearch({ value, onChange, placeholder: placeholderProp, className }: TableSearchProps) {
  const { t } = useTranslation()
  const placeholder = placeholderProp ?? t('common:actions.search')
  const [text, setText] = useState(value)
  const debounced = useDebounce(text, 300)

  useEffect(() => {
    if (debounced !== value) onChange(debounced)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [debounced])

  useEffect(() => {
    setText(value)
  }, [value])

  return (
    <label className={cn('relative block w-full sm:w-72', className)}>
      <span className="sr-only">{placeholder}</span>
      <Search className="pointer-events-none absolute top-1/2 left-3 size-4 -translate-y-1/2 text-slate-400" aria-hidden />
      <input
        type="search"
        value={text}
        onChange={(event) => setText(event.target.value)}
        placeholder={placeholder}
        className={cn(fieldClass, 'pl-9')}
      />
    </label>
  )
}
