import { z } from 'zod';
import { paginationQuery } from '../../shared/http.js';
import { Role, UserStatus } from '../auth/auth.types.js';

const optionalText = (max: number) => z.string().trim().max(max).optional();

export const updateProfileBody = z
  .object({
    name: z.string().trim().min(1).max(120).optional(),
    phone: optionalText(40),
    bio: optionalText(1000),
    address: optionalText(300),
    language: z.string().trim().min(2).max(10).optional(),
    biometricEnabled: z.boolean().optional(),
    avatarKey: z.string().trim().min(3).max(300).nullable().optional(),
    latitude: z.number().min(-90).max(90).optional(),
    longitude: z.number().min(-180).max(180).optional(),
  })
  .refine((body) => (body.latitude === undefined) === (body.longitude === undefined), {
    message: 'latitude and longitude must be sent together',
    path: ['latitude'],
  });
export type UpdateProfileBody = z.infer<typeof updateProfileBody>;

export const listUsersQuery = paginationQuery.extend({
  role: z.enum(Object.values(Role) as [Role, ...Role[]]).optional(),
  status: z.enum(Object.values(UserStatus) as [UserStatus, ...UserStatus[]]).optional(),
});
export type ListUsersQuery = z.infer<typeof listUsersQuery>;

export const userStatusBody = z.object({ status: z.enum(['active', 'blocked']) });
export type UserStatusBody = z.infer<typeof userStatusBody>;
