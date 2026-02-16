import path from "path"
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      "@": path.resolve(__dirname, "./src"),
      "@shared": path.resolve(__dirname, "./src/shared"),
      "@jobs": path.resolve(__dirname, "./src/app/jobs"),
      "@readiness": path.resolve(__dirname, "./src/app/readiness"),
      "@resume": path.resolve(__dirname, "./src/app/resume"),
    },
  },
  server: {
    port: 5173,
    strictPort: true,
    open: false,
  },
})
