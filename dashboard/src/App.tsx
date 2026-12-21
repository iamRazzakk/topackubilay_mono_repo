import { RouterProvider } from 'react-router'

import QueryProvider from '@/app/providers/QueryProvider'
import ThemeProvider from '@/app/providers/ThemeProvider'
import { router } from '@/app/router/router'
import Toaster from '@/core/components/Toaster'
import RealtimeProvider from '@/core/realtime/RealtimeProvider'

export default function App() {
  return (
    <QueryProvider>
      <RealtimeProvider>
        <ThemeProvider>
          <RouterProvider router={router} />
          <Toaster />
        </ThemeProvider>
      </RealtimeProvider>
    </QueryProvider>
  )
}
