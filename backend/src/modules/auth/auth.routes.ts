import { Router } from 'express';
import { created, ok } from '../../shared/http.js';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { authRateLimit } from '../../shared/middlewares/rateLimit.js';
import { validate } from '../../shared/middlewares/validate.js';
import {
  changePasswordBody,
  forgotPasswordBody,
  loginBody,
  refreshBody,
  registerBody,
  resetPasswordBody,
  socialBody,
  type ChangePasswordBody,
  type ForgotPasswordBody,
  type LoginBody,
  type RefreshBody,
  type RegisterBody,
  type ResetPasswordBody,
  type SocialBody,
} from './auth.schemas.js';
import * as auth from './auth.service.js';

export const authRouter = Router();

authRouter.post('/register', authRateLimit, validate({ body: registerBody }), async (request, response) => {
  created(response, await auth.register(request.body as RegisterBody), 'Account created');
});

authRouter.post('/login', authRateLimit, validate({ body: loginBody }), async (request, response) => {
  ok(response, await auth.login(request.body as LoginBody), 'Signed in');
});

authRouter.post('/google', authRateLimit, validate({ body: socialBody }), async (request, response) => {
  const body = request.body as SocialBody;
  ok(response, await auth.googleSignIn((body.idToken ?? body.identityToken)!), 'Signed in');
});

authRouter.post('/apple', authRateLimit, validate({ body: socialBody }), async (request, response) => {
  const body = request.body as SocialBody;
  ok(response, await auth.appleSignIn((body.identityToken ?? body.idToken)!, body.name), 'Signed in');
});

authRouter.post('/refresh', authRateLimit, validate({ body: refreshBody }), async (request, response) => {
  ok(response, await auth.refresh((request.body as RefreshBody).refreshToken), 'Token refreshed');
});

authRouter.post('/logout', authenticate, async (request, response) => {
  await auth.logout(currentUser(request));
  ok(response, null, 'Signed out');
});

authRouter.post('/forgot-password', authRateLimit, validate({ body: forgotPasswordBody }), async (request, response) => {
  await auth.forgotPassword((request.body as ForgotPasswordBody).email);
  ok(response, null, 'If an account exists for this email, a verification code has been sent');
});

authRouter.post('/reset-password', authRateLimit, validate({ body: resetPasswordBody }), async (request, response) => {
  await auth.resetPassword(request.body as ResetPasswordBody);
  ok(response, null, 'Password updated, please sign in');
});

authRouter.post('/change-password', authenticate, validate({ body: changePasswordBody }), async (request, response) => {
  ok(response, await auth.changePassword(currentUser(request), request.body as ChangePasswordBody), 'Password changed');
});
