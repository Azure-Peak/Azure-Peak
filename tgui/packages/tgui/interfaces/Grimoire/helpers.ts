export const cls = (...parts: (string | false | undefined | null)[]) =>
  parts.filter(Boolean).join(' ');

export const stripHtml = (html: string): string =>
  new DOMParser().parseFromString(html, 'text/html').body.textContent || '';
