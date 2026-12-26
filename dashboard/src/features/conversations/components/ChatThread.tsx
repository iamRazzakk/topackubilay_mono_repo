import { ArrowLeft, FileText, SendHorizontal } from 'lucide-react'
import { useEffect, useMemo, useRef, useState, type FormEvent, type KeyboardEvent } from 'react'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Avatar from '@/core/components/ui/Avatar'
import Button from '@/core/components/ui/Button'
import { fieldClass } from '@/core/components/ui/Input'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { useConversationRoom } from '@/core/realtime/useConversationRoom'
import { cn } from '@/core/utils/cn'
import { formatDate } from '@/core/utils/format'

import { MESSAGE_MAX_LENGTH } from '../constants'
import { useConversation } from '../hooks/useConversations'
import { useMarkConversationRead, useMessages, useSendMessage } from '../hooks/useMessages'
import type { ChatMessage, Conversation } from '../types'
import MessageBubble from './MessageBubble'
import QuotationFormModal from './QuotationFormModal'

export interface ChatThreadProps {
  conversationId: string
  /** From the list, shown while the detail loads. */
  conversation?: Conversation
  /** Shows a ← button (mobile list/thread switch). */
  onBack?: () => void
  className?: string
}

/** Header, messages (older ones on demand), composer and "Send quotation". Shared by MessagesPage and ChatModal. */
export default function ChatThread({ conversationId, conversation: listConversation, onBack, className }: ChatThreadProps) {
  const { t } = useTranslation('conversations')
  useConversationRoom(conversationId)
  const conversationQuery = useConversation(conversationId)
  const conversation = conversationQuery.data ?? listConversation
  const messagesQuery = useMessages(conversationId)
  const sendMessage = useSendMessage(conversationId)
  const markRead = useMarkConversationRead()
  const [text, setText] = useState('')
  const [isQuotationOpen, setQuotationOpen] = useState(false)
  const scrollRef = useRef<HTMLDivElement>(null)
  const lastReadMessageId = useRef<string | null>(null)

  const messages = useMemo<ChatMessage[]>(
    () => [...(messagesQuery.data?.pages ?? [])].reverse().flatMap((page) => page.items),
    [messagesQuery.data],
  )
  const newestMessage = messages.at(-1)

  useEffect(() => {
    setText('')
    lastReadMessageId.current = null
  }, [conversationId])

  // Mark read when the thread opens and whenever a new customer message arrives while it is open.
  useEffect(() => {
    if (!messagesQuery.isSuccess) return
    const key = newestMessage?.id ?? 'empty'
    if (lastReadMessageId.current === key) return
    const hasUnread = (conversation?.unreadCount ?? 0) > 0 || (newestMessage?.sender === 'customer' && !newestMessage.isRead)
    lastReadMessageId.current = key
    if (hasUnread) markRead.mutate(conversationId)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [conversationId, messagesQuery.isSuccess, newestMessage?.id])

  // Keep the newest message in view.
  useEffect(() => {
    const element = scrollRef.current
    if (element) element.scrollTop = element.scrollHeight
  }, [newestMessage?.id, conversationId])

  const submit = (event?: FormEvent) => {
    event?.preventDefault()
    const trimmed = text.trim()
    if (!trimmed || sendMessage.isPending) return
    sendMessage.mutate(trimmed, { onSuccess: () => setText('') })
  }

  const onKeyDown = (event: KeyboardEvent<HTMLTextAreaElement>) => {
    if (event.key === 'Enter' && !event.shiftKey) {
      event.preventDefault()
      submit()
    }
  }

  const loadOlder = () => {
    const element = scrollRef.current
    const previousHeight = element?.scrollHeight ?? 0
    void messagesQuery.fetchNextPage().then(() => {
      // Keep the reading position when older messages are prepended.
      requestAnimationFrame(() => {
        if (element) element.scrollTop = element.scrollHeight - previousHeight
      })
    })
  }

  return (
    <div className={cn('flex min-h-0 flex-col', className)}>
      <header className="flex items-center gap-3 border-b border-slate-200 px-4 py-3 dark:border-slate-800">
        {onBack && (
          <button
            type="button"
            aria-label={t('thread.back')}
            onClick={onBack}
            className="grid size-8 place-items-center rounded-lg text-slate-600 hover:bg-slate-100 lg:hidden dark:text-slate-300 dark:hover:bg-slate-800"
          >
            <ArrowLeft className="size-4.5" aria-hidden />
          </button>
        )}
        {conversation ? (
          <>
            <Avatar name={conversation.counterpart.name} src={conversation.counterpart.avatar} />
            <div className="min-w-0 flex-1">
              <p className="truncate font-semibold text-slate-900 dark:text-white">{conversation.counterpart.name}</p>
              <p className="truncate text-xs text-slate-500 dark:text-slate-400">
                {conversation.title}
                {conversation.category && ` · ${conversation.category}`}
              </p>
            </div>
          </>
        ) : (
          <div className="flex flex-1 items-center gap-3">
            <Skeleton className="size-10 rounded-full" />
            <div className="space-y-2">
              <Skeleton className="h-4 w-36" />
              <Skeleton className="h-3 w-24" />
            </div>
          </div>
        )}
        <Button variant="outline-primary" size="sm" onClick={() => setQuotationOpen(true)}>
          <FileText className="size-3.5" aria-hidden />
          <span className="hidden sm:inline">{t('thread.sendQuotation')}</span>
        </Button>
      </header>

      <div ref={scrollRef} className="min-h-0 flex-1 space-y-4 overflow-y-auto bg-slate-50 px-4 py-4 dark:bg-slate-950/40">
        {messagesQuery.isError && <Alert tone="danger">{getErrorMessage(messagesQuery.error)}</Alert>}
        {messagesQuery.isPending && !messagesQuery.isError ? (
          <LoadingRegion label={t('thread.loadingMessages')} className="space-y-4">
            {Array.from({ length: 5 }, (_, index) => (
              <div key={index} className={cn('flex', index % 2 ? 'justify-end' : 'justify-start')}>
                <Skeleton className={cn('h-12 rounded-2xl', index % 2 ? 'w-1/2' : 'w-2/5')} />
              </div>
            ))}
          </LoadingRegion>
        ) : (
          <>
            {messagesQuery.hasNextPage && (
              <div className="flex justify-center">
                <Button variant="ghost" size="sm" onClick={loadOlder} isLoading={messagesQuery.isFetchingNextPage}>
                  {t('thread.loadOlder')}
                </Button>
              </div>
            )}
            {messages.length === 0 && !messagesQuery.isError && (
              <p className="py-10 text-center text-sm text-slate-500 dark:text-slate-400">
                {t('thread.empty')}
              </p>
            )}
            {messages.map((message, index) => {
              const previous = messages[index - 1]
              const showDay = !previous || new Date(previous.createdAt).toDateString() !== new Date(message.createdAt).toDateString()
              return (
                <div key={message.id} className="space-y-4">
                  {showDay && (
                    <p className="text-center text-[0.6875rem] font-medium tracking-wide text-slate-400 uppercase">{formatDate(message.createdAt)}</p>
                  )}
                  <MessageBubble message={message} />
                </div>
              )
            })}
          </>
        )}
      </div>

      <form onSubmit={submit} className="border-t border-slate-200 p-3 dark:border-slate-800">
        {sendMessage.isError && (
          <Alert tone="danger" className="mb-2">
            {getErrorMessage(sendMessage.error)}
          </Alert>
        )}
        <div className="flex items-end gap-2">
          <label className="sr-only" htmlFor={`message-${conversationId}`}>
            {t('thread.messageLabel')}
          </label>
          <textarea
            id={`message-${conversationId}`}
            rows={1}
            value={text}
            maxLength={MESSAGE_MAX_LENGTH}
            onChange={(event) => setText(event.target.value)}
            onKeyDown={onKeyDown}
            placeholder={t('thread.messagePlaceholder')}
            className={cn(fieldClass, 'max-h-40 min-h-10 resize-none')}
          />
          <Button type="submit" size="icon" className="size-10" aria-label={t('thread.sendMessage')} disabled={!text.trim()} isLoading={sendMessage.isPending}>
            {!sendMessage.isPending && <SendHorizontal className="size-4" aria-hidden />}
          </Button>
        </div>
      </form>

      <QuotationFormModal
        open={isQuotationOpen}
        onClose={() => setQuotationOpen(false)}
        conversationId={conversationId}
        defaultTitle={conversation?.title}
      />
    </div>
  )
}
