import { useState } from 'react'

import { cn } from '@/core/utils/cn'

export interface AvatarProps {
  name?: string | null
  src?: string | null
  size?: 'sm' | 'md' | 'lg'
  className?: string
}

const SIZES = { sm: 'size-8 text-xs', md: 'size-10 text-sm', lg: 'size-16 text-lg' }

function initials(name?: string | null): string {
  if (!name) return '?'
  const parts = name.trim().split(/\s+/)
  return ((parts[0]?.[0] ?? '') + (parts.length > 1 ? (parts.at(-1)?.[0] ?? '') : '')).toUpperCase() || '?'
}

export default function Avatar({ name, src, size = 'md', className }: AvatarProps) {
  const [failed, setFailed] = useState(false)
  const showImage = src && !failed
  return (
    <span
      className={cn(
        'inline-grid shrink-0 place-items-center overflow-hidden rounded-full bg-primary-soft font-semibold text-primary dark:bg-primary/20',
        SIZES[size],
        className,
      )}
    >
      {showImage ? (
        <img src={src} alt={name ?? ''} className="size-full object-cover" onError={() => setFailed(true)} />
      ) : (
        <span aria-hidden={Boolean(name)}>{initials(name)}</span>
      )}
    </span>
  )
}
