import 'axios'

declare module 'axios' {
  interface AxiosRequestConfig {
    /** Do not try POST /auth/refresh when this request returns 401 (login, refresh, logout). */
    skipAuthRefresh?: boolean
    /** Set on the replay after a successful refresh, so it is not refreshed twice. */
    isRetryAfterRefresh?: boolean
  }
}
