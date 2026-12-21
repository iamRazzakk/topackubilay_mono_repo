import type { NextFunction, Request, Response } from 'express';
import mongoose from 'mongoose';
import Stripe from 'stripe';
import { z } from 'zod';
import { logger } from '../../config/logger.js';
import { AppError } from '../errors.js';
import { zodFieldErrors } from './validate.js';

export function notFoundHandler(request: Request, response: Response): void {
  response.status(404).json({ success: false, message: `Route not found: ${request.method} ${request.path}`, data: null });
}

function send(response: Response, status: number, message: string, errors?: unknown) {
  response.status(status).json({ success: false, message, data: null, ...(errors ? { errors } : {}) });
}

// Express needs the 4-argument signature to treat this as an error handler.
export function errorHandler(error: unknown, request: Request, response: Response, _next: NextFunction): void {
  if (response.headersSent) return;

  if (error instanceof AppError) return send(response, error.status, error.message, error.errors);
  if (error instanceof z.ZodError) {
    const errors = zodFieldErrors(error);
    return send(response, 400, errors[0]?.message ?? 'Invalid input', errors);
  }
  if (error instanceof mongoose.Error.CastError) return send(response, 400, `Invalid ${error.path}`);
  if (error instanceof mongoose.Error.ValidationError) {
    const errors = Object.values(error.errors).map((item) => ({ field: item.path, message: item.message }));
    return send(response, 400, errors[0]?.message ?? 'Invalid input', errors);
  }
  if ((error as { code?: number }).code === 11000) {
    const field = Object.keys((error as { keyPattern?: Record<string, unknown> }).keyPattern ?? {})[0];
    return send(response, 409, field ? `${field} already exists` : 'Already exists');
  }
  if (error instanceof Stripe.errors.StripeError) {
    logger.warn({ err: error, path: request.path }, 'Stripe error');
    const status = error.type === 'StripeAuthenticationError' ? 400 : error.statusCode && error.statusCode < 500 ? 400 : 502;
    return send(response, status, `Payment provider error: ${error.message}`);
  }
  const status = (error as { status?: number; statusCode?: number }).status ?? (error as { statusCode?: number }).statusCode;
  if (status === 400 && (error as { type?: string }).type === 'entity.parse.failed') return send(response, 400, 'Invalid JSON body');
  if (status === 413) return send(response, 413, 'Request body too large');
  if (status === 404) return send(response, 404, 'Not found');

  logger.error({ err: error, method: request.method, path: request.path }, 'Unhandled error');
  send(response, 500, 'Something went wrong, please try again');
}
