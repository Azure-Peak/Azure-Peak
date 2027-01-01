import { DEFAULT_TAB, getStat, setStat } from './store';
import { sameList, tabOfCategory } from './tabs';
import type { VerbEntry } from './types';

export function announceTab(tab: string): void {
  Byond.sendMessage('Send-Tabs', { tab });
}

export function retractTab(tab: string): void {
  Byond.sendMessage('Remove-Tabs', { tab });
}

export function setTab(tab: string, force = false): void {
  if (!force && tab === getStat('currentTab')) {
    return;
  }
  setStat('currentTab', tab);
  if (getStat('verbTabs').includes(tab) && tab !== getStat('verbSearchTab')) {
    setStat('verbSearch', '');
    setStat('verbSearchTab', tab);
  }
  Byond.sendMessage('Set-Tab', { tab });
  Byond.winset(Byond.windowId, { 'is-visible': true });
}

export function addPermanentTab(name: string, reannounce = false): void {
  const tabs = getStat('permanentTabs');
  if (!tabs.includes(name)) {
    setStat('permanentTabs', [...tabs, name]);
    announceTab(name);
    return;
  }
  if (reannounce) {
    announceTab(name);
  }
}

export function removePermanentTab(name: string): void {
  const tabs = getStat('permanentTabs');
  if (tabs.includes(name)) {
    setStat(
      'permanentTabs',
      tabs.filter((tab) => tab !== name),
    );
    retractTab(name);
  }
  if (getStat('currentTab') === name && !getStat('verbTabs').includes(name)) {
    setTab(DEFAULT_TAB);
  }
}

export function syncVerbTabs(verbs: VerbEntry[], announceAll: boolean): void {
  const split = getStat('splitAdminTabs');
  const found = new Set<string>();
  for (const verb of verbs) {
    const tab = tabOfCategory(verb[0], split);
    if (tab.trim() !== '') {
      found.add(tab);
    }
  }
  const next = Array.from(found).sort();
  const prev = getStat('verbTabs');
  const permanent = getStat('permanentTabs');
  for (const tab of next) {
    if (announceAll || !prev.includes(tab)) {
      announceTab(tab);
    }
  }
  for (const tab of prev) {
    if (!next.includes(tab) && !permanent.includes(tab)) {
      retractTab(tab);
    }
  }
  if (!sameList(prev, next)) {
    setStat('verbTabs', next);
  }
  const current = getStat('currentTab');
  if (
    prev.includes(current) &&
    !next.includes(current) &&
    !permanent.includes(current)
  ) {
    setTab(DEFAULT_TAB);
  }
}

export function requestVerbs(): void {
  Byond.sendMessage('Update-Verbs');
}
