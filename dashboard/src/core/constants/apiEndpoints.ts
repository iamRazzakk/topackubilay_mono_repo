/** Every backend path, relative to env.apiUrl. */
export const API_ENDPOINTS = {
  auth: {
    login: '/auth/login',
    refresh: '/auth/refresh',
    logout: '/auth/logout',
    forgotPassword: '/auth/forgot-password',
    resetPassword: '/auth/reset-password',
    changePassword: '/auth/change-password',
  },
  profile: '/profile',
  users: {
    list: '/users',
    detail: (id: string) => `/users/${id}`,
    status: (id: string) => `/users/${id}/status`,
  },
  technicians: {
    list: '/technicians',
    detail: (id: string) => `/technicians/${id}`,
    applications: '/technicians/applications',
    approve: (id: string) => `/technicians/applications/${id}/approve`,
    reject: (id: string) => `/technicians/applications/${id}/reject`,
  },
  companies: {
    list: '/companies',
    detail: (id: string) => `/companies/${id}`,
    status: (id: string) => `/companies/${id}/status`,
    approveVerification: (id: string) => `/companies/${id}/verification/approve`,
    rejectVerification: (id: string) => `/companies/${id}/verification/reject`,
  },
  dashboard: {
    stats: '/dashboard/stats',
    revenue: '/dashboard/revenue',
  },
  costs: { summary: '/costs/summary' },
  payouts: {
    list: '/payouts',
    retry: (id: string) => `/payouts/${id}/retry`,
  },
  reviews: {
    appeals: '/reviews/appeals',
    resolveAppeal: (id: string) => `/reviews/appeals/${id}/resolve`,
  },
  subscriptions: {
    packages: '/subscriptions/packages',
    package: (id: string) => `/subscriptions/packages/${id}`,
    settings: '/subscriptions/settings',
    subscribers: '/subscriptions/subscribers',
    subscriber: (id: string) => `/subscriptions/subscribers/${id}`,
  },
  grants: {
    list: '/grants',
    detail: (id: string) => `/grants/${id}`,
  },
  serviceCategories: {
    list: '/service-categories',
    detail: (id: string) => `/service-categories/${id}`,
  },
  settings: {
    content: (type: string) => `/settings/content/${type}`,
    platform: '/settings/platform',
  },
  uploads: {
    presign: '/uploads/presign',
    url: '/uploads/url',
  },
  company: {
    profile: '/company/profile',
    stats: '/company/stats',
    work: '/company/work',
    workConversation: (assetId: string) => `/company/work/${assetId}/conversation`,
    conversations: '/company/conversations',
    messages: (conversationId: string) => `/company/conversations/${conversationId}/messages`,
    read: (conversationId: string) => `/company/conversations/${conversationId}/read`,
    quotations: (conversationId: string) => `/company/conversations/${conversationId}/quotations`,
    withdrawQuotation: (conversationId: string, quotationId: string) =>
      `/company/conversations/${conversationId}/quotations/${quotationId}/withdraw`,
    employees: '/company/employees',
    employee: (id: string) => `/company/employees/${id}`,
    employeeStatus: (id: string) => `/company/employees/${id}/status`,
    verification: '/company/verification',
  },
  connect: {
    status: '/connect/status',
    onboardingLink: '/connect/onboarding-link',
    dashboardLink: '/connect/dashboard-link',
  },
} as const
