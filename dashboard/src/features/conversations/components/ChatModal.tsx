import { useTranslation } from 'react-i18next'

import Modal from '@/core/components/ui/Modal'

import type { Conversation } from '../types'
import ChatThread from './ChatThread'

export interface ChatModalProps {
  open: boolean
  onClose: () => void
  conversationId: string | null
  conversation?: Conversation
  title?: string
}

/** ChatThread in a dialog (quick chat from the company overview). */
export default function ChatModal({ open, onClose, conversationId, conversation, title }: ChatModalProps) {
  const { t } = useTranslation('conversations')
  return (
    <Modal open={open && Boolean(conversationId)} onClose={onClose} title={title ?? t('modal.chatTitle')} header="bar" size="lg" className="h-[85vh]">
      {conversationId && <ChatThread conversationId={conversationId} conversation={conversation} className="-mx-6 -my-5 h-[calc(100%+2.5rem)]" />}
    </Modal>
  )
}
