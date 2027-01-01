import type { BooleanLike } from 'tgui-core/react';

import type { SmugglingOrder } from '../common/SmugglingOrders';
import type { MarketData } from '../Noticeboard/types';

export type VendingPack = {
  ref: string;
  name: string;
  category: string;
  qty: number;
  price: number;
  price_base: number;
  price_tariff: number;
  icon?: string;
  icon_state?: string;
  contraband: BooleanLike;
};

export type HoardEntry = {
  kind: string;
  time: string;
  text: string;
  amount: number;
  who: string;
};

export type BrassfaceData = {
  motto: string;
  budget: number;
  locked: BooleanLike;
  is_public: BooleanLike;
  is_proprietor: BooleanLike;
  can_read: BooleanLike;
  can_see_contraband: BooleanLike;
  tariff_rate_pct: number;
  tariff_paid: number;
  tariff_evaded: number;
  church_tithe_paid: number;
  dodging: BooleanLike;
  ordinance_active: BooleanLike;
  tithe_rate_pct: number;
  categories: string[];
  current_category: string;
  search: string;
  search_mode: BooleanLike;
  result_cap: number;
  total_matches: number;
  packs: VendingPack[];
  hoard_log: HoardEntry[];
  smuggler_market?: MarketData;
  smuggling_orders?: SmugglingOrder[];
  smuggling_deliveries?: number;
  smuggling_quiet_orders?: number;
  smuggling_bonus_after?: number;
  smuggling_bonus_percent?: number;
  smuggling_share_min?: number;
  smuggling_share_max?: number;
};

export type ActFn = (action: string, params?: Record<string, unknown>) => void;
