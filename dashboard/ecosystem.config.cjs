// PM2: serves the built dashboard (dist/) with `vite preview` on port 4173 (see vite.config.ts → preview).
//   yarn install && yarn build
//   pm2 start ecosystem.config.cjs && pm2 save
module.exports = {
  apps: [
    {
      name: 'belwork-dashboard',
      cwd: __dirname,
      script: 'node_modules/vite/bin/vite.js',
      args: 'preview',
      interpreter: 'node',
      env: { NODE_ENV: 'production' },
      autorestart: true,
      max_restarts: 10,
      restart_delay: 3000,
    },
  ],
}
