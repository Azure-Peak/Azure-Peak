import type { LoadoutItem, LoadoutPick } from 'pm/tabs/CharacterCreator/data';
import { useEffect, useRef } from 'react';
import { decodeHtmlEntities } from 'tgui-core/string';

export const REMOVED_MEMORY = 5;

const CATEGORY_ORDER = [
  'Hats',
  'Cloaks',
  'Shirts',
  'Pants',
  'Shoes',
  'Accessories',
  'Jewelry',
  'Tools',
  'Caparison',
  'Misc',
  'Triumphs',
  'Donator',
];

const categoryRank = (category: string) => {
  const rank = CATEGORY_ORDER.indexOf(category);
  return rank === -1 ? CATEGORY_ORDER.length : rank;
};

export const compareCategories = (a: string, b: string) =>
  categoryRank(a) - categoryRank(b) || a.localeCompare(b);

export const compareItems = (a: LoadoutItem, b: LoadoutItem) =>
  compareCategories(a.category, b.category) || a.name.localeCompare(b.name);

export const withPlainDesc = (item: LoadoutItem): LoadoutItem => ({
  ...item,
  desc: decodeHtmlEntities((item.desc ?? '').replace(/<[^>]*>/g, ' ')).trim(),
});

type RemovedMeta = Pick<
  LoadoutPick,
  'color' | 'detail_color' | 'altdetail_color' | 'custom_name' | 'custom_desc'
>;

const removedBySlot = new Map<number, Map<string, RemovedMeta>>();

const removedFor = (slot: number) => {
  const memory = removedBySlot.get(slot) ?? new Map<string, RemovedMeta>();
  removedBySlot.set(slot, memory);
  return memory;
};

export const useRemovedMemory = (slot: number, selected: LoadoutPick[]) => {
  const previous = useRef({ slot, selected });

  useEffect(() => {
    const last = previous.current;
    previous.current = { slot, selected };
    if (last.slot !== slot) {
      return;
    }
    const memory = removedFor(slot);
    const current = new Set(selected.map((pick) => pick.name));
    for (const name of current) {
      memory.delete(name);
    }
    for (const pick of last.selected) {
      if (current.has(pick.name)) {
        continue;
      }
      const meta: RemovedMeta = {
        color: pick.color,
        detail_color: pick.detail_color,
        altdetail_color: pick.altdetail_color,
        custom_name: pick.custom_name,
        custom_desc: pick.custom_desc,
      };
      if (Object.values(meta).some(Boolean)) {
        memory.set(pick.name, meta);
      }
    }
    for (const name of memory.keys()) {
      if (memory.size <= REMOVED_MEMORY) {
        break;
      }
      memory.delete(name);
    }
  }, [slot, selected]);

  return removedFor(slot);
};
