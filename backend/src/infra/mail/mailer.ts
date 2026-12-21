import nodemailer from 'nodemailer';
import { env } from '../../config/env.js';
import type { EmailJob } from '../queue/queues.js';

const transporter = nodemailer.createTransport({
  host: env.SMTP_HOST,
  port: env.SMTP_PORT,
  secure: env.SMTP_SECURE,
  auth: env.SMTP_USER ? { user: env.SMTP_USER, pass: env.SMTP_PASS } : undefined,
});

const escape = (value: unknown) =>
  String(value ?? '').replace(/[&<>"']/g, (char) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char]!);

interface Rendered {
  subject: string;
  lines: string[];
  link?: { href: string; label: string };
}

function render(job: EmailJob): Rendered {
  const d = job.data;
  const hello = `Hello ${d.name ?? ''},`.replace(' ,', ',');
  switch (job.template) {
    case 'welcome':
      return { subject: 'Welcome to Belwork', lines: [hello, 'Your Belwork account is ready.'] };
    case 'credentials':
      return {
        subject: 'Your Belwork login details',
        lines: [
          hello,
          `An account was created for you${d.companyName ? ` at ${d.companyName}` : ''} on Belwork.`,
          `Email: ${d.email}`,
          `Temporary password: ${d.password}`,
          'You will be asked to choose a new password when you first sign in.',
        ],
        link: d.loginUrl ? { href: String(d.loginUrl), label: 'Sign in' } : undefined,
      };
    case 'otp':
      return {
        subject: 'Your Belwork password reset code',
        lines: [hello, `Your verification code is: ${d.code}`, 'It expires in 10 minutes. If you did not ask for it, ignore this email.'],
      };
    case 'technician_approved':
      return { subject: 'Your Belwork technician account is approved', lines: [hello, 'Your documents were verified. You can now receive jobs on Belwork.'] };
    case 'technician_rejected':
      return { subject: 'Your Belwork technician application', lines: [hello, 'Your application was not approved.', `Reason: ${d.reason ?? '-'}`] };
    case 'company_verification_approved':
      return { subject: 'Your company is verified on Belwork', lines: [hello, `${d.companyName ?? 'Your company'} has been verified.`] };
    case 'company_verification_rejected':
      return {
        subject: 'Company verification needs changes',
        lines: [hello, `The verification of ${d.companyName ?? 'your company'} was rejected.`, `Reason: ${d.reason ?? '-'}`],
      };
    case 'invoice':
      return {
        subject: `Invoice ${d.invoiceNumber ?? ''} from Belwork`.trim(),
        lines: [hello, `Your invoice ${d.invoiceNumber ?? ''} for ${d.jobCode ?? 'your job'} is ready.`],
        link: d.url ? { href: String(d.url), label: 'Download invoice (valid 7 days)' } : undefined,
      };
    case 'generic':
    default:
      return { subject: job.subject ?? String(d.subject ?? 'Belwork'), lines: [String(d.body ?? '')] };
  }
}

/** Sends one templated email; returns the SMTP message id. */
export async function sendEmail(job: EmailJob): Promise<string> {
  const { subject, lines, link } = render(job);
  const text = [...lines, ...(link ? [`${link.label}: ${link.href}`] : []), '', '— Belwork'].join('\n');
  const html = `<div style="font-family:Arial,sans-serif;font-size:15px;line-height:1.5;color:#1f2937">${lines
    .map((line) => `<p>${escape(line)}</p>`)
    .join('')}${link ? `<p><a href="${escape(link.href)}">${escape(link.label)}</a></p>` : ''}<p style="color:#6b7280">— Belwork</p></div>`;
  const info = await transporter.sendMail({ from: env.MAIL_FROM, to: job.to, subject: job.subject ?? subject, text, html });
  return info.messageId;
}
