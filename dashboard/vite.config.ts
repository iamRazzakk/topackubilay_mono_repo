import { fileURLToPath, URL } from 'node:url'
import tailwindcss from '@tailwindcss/vite'
import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url)),
    },
    // Always resolve one copy of React, so no chunk can bring its own ("Invalid hook call").
    dedupe: ['react', 'react-dom'],
  },
  optimizeDeps: {
    // Pre-bundle every runtime dependency when the server starts. Otherwise Vite finds some of them
    // only when a lazy page is first opened, re-bundles mid-session, and the open tab ends up with
    // two copies of React.
    include: [
      'react',
      'react-dom',
      'react-dom/client',
      'react/jsx-runtime',
      'react/jsx-dev-runtime',
      'react-router',
      '@tanstack/react-query',
      'react-hook-form',
      '@hookform/resolvers/zod',
      'zod',
      'zustand',
      'zustand/middleware',
      'axios',
      'clsx',
      'tailwind-merge',
      'lucide-react',
      'recharts',
    ],
  },
  server: {
    port: 5173,
  },
  // `npm run start` (vite preview) serves the built dist/ on the VPS: http://<server-ip>:4173
  preview: {
    host: '0.0.0.0',
    port: 4173,
    strictPort: true,
    allowedHosts: true,
  },
})
