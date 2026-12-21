import { forwardRef, useId, type ReactNode, type TextareaHTMLAttributes } from 'react'

import { cn } from '@/core/utils/cn'

import Field from './Field'
import { describedBy } from './fieldIds'
import { fieldClass } from './Input'

export interface TextareaProps extends TextareaHTMLAttributes<HTMLTextAreaElement> {
  label?: ReactNode
  hint?: ReactNode
  error?: string
  optional?: boolean
  containerClassName?: string
}

const Textarea = forwardRef<HTMLTextAreaElement, TextareaProps>(function Textarea(
  { label, hint, error, optional, required, containerClassName, className, id, rows = 4, ...props },
  ref,
) {
  const generatedId = useId()
  const textareaId = id ?? generatedId
  return (
    <Field id={textareaId} label={label} hint={hint} error={error} required={required} optional={optional} className={containerClassName}>
      <textarea
        ref={ref}
        id={textareaId}
        rows={rows}
        required={required}
        aria-invalid={error ? true : undefined}
        aria-describedby={describedBy(textareaId, Boolean(hint), Boolean(error))}
        className={cn(fieldClass, 'resize-y', error && 'border-danger focus:border-danger focus:ring-danger/20', className)}
        {...props}
      />
    </Field>
  )
})

export default Textarea
