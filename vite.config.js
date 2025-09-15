import { fileURLToPath, URL } from 'node:url'

import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    vue(),
  ],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url))
    }
  },
  // 配置代理
  server: {
    host:'localhost',
    port: 5173,
    https: false,//false为关闭https true为开启https
    proxy: {
      '/api': {
        target: 'http://127.0.0.1:8081',
        ws: true,
        changeOrigin: true, //允许跨域
        rewrite: (path) => path.replace(/^\/api/,'/api')
      },'/assets': {
        target: 'http://127.0.0.1:8081',
        ws: true,
        changeOrigin: true, //允许跨域
        rewrite: (path) => path.replace(/^\/assets/,'/assets')
      }
    }
  }
})
