import {
  addPermanentTab,
  announceTab,
  removePermanentTab,
  setTab,
  syncVerbTabs,
} from './actions';
import { DEBUG_TAB, DEFAULT_TAB, getStat, setStat } from './store';
import type {
  Cell,
  StatusPart,
  TabsStyle,
  TurfEntry,
  VerbEntry,
} from './types';

const turfIcons = new Map<string, string>();

function mergeVerbs(base: VerbEntry[], incoming: VerbEntry[]): VerbEntry[] {
  const seen = new Set<string>();
  for (const verb of base) {
    seen.add(verb[1]);
  }
  const merged = base.slice();
  for (const verb of incoming) {
    if (!verb?.[0] || !verb[1] || seen.has(verb[1])) {
      continue;
    }
    seen.add(verb[1]);
    merged.push([verb[0], verb[1]]);
  }
  return merged;
}

export function setTheme(which: string): void {
  if (which === 'light') {
    document.body.className = '';
    document.documentElement.className = 'light';
  } else if (which === 'dark') {
    document.body.className = 'dark';
    document.documentElement.className = 'dark';
  }
}

export function setFontSize(size: string): void {
  document.body.style.setProperty('font-size', size);
}

export function setTabsStyle(style: string): void {
  if (style === 'default' || style === 'classic' || style === 'scrollable') {
    setStat('tabsStyle', style as TabsStyle);
  }
}

type InitVerbs = { panel_tabs?: string[]; verblist?: VerbEntry[] };
type UpdateStat = {
  global_data?: (StatusPart | null)[] | null;
  ping_str?: string | null;
  other_str?: (StatusPart | null)[] | null;
};
type UpdateMc = { mc_data?: Cell[][] | null; coord_entry?: string | null };

export const handlers: Record<string, (payload: any) => void> = {
  init_verbs(payload: InitVerbs) {
    const verbs = mergeVerbs([], payload?.verblist ?? []);
    setStat('verbs', verbs);
    syncVerbTabs(verbs, true);
    for (const tab of getStat('permanentTabs')) {
      announceTab(tab);
    }
  },

  add_verb_list(payload: VerbEntry[]) {
    const verbs = mergeVerbs(getStat('verbs'), payload ?? []);
    setStat('verbs', verbs);
    syncVerbTabs(verbs, false);
  },

  remove_verb_list(payload: VerbEntry[]) {
    const gone = new Set<string>();
    for (const verb of payload ?? []) {
      gone.add(verb[1]);
    }
    const verbs = getStat('verbs').filter((verb) => !gone.has(verb[1]));
    setStat('verbs', verbs);
    syncVerbTabs(verbs, false);
  },

  update_stat(payload: UpdateStat) {
    const parts: StatusPart[] = [];
    for (const part of payload?.global_data ?? []) {
      if (part != null) {
        parts.push(part);
      }
    }
    if (payload?.ping_str) {
      parts.push(payload.ping_str);
    }
    for (const part of payload?.other_str ?? []) {
      if (part != null) {
        parts.push(part);
      }
    }
    setStat('status', parts);
    if (
      getStat('currentTab') === DEFAULT_TAB &&
      getStat('verbTabs').length === 0
    ) {
      Byond.command('Fix-Stat-Panel');
    }
  },

  update_stats(payload: string[]) {
    setStat('stats', payload ?? []);
  },

  add_stats_tab() {
    addPermanentTab('Stats');
  },

  remove_stats_tab() {
    removePermanentTab('Stats');
  },

  update_mc(payload: UpdateMc) {
    setStat('mc', [
      ['', 'Location:', payload?.coord_entry],
      ...(payload?.mc_data ?? []),
    ]);
  },

  add_admin_tabs(token: string) {
    setStat('hrefToken', token);
    addPermanentTab('MC', true);
    addPermanentTab('Tickets', true);
  },

  remove_admin_tabs() {
    setStat('hrefToken', null);
    removePermanentTab('MC');
    setStat('tickets', []);
    removePermanentTab('Tickets');
    setStat('sdql2', []);
    removePermanentTab('SDQL2');
  },

  remove_mc() {
    removePermanentTab('MC');
  },

  update_tickets(payload: Cell[][]) {
    setStat('tickets', payload ?? []);
    addPermanentTab('Tickets');
  },

  update_sdql2(payload: Cell[][]) {
    const rows = payload ?? [];
    setStat('sdql2', rows);
    if (rows.length > 0) {
      addPermanentTab('SDQL2');
    }
  },

  remove_sdql2() {
    setStat('sdql2', []);
    removePermanentTab('SDQL2');
  },

  create_listedturf(name: string) {
    const previous = getStat('turfName');
    turfIcons.clear();
    if (previous && previous !== name) {
      const wasOpen = getStat('currentTab') === previous;
      if (wasOpen) {
        setStat('currentTab', name);
      }
      removePermanentTab(previous);
    }
    setStat('turfName', name);
    addPermanentTab(name);
    setTab(name, true);
  },

  update_listedturf(payload: TurfEntry[]) {
    const rows: TurfEntry[] = [];
    for (const row of payload ?? []) {
      const name = row[0];
      const ref = row[1] ?? null;
      let icon = row[2] ?? null;
      if (ref) {
        if (icon) {
          turfIcons.set(ref, icon);
        } else {
          icon = turfIcons.get(ref) ?? null;
        }
      }
      rows.push([name, ref, icon]);
    }
    setStat('turf', rows);
  },

  remove_listedturf() {
    const name = getStat('turfName');
    turfIcons.clear();
    setStat('turfName', '');
    setStat('turf', []);
    if (name) {
      removePermanentTab(name);
    }
  },

  update_split_admin_tabs(status: unknown) {
    const split = status === true || status === 1;
    if (split === getStat('splitAdminTabs')) {
      return;
    }
    setStat('splitAdminTabs', split);
    syncVerbTabs(getStat('verbs'), false);
  },

  create_debug() {
    if (getStat('permanentTabs').includes(DEBUG_TAB)) {
      removePermanentTab(DEBUG_TAB);
    } else {
      addPermanentTab(DEBUG_TAB);
    }
  },

  set_theme(which: string) {
    setTheme(which);
  },
};

export function resetHandlers(): void {
  turfIcons.clear();
}
