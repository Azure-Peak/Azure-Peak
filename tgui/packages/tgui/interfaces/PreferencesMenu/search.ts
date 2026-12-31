import { useState } from 'react';
import { decodeHtmlEntities } from 'tgui-core/string';

type SearchOptions<T> = {
  items: T[];
  getName: (item: T) => string | null | undefined;
  getDetails?: (item: T) => (string | TrustedHTML | null | undefined)[];
};

const normalize = (text: string) =>
  text
    .normalize('NFD')
    .replace(/\p{Diacritic}/gu, '')
    .toLowerCase();

const plainText = (html: string) =>
  normalize(decodeHtmlEntities(html.replace(/<[^>]*>/g, ' ')));

const wordStart = (word: string) =>
  new RegExp(
    `(?<![\\p{L}\\p{N}])${word.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}`,
    'u',
  );

const NO_MATCH = 3;

export const searchItems = <T>(query: string, options: SearchOptions<T>) => {
  const { items, getName, getDetails } = options;
  const words = normalize(query).split(/\s+/).filter(Boolean);
  if (!words.length) {
    return items;
  }
  const starts = words.map(wordStart);

  const rank = (item: T) => {
    const name = normalize(getName(item) ?? '');
    if (starts.every((start) => start.test(name))) {
      return 0;
    }
    if (words.every((word) => name.includes(word))) {
      return 1;
    }
    const details = plainText((getDetails?.(item) ?? []).join(' '));
    return words.every(
      (word, i) => name.includes(word) || starts[i].test(details),
    )
      ? 2
      : NO_MATCH;
  };

  return items
    .map((item) => ({ item, rank: rank(item) }))
    .filter((entry) => entry.rank !== NO_MATCH)
    .sort((a, b) => a.rank - b.rank)
    .map((entry) => entry.item);
};

export const useSearch = <T>(options: SearchOptions<T>) => {
  const [query, setQuery] = useState('');
  return { query, setQuery, results: searchItems(query, options) };
};
