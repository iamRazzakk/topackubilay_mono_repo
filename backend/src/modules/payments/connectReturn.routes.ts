import { Router } from 'express';
import { appReturnLink } from './connect.service.js';

/**
 * Public landing page for Stripe Connect onboarding (`return_url` / `refresh_url`).
 * Stripe requires http(s) URLs; this page opens the app's deep link (auto + button).
 */
export const connectReturnRouter = Router();

const escapeHtml = (value: string) =>
  value.replace(/[&<>"']/g, (char) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char] ?? char);

connectReturnRouter.get('/', (request, response) => {
  const refresh = request.query.onboarding === 'refresh';
  const link = escapeHtml(appReturnLink(refresh ? 'refresh' : 'done'));
  const title = refresh ? 'Link expired' : 'Payout setup saved';
  const message = refresh
    ? 'This setup link has expired. Go back to Belwork and tap "Set up payouts" again.'
    : 'Thanks! Go back to Belwork to see your payout status.';
  response
    .status(200)
    .type('html')
    .send(`<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="refresh" content="0;url=${link}">
<title>Belwork</title>
<style>
body { font-family: system-ui, -apple-system, sans-serif; margin: 0; min-height: 100vh; display: flex; align-items: center; justify-content: center; background: #f7f7f8; color: #111827; }
main { text-align: center; padding: 32px 24px; max-width: 360px; }
h1 { font-size: 22px; margin: 0 0 12px; }
p { color: #4b5563; line-height: 1.5; margin: 0 0 28px; }
a { display: inline-block; background: #AA1C41; color: #fff; text-decoration: none; padding: 14px 28px; border-radius: 12px; font-weight: 600; }
</style>
</head>
<body>
<main>
<h1>${title}</h1>
<p>${message}</p>
<a href="${link}">Return to Belwork</a>
</main>
</body>
</html>`);
});
