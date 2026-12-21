import { describe, expect, it } from 'vitest';
import { sanitizeRichText } from '../src/shared/utils/sanitize.js';

describe('policy HTML sanitising', () => {
  it('strips scripts and event handlers but keeps formatting', () => {
    const output = sanitizeRichText('<h2>Privacy</h2><p onclick="x()">Hi <b>there</b></p><script>alert(1)</script><img src=x onerror=alert(1)>');
    expect(output).toBe('<h2>Privacy</h2><p>Hi <b>there</b></p>');
  });

  it('forces safe links', () => {
    expect(sanitizeRichText('<a href="javascript:alert(1)">x</a>')).toBe('<a rel="noopener noreferrer" target="_blank">x</a>');
  });
});
