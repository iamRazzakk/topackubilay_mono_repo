import { cn } from '@/core/utils/cn'

export interface ToggleOption<T extends string> {
  value: T
  label: string
}

export interface ToggleGroupProps<T extends string> {
  value: T
  options: ToggleOption<T>[]
  onChange: (value: T) => void
  label?: string
  className?: string
}

/** Filled (selected) / outlined button group: tabs, Weekly / Monthly. */
export default function ToggleGroup<T extends string>({ value, options, onChange, label, className }: ToggleGroupProps<T>) {
  return (
    <div role="tablist" aria-label={label} className={cn('inline-flex flex-wrap gap-2', className)}>
      {options.map((option) => {
        const selected = option.value === value
        return (
          <button
            key={option.value}
            type="button"
            role="tab"
            aria-selected={selected}
            onClick={() => onChange(option.value)}
            className={cn(
              'h-9 rounded-lg px-4 text-sm font-medium transition outline-none focus-visible:ring-2 focus-visible:ring-primary/40',
              selected
                ? 'bg-primary text-white'
                : 'border border-primary text-primary hover:bg-primary-soft dark:hover:bg-primary/15',
            )}
          >
            {option.label}
          </button>
        )
      })}
    </div>
  )
}
