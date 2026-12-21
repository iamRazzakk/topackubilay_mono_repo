export interface FieldError {
  field: string;
  message: string;
}

/** Errors thrown by services; the error handler turns them into the API envelope. */
export class AppError extends Error {
  constructor(
    public readonly status: number,
    message: string,
    public readonly errors?: FieldError[],
  ) {
    super(message);
    this.name = 'AppError';
  }
}

export const badRequest = (message = 'Bad request', errors?: FieldError[]) => new AppError(400, message, errors);
export const unauthorized = (message = 'Please sign in') => new AppError(401, message);
export const forbidden = (message = 'You do not have access to this resource') => new AppError(403, message);
export const notFound = (message = 'Not found') => new AppError(404, message);
export const conflict = (message = 'Conflict') => new AppError(409, message);
export const tooMany = (message = 'Too many requests, slow down') => new AppError(429, message);
