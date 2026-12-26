/** TanStack Query key factory. Invalidate a whole feature with its `all` key. */
type Params = object | undefined

export const queryKeys = {
  profile: { all: ['profile'] as const },
  users: {
    all: ['users'] as const,
    list: (params: Params) => ['users', 'list', params] as const,
    detail: (id: string) => ['users', 'detail', id] as const,
  },
  technicians: {
    all: ['technicians'] as const,
    list: (params: Params) => ['technicians', 'list', params] as const,
    applications: (params: Params) => ['technicians', 'applications', params] as const,
  },
  companies: {
    all: ['companies'] as const,
    list: (params: Params) => ['companies', 'list', params] as const,
    detail: (id: string) => ['companies', 'detail', id] as const,
  },
  overview: {
    all: ['overview'] as const,
    stats: ['overview', 'stats'] as const,
    revenue: (params: Params) => ['overview', 'revenue', params] as const,
  },
  costs: { all: ['costs'] as const },
  payouts: {
    all: ['payouts'] as const,
    list: (params: Params) => ['payouts', 'list', params] as const,
  },
  reviews: {
    all: ['reviews'] as const,
    appeals: (params: Params) => ['reviews', 'appeals', params] as const,
  },
  subscriptions: {
    all: ['subscriptions'] as const,
    packages: ['subscriptions', 'packages'] as const,
    settings: ['subscriptions', 'settings'] as const,
    subscribers: (params: Params) => ['subscriptions', 'subscribers', params] as const,
    subscriber: (id: string) => ['subscriptions', 'subscriber', id] as const,
  },
  grants: {
    all: ['grants'] as const,
    list: (params: Params) => ['grants', 'list', params] as const,
  },
  serviceCategories: { all: ['service-categories'] as const },
  settings: {
    all: ['settings'] as const,
    content: (type: string) => ['settings', 'content', type] as const,
  },
  company: {
    all: ['company'] as const,
    profile: ['company', 'profile'] as const,
    stats: ['company', 'stats'] as const,
    work: (params: Params) => ['company', 'work', params] as const,
    employees: (params: Params) => ['company', 'employees', params] as const,
    verification: ['company', 'verification'] as const,
  },
  conversations: {
    all: ['conversations'] as const,
    list: (params: Params) => ['conversations', 'list', params] as const,
    messages: (conversationId: string) => ['conversations', 'messages', conversationId] as const,
  },
  connect: { status: ['connect', 'status'] as const },
} as const
