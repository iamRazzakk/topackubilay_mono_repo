import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import TableSearch from '@/core/components/TableSearch'
import { usePagination } from '@/core/hooks/usePagination'
import { cn } from '@/core/utils/cn'

import ChatThread from '../components/ChatThread'
import ConversationList from '../components/ConversationList'
import { CONVERSATIONS_PAGE_SIZE } from '../constants'
import { useConversations } from '../hooks/useConversations'

const CONVERSATION_PARAM = 'conversation'

export default function MessagesPage() {
  const { t } = useTranslation('conversations')
  const [searchParams, setSearchParams] = useSearchParams()
  const { search, setSearch, setPage, params } = usePagination(CONVERSATIONS_PAGE_SIZE)
  const conversationsQuery = useConversations(params)
  const selectedId = searchParams.get(CONVERSATION_PARAM)
  const selectedConversation = conversationsQuery.data?.items.find((conversation) => conversation.id === selectedId)

  const selectConversation = (conversationId: string | null) =>
    setSearchParams(
      (current) => {
        const next = new URLSearchParams(current)
        if (conversationId) next.set(CONVERSATION_PARAM, conversationId)
        else next.delete(CONVERSATION_PARAM)
        return next
      },
      { replace: !conversationId },
    )

  return (
    <>
      <HeroBanner title={t('page.title')} subtitle={t('page.subtitle')} />

      {conversationsQuery.isError && (
        <Alert tone="danger" className="mb-4">
          {getErrorMessage(conversationsQuery.error)}
        </Alert>
      )}

      <div className="grid h-[calc(100dvh-16rem)] min-h-[32rem] gap-4 lg:grid-cols-[22rem_minmax(0,1fr)]">
        <section
          aria-label={t('page.listLabel')}
          className={cn(
            'flex min-h-0 flex-col overflow-hidden rounded-2xl border border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900',
            selectedId && 'hidden lg:flex',
          )}
        >
          <div className="border-b border-slate-200 p-3 dark:border-slate-800">
            <TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} className="sm:w-full" />
          </div>
          <ConversationList
            className="min-h-0 flex-1"
            conversations={conversationsQuery.data?.items}
            selectedId={selectedId}
            onSelect={selectConversation}
            isLoading={conversationsQuery.isPending}
            isFetching={conversationsQuery.isPlaceholderData}
            meta={conversationsQuery.data?.meta}
            onPageChange={setPage}
          />
        </section>

        <section
          aria-label={t('page.threadLabel')}
          className={cn(
            'min-h-0 overflow-hidden rounded-2xl border border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900',
            !selectedId && 'hidden lg:block',
          )}
        >
          {selectedId ? (
            <ChatThread
              key={selectedId}
              className="h-full"
              conversationId={selectedId}
              conversation={selectedConversation}
              onBack={() => selectConversation(null)}
            />
          ) : (
            <EmptyState className="h-full" title={t('page.selectTitle')} description={t('page.selectDescription')} />
          )}
        </section>
      </div>
    </>
  )
}
