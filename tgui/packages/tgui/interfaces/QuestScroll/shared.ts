import type { CSSProperties } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import { SERIF } from '../common/parchment';

export type QuestScrollData = {
  empty?: BooleanLike;
  title?: string;
  realm_name?: string;
  ruler_title?: string;
  issued_by?: string;
  issued_to?: string;
  issued_on?: string | null;
  objective?: string;
  named_target?: string | null;
  band_leader?: string | null;
  faction_category?: string | null;
  faction_group_word?: string | null;
  faction_name_singular?: string | null;
  faction_name_plural?: string | null;
  faction_progress_noun?: string | null;
  faction_patron?: string | null;
  crimes?: string[];
  sacral_invoked?: BooleanLike;
  oath_breach?: BooleanLike;
  condemnation?: string;
  writ_type?: string;
  circumstance?: string;
  pickup_region?: string | null;
  target_region?: string | null;
  delivery_destination?: string | null;
  delivery_item?: string | null;
  fetch_item?: string | null;
  fetch_item_plural?: string | null;
  fetch_count?: number;
  recovery_shipment?: string | null;
  reward?: number;
  fellowship_size?: number;
  fellowship_extras?: number;
  fellowship_missing?: number;
  fellowship_split?: BooleanLike;
  fellowship_threat_pct?: number;
  fellowship_reward_pct?: number;
  can_refresh_roster?: BooleanLike;
  proclaimed?: BooleanLike;
  proclamation_threat_pct?: number;
  levy_rate?: number;
  guild_cut_rate?: number;
  progress_required?: number;
  progress_current?: number;
  compass_direction?: string;
  z_hint?: string;
  complete?: BooleanLike;
  levy_exempt?: BooleanLike;
  shows_commission_seal?: BooleanLike;
  is_towner?: BooleanLike;
  towner_intro?: string;
  towner_seal_note?: string;
  blockade_timer_label?: string;
  blockade_timer_seconds?: number;
  blockade_armed?: BooleanLike;
  blockade_can_call_wave?: BooleanLike;
  blockade_final_offer?: BooleanLike;
  blockade_greater_blocker?: string | null;
  blockade_large_party?: BooleanLike;
  blockade_second_artifact_chance?: number;
  armed?: BooleanLike;
  arrival_scan_range?: number;
  blockade_failed?: BooleanLike;
  blockade_triumph_note?: string;
  hunt_timer_label?: string;
  hunt_timer_seconds?: number;
};

export const FACTION_CAT_HUMANOID = 'humanoid';
export const FACTION_CAT_BEAST = 'beast';
export const FACTION_CAT_BOG_DESERTER = 'bog_deserter';
export const FACTION_CAT_GRONN = 'gronn';
export const FACTION_CAT_GOBLINOID = 'goblinoid';
export const FACTION_CAT_DROW = 'drow';
export const FACTION_CAT_UNDEAD = 'undead';

export const CONDEMNATION_CAPUT_LUPINUM = 'caput_lupinum';
export const CONDEMNATION_UTLAGATUS = 'utlagatus';
export const CONDEMNATION_VOLKOMIR = 'volkomir';

export const WRIT_TYPE_RECOVERY = 'recovery';
export const WRIT_TYPE_CARRIAGE = 'carriage';
export const WRIT_TYPE_TOWNER = 'towner';
export const WRIT_TYPE_PURGE = 'purge';

export const formatMinSec = (totalSeconds: number) => {
  if (totalSeconds <= 0) return '0:00';
  const minutes = Math.floor(totalSeconds / 60);
  const seconds = totalSeconds % 60;
  return `${minutes}:${seconds.toString().padStart(2, '0')}`;
};

export const capitalize = (s: string) =>
  s.length > 0 ? s.charAt(0).toUpperCase() + s.slice(1) : s;

export const parchment: CSSProperties = {
  color: 'var(--p-ink)',
  fontFamily: SERIF,
  padding: '24px 28px',
  minHeight: '100%',
  boxSizing: 'border-box',
  lineHeight: '1.55em',
};

export const writBody: CSSProperties = {
  fontSize: '0.97em',
};

export const writParagraph: CSSProperties = {
  marginBottom: '12px',
};

export const indictmentList: CSSProperties = {
  listStyle: 'none',
  padding: 0,
  margin: '4px 0 12px 18px',
};

export const indictmentItem: CSSProperties = {
  marginBottom: '2px',
  textIndent: '-12px',
  paddingLeft: '12px',
};

export const sacralPlea: CSSProperties = {
  fontStyle: 'italic',
  marginBottom: '12px',
  color: 'var(--p-ink-soft)',
};

export const caputLupinum: CSSProperties = {
  fontWeight: 'bold',
};

export const sealLine: CSSProperties = {
  fontStyle: 'italic',
  fontSize: '0.92em',
  color: 'var(--p-ink-soft)',
  marginTop: '14px',
  marginBottom: '8px',
};

export const divider: CSSProperties = {
  border: 'none',
  borderTop: '1px solid var(--p-ink-faint)',
  margin: '14px 0',
};

export const marginalia: CSSProperties = {
  background: 'var(--p-card-bg)',
  border: '1px solid var(--p-ink-faint)',
  borderRadius: '2px',
  padding: '8px 12px',
  marginTop: '12px',
  fontSize: '0.92em',
};

export const marginaliaLine: CSSProperties = {
  marginBottom: '4px',
};

export const marginaliaLabel: CSSProperties = {
  fontStyle: 'italic',
  color: 'var(--p-ink-soft)',
  marginRight: '6px',
};

export const completionStamp: CSSProperties = {
  textAlign: 'center',
  fontWeight: 'bold',
  color: 'var(--p-seal-green)',
  fontSize: '1.08em',
  marginTop: '14px',
};

export const failedStamp: CSSProperties = {
  textAlign: 'center',
  fontWeight: 'bold',
  color: 'var(--p-seal-red)',
  fontSize: '1.08em',
  marginTop: '14px',
};

export const bountyHeader: CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'baseline',
  justifyContent: 'center',
  gap: '6px',
  background: 'var(--p-card-bg)',
  border: '1px solid var(--p-ink-faint)',
  borderRadius: '2px',
  padding: '6px 12px',
  marginBottom: '16px',
  fontSize: '0.95em',
};

export const netReward = (
  reward: number,
  levyRate: number,
  levyExempt: boolean,
  guildCutRate: number,
) => {
  const effectiveLevy = !levyExempt && levyRate > 0 ? levyRate : 0;
  return Math.round(reward * (1 - effectiveLevy - guildCutRate));
};

export const titleHint: CSSProperties = {
  fontSize: '0.78em',
  textAlign: 'center',
  color: 'var(--p-ink-soft)',
  marginBottom: '18px',
};
