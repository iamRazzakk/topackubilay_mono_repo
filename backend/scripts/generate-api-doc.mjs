// Generates docs/API.md from route files: every endpoint with its mount path and source.
// Run: node scripts/generate-api-doc.mjs
import { readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const app = readFileSync('src/app.ts', 'utf8');
const imports = new Map(
  [...app.matchAll(/import \{ (\w+) \} from '\.\/(modules\/[^']+)\.js'/g)].map(([, name, path]) => [name, `src/${path}.ts`]),
);
const mounts = [...app.matchAll(/api\.use\('([^']+)', (\w+)\)/g)].map(([, prefix, name]) => ({ prefix, name }));
mounts.push({ prefix: '/webhooks/stripe', name: 'stripeWebhookRouter' });

const rows = [];
for (const { prefix, name } of mounts) {
  const file = imports.get(name);
  if (!file) continue;
  const source = readFileSync(file, 'utf8');
  const routerVar = name;
  const roleUse = /\.use\([^)]*authorize\(([^)]*)\)/.exec(source)?.[1];
  const authAll = new RegExp(`${routerVar}\\.use\\(authenticate`).test(source);
  for (const match of source.matchAll(new RegExp(`${routerVar}\\.(get|post|patch|put|delete)\\(\\s*'([^']*)'([\\s\\S]*?)(?:async\\s*\\(|\\(_?request)`, 'g'))) {
    const [, method, path, rest] = match;
    const roles = /authorize\(([^)]*)\)/.exec(rest)?.[1] ?? roleUse;
    const access = roles
      ? roles.replace(/Role\.(\w+)/g, (_, r) => r.replace(/[A-Z]/g, (c, i) => (i ? '_' : '') + c.toLowerCase())).replace(/'/g, '')
      : /authenticate/.test(rest) || authAll
        ? 'signed in'
        : 'public';
    const full = `/api/v1${prefix}${path === '/' ? '' : path}`;
    rows.push({ method: method.toUpperCase(), full, access, file: file.replace('src/modules/', '') });
  }
}

const groups = new Map();
for (const row of rows) {
  const key = row.full.split('/')[3] === 'company' ? `company/${row.full.split('/')[4]}` : row.full.split('/')[3];
  if (!groups.has(key)) groups.set(key, []);
  groups.get(key).push(row);
}

let markdown = `# Belwork API reference\n\n> Generated from the route files by \`node scripts/generate-api-doc.mjs\`. Do not edit by hand.\n> Conventions (envelope, pagination, auth, errors, idempotency): see [HLD.md §4](HLD.md#4-api-conventions-the-contract-with-both-clients).\n\n`;
markdown += `Base URL: \`http://localhost:5000/api/v1\` · Auth: \`Authorization: Bearer <token>\` · Money in euros · ${rows.length} endpoints\n\n`;
markdown += `"Access" is the router-level guard; services add ownership / tenant checks on top (a customer only sees their own jobs, a company admin only their company).\n\n`;
for (const [group, groupRows] of groups) {
  markdown += `## ${group}\n\n| Method | Path | Access | Source |\n|---|---|---|---|\n`;
  for (const row of groupRows) markdown += `| ${row.method} | \`${row.full}\` | ${row.access} | ${row.file} |\n`;
  markdown += '\n';
}
markdown += `## Realtime (Socket.IO, same origin)\n\nConnect with \`io(origin, { auth: { token }, transports: ['websocket'] })\`.\n\n| Direction | Event | Payload |\n|---|---|---|\n| client → server | \`conversation:join\` / \`conversation:leave\` | \`{ conversationId }\`, ack \`{ ok }\` |\n| client → server | \`conversation:typing\` | \`{ conversationId, isTyping }\` |\n| server → client | \`message:new\` | \`{ conversationId, message }\` |\n| server → client | \`message:read\` | \`{ conversationId, side, readAt }\` |\n| server → client | \`quotation:updated\` | \`{ conversationId, quotation }\` |\n| server → client | \`job:updated\` | job |\n| server → client | \`notification:new\` | \`{ id, type, title, body, data, createdAt }\` |\n| server → client | \`conversation:typing\` | \`{ conversationId, userId, isTyping }\` |\n`;
writeFileSync(join('docs', 'API.md'), markdown);
console.log(`docs/API.md: ${rows.length} endpoints in ${groups.size} groups`);
