/** The only place that reads import.meta.env. */
const apiUrl = (import.meta.env.VITE_API_URL ?? 'http://localhost:5000/api/v1').replace(/\/+$/, '')

export const env = {
  apiUrl,
  /** Origin of the API (Socket.IO and /files live here). */
  apiOrigin: new URL(apiUrl).origin,
  appName: import.meta.env.VITE_APP_NAME ?? 'Belwork Admin',
  isProduction: import.meta.env.PROD,
} as const
