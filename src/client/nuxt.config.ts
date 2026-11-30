// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',

  devtools: { enabled: true },

  vite: {
    server: {
      allowedHosts: true,
      ws: {
        clientPort: process.env.HMR_CLIENT_PORT
      }
    }
  }
})
