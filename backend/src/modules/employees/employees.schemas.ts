import { z } from 'zod';
import { paginationQuery } from '../../shared/http.js';

const email = z.string().trim().toLowerCase().email('Invalid email').max(254);

export const createEmployeeBody = z.object({
  name: z.string().trim().min(1).max(120),
  email,
  phone: z.string().trim().max(40).optional(),
  skill: z.string().trim().max(80).optional(),
  note: z.string().trim().max(120).optional(),
});
export type CreateEmployeeBody = z.infer<typeof createEmployeeBody>;

export const updateEmployeeBody = z.object({
  name: z.string().trim().min(1).max(120).optional(),
  email: email.optional(),
  phone: z.string().trim().max(40).optional(),
  skill: z.string().trim().max(80).optional(),
  note: z.string().trim().max(120).optional(),
});
export type UpdateEmployeeBody = z.infer<typeof updateEmployeeBody>;

export const listEmployeesQuery = paginationQuery.extend({
  status: z.enum(['active', 'blocked']).optional(),
});
export type ListEmployeesQuery = z.infer<typeof listEmployeesQuery>;

export const employeeStatusBody = z.object({ status: z.enum(['active', 'blocked']) });
export type EmployeeStatusBody = z.infer<typeof employeeStatusBody>;
