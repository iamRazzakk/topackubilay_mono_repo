// PM2: runs `yarn run preview` (vite preview on 0.0.0.0:4173, see vite.config.ts)
module.exports = {
  apps: [
    {
      name: 'dashboard',
      cwd: __dirname,
      script: 'yarn',
      args: 'run preview',
      interpreter: 'none',
      env: { NODE_ENV: 'production' },
      autorestart: true,
      max_restarts: 10,
      restart_delay: 3000,
    },
  ],
};
