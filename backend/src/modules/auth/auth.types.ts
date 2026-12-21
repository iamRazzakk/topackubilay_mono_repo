export const Role = {
  Customer: 'customer',
  Technician: 'technician',
  Employee: 'employee',
  CompanyAdmin: 'company_admin',
  Admin: 'admin',
} as const;
export type Role = (typeof Role)[keyof typeof Role];

export const UserStatus = {
  Active: 'active',
  Blocked: 'blocked',
  Pending: 'pending',
  Rejected: 'rejected',
} as const;
export type UserStatus = (typeof UserStatus)[keyof typeof UserStatus];

/** What `authenticate` puts on `req.user` (from the access token, refreshed from the DB). */
export interface AuthUser {
  id: string;
  role: Role;
  companyId?: string;
  sessionId?: string;
}
