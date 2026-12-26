import { MessageSquare } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import type { PageMeta } from '@/core/api/types'
import EmptyState from '@/core/components/EmptyState'
import Pagination from '@/core/components/Pagination'
import Avatar from '@/core/components/ui/Avatar'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { cn } from '@/core/utils/cn'
import { formatDateNumeric, formatTime } from '@/core/utils/format'

import type { Conversation } from '../types'

export interface ConversationListProps {
  conversations: Conversation[] | undefined
  selectedId: string | null
  onSelect: (conversationId: string) => void
  isLoading?: boolean
  isFetching?: boolean
  meta?: PageMeta
  onPageChange?: (page: number) => void
  className?: string
}

function lastActivity(value: string) {
  const date = new Date(value)
  return date.toDateString() === new Date().toDateString() ? formatTime(value) : formatDateNumeric(value)
}

export default function ConversationList({
  conversations,
  selectedId,
  onSelect,
  isLoading,
  isFetching,
  meta,
  onPageChange,
  className,
}: ConversationListProps) {
  const { t } = useTranslation('conversations')
  if (isLoading && !conversations) {
    return (
      <LoadingRegion label={t('list.loading')} className={cn('space-y-1 p-2', className)}>
        {Array.from({ length: 6 }, (_, index) => (
          <div key={index} className="flex items-center gap-3 p-3">
            <Skeleton className="size-10 rounded-full" />
            <div className="flex-1 space-y-2">
              <Skeleton className="h-4 w-2/3" />
              <Skeleton className="h-3 w-full" />
            </div>
          </div>
        ))}
      </LoadingRegion>
    )
  }

  if (!conversations?.length) {
    return (
      <EmptyState
        className={className}
        icon={<MessageSquare className="size-5" aria-hidden />}
        title={t('list.emptyTitle')}
        description={t('list.emptyDescription')}
      />
    )
  }

  return (
    <div className={cn('flex flex-col', className)}>
      <ul className={cn('flex-1 space-y-1 overflow-y-auto p-2 transition-opacity', isFetching && 'opacity-70')}>
        {conversations.map((conversation) => {
          const isSelected = conversation.id === selectedId
          const hasUnread = conversation.unreadCount > 0
          return (
            <li key={conversation.id}>
              <button
                type="button"
                onClick={() => onSelect(conversation.id)}
                aria-current={isSelected ? 'true' : undefined}
                className={cn(
                  'flex w-full items-center gap-3 rounded-xl p-3 text-left transition',
                  isSelected ? 'bg-primary-soft dark:bg-primary/15' : 'hover:bg-slate-100 dark:hover:bg-slate-800/60',
                )}
              >
                <Avatar name={conversation.counterpart.name} src={conversation.counterpart.avatar} />
                <span className="min-w-0 flex-1">
                  <span className="flex items-baseline justify-between gap-2">
                    <span className={cn('truncate text-sm text-slate-900 dark:text-white', hasUnread ? 'font-semibold' : 'font-medium')}>
                      {conversation.counterpart.name}
                    </span>
                    <span className="shrink-0 text-[0.6875rem] text-slate-400">{lastActivity(conversation.lastMessage?.createdAt ?? conversation.updatedAt)}</span>
                  </span>
                  <span className="block truncate text-xs text-primary">{conversation.title}</span>
                  <span className="flex items-center justify-between gap-2">
                    <span className={cn('truncate text-xs', hasUnread ? 'text-slate-800 dark:text-slate-100' : 'text-slate-500 dark:text-slate-400')}>
                      {conversation.lastMessage?.text || t('list.noMessages')}
                    </span>
                    {hasUnread && (
                      <span className="grid h-5 min-w-5 shrink-0 place-items-center rounded-full bg-primary px-1.5 text-[0.6875rem] font-semibold text-white">
                        {conversation.unreadCount}
                        <span className="sr-only"> {t('list.unread')}</span>
                      </span>
                    )}
                  </span>
                </span>
              </button>
            </li>
          )
        })}
      </ul>
      {meta && onPageChange && meta.totalPages > 1 && (
        <Pagination className="border-t border-slate-200 p-3 dark:border-slate-800" page={meta.page} totalPages={meta.totalPages} onPageChange={onPageChange} />
      )}
    </div>
  )
}
