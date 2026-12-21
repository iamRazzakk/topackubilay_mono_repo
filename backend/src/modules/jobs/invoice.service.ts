import PDFDocument from 'pdfkit';
import { logger } from '../../config/logger.js';
import { enqueueEmail } from '../../infra/queue/queues.js';
import { getSignedUrl, putObject } from '../../infra/storage/storage.js';
import { CompanyModel } from '../../models/company.model.js';
import { JobModel } from '../../models/job.model.js';
import { QuotationModel } from '../../models/quotation.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { notFound } from '../../shared/errors.js';
import { nextInvoiceNumber } from '../../shared/utils/codes.js';
import { amountsOf } from './amounts.js';

const INVOICE_EMAIL_URL_TTL = 7 * 24 * 3600;

const VAT_6_MENTION =
  'Reduced VAT rate of 6 % applied (Royal Decree no. 20, table A, heading XXXI): renovation work on a private dwelling ' +
  'first occupied more than 10 years ago, used mainly as a private residence and invoiced directly to the final consumer. ' +
  '/ Taux de TVA réduit de 6 % (AR n° 20, tableau A, rubrique XXXI). En cas d\'inexactitude de l\'attestation du client, ' +
  'celui-ci est tenu au paiement de la TVA, des intérêts et des amendes dus.';

const money = (cents: number) => `€ ${(cents / 100).toFixed(2)}`;
const day = (date: Date) => date.toISOString().slice(0, 10);

interface InvoiceData {
  number: string;
  issuedAt: Date;
  jobCode: string;
  jobTitle: string;
  provider: { name: string; vatNumber?: string; address?: string; email?: string };
  customer: { name: string; address?: string; email?: string };
  lines: Array<{ label: string; detail?: string; cents: number }>;
  subtotalCents: number;
  vatRate: number;
  vatCents: number;
  totalCents: number;
}

function renderPdf(data: InvoiceData): Promise<Buffer> {
  return new Promise((resolve, reject) => {
    const doc = new PDFDocument({ size: 'A4', margin: 50, info: { Title: `Invoice ${data.number}`, Author: 'Belwork' } });
    const chunks: Buffer[] = [];
    doc.on('data', (chunk: Buffer) => chunks.push(chunk));
    doc.on('end', () => resolve(Buffer.concat(chunks)));
    doc.on('error', reject);

    doc.fontSize(22).text('INVOICE', { align: 'right' });
    doc.fontSize(10).text(`Invoice number: ${data.number}`, { align: 'right' });
    doc.text(`Invoice date: ${day(data.issuedAt)}`, { align: 'right' });
    doc.text(`Job: ${data.jobCode}`, { align: 'right' });
    doc.moveDown(2);

    const top = doc.y;
    doc.fontSize(11).font('Helvetica-Bold').text('From', 50, top);
    doc.font('Helvetica').fontSize(10).text(data.provider.name);
    doc.text(`VAT: ${data.provider.vatNumber ?? 'n/a'}`);
    if (data.provider.address) doc.text(data.provider.address);
    if (data.provider.email) doc.text(data.provider.email);

    doc.fontSize(11).font('Helvetica-Bold').text('Bill to', 320, top);
    doc.font('Helvetica').fontSize(10).text(data.customer.name, 320);
    if (data.customer.address) doc.text(data.customer.address, 320);
    if (data.customer.email) doc.text(data.customer.email, 320);

    doc.moveDown(3);
    doc.x = 50;
    doc.font('Helvetica-Bold').fontSize(11).text(data.jobTitle, 50);
    doc.moveDown(0.5);

    const row = (label: string, value: string, bold = false) => {
      const y = doc.y;
      doc.font(bold ? 'Helvetica-Bold' : 'Helvetica').fontSize(10);
      doc.text(label, 50, y, { width: 380 });
      doc.text(value, 430, y, { width: 115, align: 'right' });
      doc.moveDown(0.4);
    };
    doc.moveTo(50, doc.y).lineTo(545, doc.y).stroke();
    doc.moveDown(0.4);
    for (const line of data.lines) row(line.detail ? `${line.label} (${line.detail})` : line.label, money(line.cents));
    doc.moveTo(50, doc.y).lineTo(545, doc.y).stroke();
    doc.moveDown(0.4);
    row('Subtotal (excl. VAT)', money(data.subtotalCents));
    row(`VAT ${data.vatRate} %`, money(data.vatCents));
    row('Total (incl. VAT)', money(data.totalCents), true);

    doc.moveDown(1.5);
    doc.font('Helvetica').fontSize(9).text('Paid through Belwork escrow (card / Bancontact).', 50);
    if (data.vatRate === 6) {
      doc.moveDown(0.5);
      doc.fontSize(8).text(VAT_6_MENTION, 50, doc.y, { width: 495 });
    }
    doc.end();
  });
}

