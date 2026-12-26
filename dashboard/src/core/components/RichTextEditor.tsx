import { Bold, Heading2, Italic, Link2, List, ListOrdered, Redo2, Underline, Undo2 } from 'lucide-react'
import { useEffect, useRef, type ReactNode } from 'react'
import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'
import { sanitizeHtml } from '@/core/utils/sanitizeHtml'

export interface RichTextEditorProps {
  value: string
  onChange: (html: string) => void
  placeholder?: string
  label?: string
  className?: string
}

interface ToolbarAction {
  label: string
  icon: ReactNode
  run: () => void
}

/** contentEditable HTML editor with a small toolbar (no extra dependency). */
export default function RichTextEditor({ value, onChange, placeholder, label, className }: RichTextEditorProps) {
  const { t } = useTranslation()
  const editorRef = useRef<HTMLDivElement>(null)
  const lastHtml = useRef('')

  // Load outside changes (initial data, reset) without moving the caret while typing.
  useEffect(() => {
    const editor = editorRef.current
    if (!editor || value === lastHtml.current) return
    const clean = sanitizeHtml(value)
    editor.innerHTML = clean
    lastHtml.current = clean
  }, [value])

  const emit = () => {
    const html = editorRef.current?.innerHTML ?? ''
    lastHtml.current = html
    onChange(html === '<br>' ? '' : html)
  }

  const exec = (command: string, argument?: string) => {
    editorRef.current?.focus()
    document.execCommand(command, false, argument)
    emit()
  }

  const actions: ToolbarAction[] = [
    { label: t('common:components.richText.heading'), icon: <Heading2 className="size-4" />, run: () => exec('formatBlock', 'h2') },
    { label: t('common:components.richText.bold'), icon: <Bold className="size-4" />, run: () => exec('bold') },
    { label: t('common:components.richText.italic'), icon: <Italic className="size-4" />, run: () => exec('italic') },
    { label: t('common:components.richText.underline'), icon: <Underline className="size-4" />, run: () => exec('underline') },
    { label: t('common:components.richText.bulletedList'), icon: <List className="size-4" />, run: () => exec('insertUnorderedList') },
    { label: t('common:components.richText.numberedList'), icon: <ListOrdered className="size-4" />, run: () => exec('insertOrderedList') },
    {
      label: t('common:components.richText.link'),
      icon: <Link2 className="size-4" />,
      run: () => {
        const url = window.prompt(t('common:components.richText.linkPrompt'))
        if (url && /^https?:\/\//i.test(url)) exec('createLink', url)
      },
    },
    { label: t('common:components.richText.undo'), icon: <Undo2 className="size-4" />, run: () => exec('undo') },
    { label: t('common:components.richText.redo'), icon: <Redo2 className="size-4" />, run: () => exec('redo') },
  ]

  return (
    <div className={cn('overflow-hidden rounded-xl border border-slate-300 bg-white dark:border-slate-700 dark:bg-slate-900', className)}>
      <div role="toolbar" aria-label={t('common:components.richText.toolbar')} className="flex flex-wrap gap-1 border-b border-slate-200 bg-slate-50 p-1.5 dark:border-slate-800 dark:bg-slate-900">
        {actions.map((action) => (
          <button
            key={action.label}
            type="button"
            title={action.label}
            aria-label={action.label}
            onMouseDown={(event) => event.preventDefault()}
            onClick={action.run}
            className="grid size-8 place-items-center rounded-md text-slate-600 hover:bg-slate-200 hover:text-slate-900 dark:text-slate-300 dark:hover:bg-slate-800 dark:hover:text-white"
          >
            {action.icon}
          </button>
        ))}
      </div>
      <div
        ref={editorRef}
        role="textbox"
        aria-multiline="true"
        aria-label={label ?? t('common:components.richText.label')}
        contentEditable
        suppressContentEditableWarning
        data-placeholder={placeholder ?? t('common:components.richText.placeholder')}
        onInput={emit}
        onBlur={emit}
        className="prose-editor min-h-72 px-4 py-3 text-sm leading-relaxed text-slate-800 outline-none empty:before:text-slate-400 empty:before:content-[attr(data-placeholder)] dark:text-slate-100 [&_a]:text-primary [&_a]:underline [&_h2]:mt-4 [&_h2]:mb-2 [&_h2]:text-lg [&_h2]:font-semibold [&_ol]:list-decimal [&_ol]:pl-6 [&_p]:my-2 [&_ul]:list-disc [&_ul]:pl-6"
      />
    </div>
  )
}
