import type { NextFunction, Request, Response } from 'express';
import { z, type ZodType } from 'zod';
import { badRequest, type FieldError } from '../errors.js';

interface Schemas {
  body?: ZodType;
  query?: ZodType;
  params?: ZodType;
}

export function zodFieldErrors(error: z.ZodError): FieldError[] {
  return error.issues.map((issue) => ({ field: issue.path.join('.') || 'body', message: issue.message }));
}

/**
 * Validates and replaces req.body / req.params; the parsed query goes to req.validatedQuery
 * (Express 5's req.query is read-only). Read it with `query(req)`.
 */
export function validate(schemas: Schemas) {
  return (request: Request, _response: Response, next: NextFunction) => {
    const errors: FieldError[] = [];
    for (const part of ['params', 'query', 'body'] as const) {
      const schema = schemas[part];
      if (!schema) continue;
      const result = schema.safeParse(part === 'body' ? (request.body ?? {}) : request[part]);
      if (!result.success) {
        errors.push(...zodFieldErrors(result.error));
        continue;
      }
      if (part === 'query') request.validatedQuery = result.data as Record<string, unknown>;
      else if (part === 'params') Object.assign(request.params, result.data);
      else request.body = result.data;
    }
    if (errors.length) return next(badRequest(errors[0]!.message, errors));
    next();
  };
}

/** Typed access to the validated query. */
export function query<T>(request: Request): T {
  return (request.validatedQuery ?? request.query) as T;
}
