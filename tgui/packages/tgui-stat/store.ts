import { useSyncExternalStore } from 'react';
import type {
  Cell,
  StatusPart,
  TabsStyle,
  TurfEntry,
  VerbEntry,
} from './types';

export const DEFAULT_TAB = 'Round Info';
export const DEBUG_TAB = 'Debug Stat Panel';

export type StatState = {
  permanentTabs: string[];
  verbTabs: string[];
  currentTab: string;
  status: StatusPart[];
  stats: string[];
  mc: Cell[][];
  verbs: VerbEntry[];
  verbSearch: string;
  verbSearchTab: string;
  tickets: Cell[][];
  sdql2: Cell[][];
  turfName: string;
  turf: TurfEntry[];
  hrefToken: string | null;
  splitAdminTabs: boolean;
  tabsStyle: TabsStyle;
};

type Key = keyof StatState;

function createInitialState(): StatState {
  return {
    permanentTabs: [DEFAULT_TAB],
    verbTabs: [],
    currentTab: DEFAULT_TAB,
    status: ['Loading...'],
    stats: [],
    mc: [['Loading...']],
    verbs: [],
    verbSearch: '',
    verbSearchTab: '',
    tickets: [],
    sdql2: [],
    turfName: '',
    turf: [],
    hrefToken: null,
    splitAdminTabs: false,
    tabsStyle: null,
  };
}

let state = createInitialState();
const listeners = new Map<Key, Set<() => void>>();
const subscribers = new Map<Key, (callback: () => void) => () => void>();

function notify(key: Key): void {
  const subs = listeners.get(key);
  if (!subs) {
    return;
  }
  for (const sub of Array.from(subs)) {
    sub();
  }
}

function subscriberFor(key: Key): (callback: () => void) => () => void {
  let subscriber = subscribers.get(key);
  if (!subscriber) {
    subscriber = (callback) => {
      let subs = listeners.get(key);
      if (!subs) {
        subs = new Set();
        listeners.set(key, subs);
      }
      subs.add(callback);
      return () => {
        subs.delete(callback);
      };
    };
    subscribers.set(key, subscriber);
  }
  return subscriber;
}

export function getStat<K extends Key>(key: K): StatState[K] {
  return state[key];
}

export function setStat<K extends Key>(key: K, value: StatState[K]): void {
  if (Object.is(state[key], value)) {
    return;
  }
  state[key] = value;
  notify(key);
}

export function useStat<K extends Key>(key: K): StatState[K] {
  return useSyncExternalStore(subscriberFor(key), () => state[key]);
}

export function resetStat(): void {
  state = createInitialState();
  for (const key of listeners.keys()) {
    notify(key);
  }
}
