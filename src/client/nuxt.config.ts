// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',

  devtools: { enabled: true },

  app: {
    head: {
      meta: [
        { name: 'viewport', content: 'width=device-width, initial-scale=1' }
      ]
    },
  },

  vite: {
    server: {
      allowedHosts: true,
      ws: {
        clientPort: process.env.HMR_CLIENT_PORT
      }
    }
  },

  css: [
    '~/assets/main/scss/app.scss'
  ],

  modules: [
    '@nuxtjs/tailwindcss'
  ],

})