/** Creates the invoice PDF of a completed job once (idempotent), stores it privately and emails the customer. */
export async function generateInvoice(jobId: string): Promise<{ number: string; key: string }> {
  const job = await JobModel.findById(jobId);
  if (!job) throw notFound('Job not found');
  if (job.invoice?.key && job.invoice.number) return { number: job.invoice.number, key: job.invoice.key };

  const [quotation, customer] = await Promise.all([QuotationModel.findById(job.quotationId), UserModel.findById(job.customerId)]);

  let provider: InvoiceData['provider'];
  if (job.provider.type === ProviderType.Company) {
    const company = await CompanyModel.findById(job.provider.id);
    provider = {
      name: company?.name ?? 'Company',
      vatNumber: company?.verification?.vatNumber ?? undefined,
      address: company?.address ?? undefined,
      email: company?.email,
    };
  } else {
    const [user, profile] = await Promise.all([UserModel.findById(job.provider.id), TechnicianProfileModel.findOne({ userId: job.provider.id })]);
    provider = { name: user?.name ?? 'Technician', vatNumber: profile?.vatNumber ?? undefined, address: user?.address ?? undefined, email: user?.email };
  }

  const amounts = amountsOf(job);
  const lines: InvoiceData['lines'] = quotation
    ? [
        { label: 'Labour', detail: `${quotation.laborHours} h × ${money(quotation.hourlyRateCents)}`, cents: quotation.laborCents },
        { label: 'Parts', cents: quotation.partsCents },
        { label: 'Materials', cents: quotation.materialCents },
      ].filter((line) => line.cents > 0 || line.label === 'Labour')
    : [{ label: job.title, cents: amounts.subtotalCents }];
  const vatRate = quotation?.vatRate ?? (amounts.subtotalCents ? Math.round((amounts.vatCents / amounts.subtotalCents) * 100) : 21);

  const number = await nextInvoiceNumber();
  const issuedAt = new Date();
  const pdf = await renderPdf({
    number,
    issuedAt,
    jobCode: job.code,
    jobTitle: job.title,
    provider,
    customer: { name: customer?.name ?? 'Customer', address: job.address ?? customer?.address ?? undefined, email: customer?.email },
    lines,
    subtotalCents: amounts.subtotalCents,
    vatRate,
    vatCents: amounts.vatCents,
    totalCents: amounts.totalCents,
  });

  const key = `invoice/${job.id as string}/${number}.pdf`;
  await putObject(key, pdf, 'private');

  // Only the first writer wins; a concurrent generation keeps the stored invoice.
  const saved = await JobModel.updateOne(
    { _id: job._id, $or: [{ 'invoice.key': { $exists: false } }, { 'invoice.key': null }] },
    { $set: { invoice: { number, key, issuedAt } } },
  );
  if (saved.modifiedCount === 0) {
    const current = await JobModel.findById(job._id).select('invoice').lean();
    if (current?.invoice?.key && current.invoice.number) return { number: current.invoice.number, key: current.invoice.key };
  }

  if (customer?.email) {
    await enqueueEmail({
      to: customer.email,
      template: 'invoice',
      data: { name: customer.name, invoiceNumber: number, jobCode: job.code, url: getSignedUrl(key, INVOICE_EMAIL_URL_TTL) },
    }).catch((error: unknown) => logger.warn({ err: error, jobId }, 'Invoice email enqueue failed'));
  }
  return { number, key };
}
