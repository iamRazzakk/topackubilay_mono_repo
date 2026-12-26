import { Check, CheckCheck, Paperclip } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'
import { formatTime } from '@/core/utils/format'

import type { ChatMessage } from '../types'
import QuotationCard from './QuotationCard'

export interface MessageBubbleProps {
  message: ChatMessage
}

const isImage = (contentType?: string) => Boolean(contentType?.startsWith('image/'))

/** Company side (provider) on the right, customer on the left. */
export default function MessageBubble({ message }: MessageBubbleProps) {
  const { t } = useTranslation('conversations')
  const isOwn = message.sender === 'provider'
  const ReadIcon = message.isRead ? CheckCheck : Check

  return (
    <div className={cn('flex flex-col gap-1', isOwn ? 'items-end' : 'items-start')}>
      {message.quotation ? (
        <QuotationCard quotation={message.quotation} isOwn={isOwn} />
      ) : (
        (message.text || message.attachments.length > 0) && (
          <div
            className={cn(
              'max-w-[80%] rounded-2xl px-4 py-2.5 text-sm break-words whitespace-pre-line',
              isOwn
                ? 'rounded-br-md bg-primary text-white'
                : 'rounded-bl-md bg-white text-slate-800 shadow-xs dark:bg-slate-800 dark:text-slate-100',
            )}
          >
            {message.text}
            {message.attachments.length > 0 && (
              <ul className={cn('space-y-2', message.text && 'mt-2')}>
                {message.attachments.map((attachment) => (
                  <li key={attachment.key}>
                    {isImage(attachment.contentType) ? (
                      <a href={attachment.url} target="_blank" rel="noreferrer">
                        <img src={attachment.url} alt={attachment.name ?? t('message.attachment')} className="max-h-48 rounded-lg object-cover" />
                      </a>
                    ) : (
                      <a href={attachment.url} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1.5 underline">
                        <Paperclip className="size-3.5" aria-hidden />
                        {attachment.name ?? t('message.attachment')}
                      </a>
                    )}
                  </li>
                ))}
              </ul>
            )}
          </div>
        )
      )}
      <span className="flex items-center gap-1 px-1 text-[0.6875rem] text-slate-400">
        {message.senderName && <span>{message.senderName} ·</span>}
        <time dateTime={message.createdAt}>{formatTime(message.createdAt)}</time>
        {isOwn && <ReadIcon className={cn('size-3.5', message.isRead && 'text-primary')} aria-label={message.isRead ? t('message.read') : t('message.sent')} />}
      </span>
    </div>
  )
}
