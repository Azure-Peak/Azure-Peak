import { type ReactNode, useState } from 'react';

import { useBackend } from '../backend';
import { formatRatioPct } from './common/format';
import { issueStatusSuffix, LedgerSubTabBar } from './ContractLedgerIssued';

type DefenseLogEntry = {
  title: string;
  type: string;
  region: string;
  cost: number;
  day: number;
  status?: string;
  refund?: string;
};

type StewardData = {
  pledge_balance: number;
  pledge_refill_base: number;
  pledge_refill_per_player: number;
  pledge_active_players: number;
  pledge_available: number | boolean;
  pledge_guild_bonus: number;
  pledge_golden_active: number | boolean;
  crown_purse_balance: number;
  defense_costs: Record<string, number>;
  defense_regions_by_type: Record<string, string[]>;
  blockade_region_labels: Record<string, string>;
  region_scales_by_type: Record<string, Record<string, number>>;
  defense_log: DefenseLogEntry[];
  active_writ_regions: string[];
  bonus_pay_light_mult: number;
  bonus_pay_full_mult: number;
  directives_per_day: number;
  directives_issued_today: number;
  is_alderman_acting: number | boolean;
  pledge_only: number | boolean;
  hoard_recovery_fellowship_min: number;
  blockade_defender_min: number;
  blockade_defender_max: number;
  blockade_extra_defender_pct: number;
  blockade_extra_threat_pct: number;
  blockade_triumph_note: string;
  proclamation_types: string[];
  proclamation_help: string;
  proclamation_threat_pct: number;
  proclamation_pay_pct: number;
  proclamation_pay_mult: number;
  writ_base_pay: Record<string, Record<string, number>>;
};

type FundingSource = 'pledge' | 'crown' | 'directive';

type SubTab = 'compose' | 'history';
const BLOCKADE_TYPE = 'Blockade Defense';
const HOARD_RECOVERY_TYPE = 'Hoard Recovery';
const DISPATCH_DEBOUNCE_MS = 500;

const COMMISSION_LABELS: Record<string, string> = {
  'Blockade Defense': 'Clear Blockade',
};

const coin = (n: number) => `${n}m`;

// Turns a region's TP multiplier into a short flavor line. Returns null for baseline
// (mult=1) so the UI doesn't clutter itself with "nothing special" chrome.
const regionRewardFlavor = (
  regionName: string,
  mult: number | undefined,
): string | null => {
  if (typeof mult !== 'number' || mult === 1) return null;
  if (mult > 1) {
    const descriptor = mult >= 1.4 ? 'bleak' : 'dangerous';
    return `${regionName} is a ${descriptor} region. Contracts from it tend to pay ${formatRatioPct(mult - 1)} more.`;
  }
  return `${regionName} is a settled region. Contracts from it tend to pay ${formatRatioPct(1 - mult)} less.`;
};

const FormRow = (props: { label: string; children: ReactNode }) => (
  <div className="ContractLedger__InnkeeperFormRow">
    <label className="ContractLedger__InnkeeperLabel">{props.label}</label>
    {props.children}
  </div>
);

const BonusPayOption = (props: {
  active: boolean;
  onClick: () => void;
  label: string;
  sublabel: string;
}) => (
  <button
    type="button"
    onClick={props.onClick}
    style={{
      padding: '3px 10px',
      border: `1px solid ${props.active ? '#7a5616' : '#8a7250'}`,
      background: props.active ? 'rgba(200,170,100,0.25)' : 'transparent',
      color: props.active ? '#3a2a14' : '#6b4e2a',
      fontWeight: props.active ? 'bold' : 'normal',
      cursor: 'pointer',
      borderRadius: '2px',
      fontSize: '12px',
      display: 'flex',
      flexDirection: 'column',
      alignItems: 'center',
      minWidth: '60px',
    }}
  >
    <span>{props.label}</span>
    <span style={{ fontSize: '10px', color: '#8a7250' }}>{props.sublabel}</span>
  </button>
);

const HistoryView = (props: { log: DefenseLogEntry[] }) => {
  if (!props.log.length) {
    return (
      <div className="ContractLedger__InnkeeperEmpty">
        No contracts have been paid from the Pledge this week.
      </div>
    );
  }
  const rows = [...props.log].reverse();
  return (
    <div className="ContractLedger__InnkeeperHistory">
      {rows.map((r, i) => (
        <div key={i} className="ContractLedger__InnkeeperHistoryRow">
          <span className="ContractLedger__InnkeeperHistoryTitle">
            {r.title}
          </span>
          <span className="ContractLedger__InnkeeperHistoryMeta">
            {r.type} &middot; {r.region} &middot; day {r.day} &middot;{' '}
            {coin(r.cost)}
            {issueStatusSuffix(r.status, r.refund)}
          </span>
        </div>
      ))}
    </div>
  );
};

type DispatchMode = 'board' | 'hands';

const ModeRadio = (props: {
  value: DispatchMode;
  selected: DispatchMode;
  onChange: (v: DispatchMode) => void;
  label: string;
}) => (
  <label>
    <input
      type="radio"
      name="defenseMode"
      checked={props.selected === props.value}
      onChange={() => props.onChange(props.value)}
    />
    &nbsp;{props.label}
  </label>
);

const LevyStampRow = (props: {
  restrictedAs: string | null;
  levyExempt: boolean;
  onChange: (v: boolean) => void;
}) => (
  <FormRow label="Levy Stamp">
    <label
      style={
        props.restrictedAs
          ? { textDecoration: 'line-through', color: '#8a7250' }
          : undefined
      }
      title={
        props.restrictedAs
          ? `${props.restrictedAs}, you can't waive the levy.`
          : undefined
      }
    >
      <input
        type="checkbox"
        checked={props.levyExempt}
        disabled={!!props.restrictedAs}
        onChange={(e) => props.onChange(e.target.checked)}
      />
      &nbsp;Stamp as LEVY EXEMPT (waive Crown&apos;s Contract Levy)
    </label>
  </FormRow>
);

const ComposeView = () => {
  const { act, data } = useBackend<StewardData>();

  const typeOptions = Object.keys(data.defense_costs || {});
  const [type, setType] = useState<string>(typeOptions[0] || '');
  const [region, setRegion] = useState<string>('');
  const [mode, setMode] = useState<DispatchMode>('board');
  const [levyExempt, setLevyExempt] = useState<boolean>(false);
  // 0 = none, 1 = light (1.25x), 2 = full (1.5x). Matches COMMISSION_BONUS_PAY_* defines.
  const [bonusPayLevel, setBonusPayLevel] = useState<0 | 1 | 2>(0);
  const [funding, setFunding] = useState<FundingSource>('pledge');
  const [crownTopup, setCrownTopup] = useState<boolean>(false);
  const [proclaimed, setProclaimed] = useState<boolean>(false);
  const [inflight, setInflight] = useState<boolean>(false);

  const pledgeOnly = !!data.pledge_only;
  const restrictedAs = !pledgeOnly
    ? null
    : data.is_alderman_acting
      ? 'As Alderman'
      : 'As a Crown Official who is not the Steward, Grand Duke or Regent';
  const regionsForType = data.defense_regions_by_type?.[type] || [];
  const cost = data.defense_costs?.[type] ?? 0;
  const isBlockade = type === BLOCKADE_TYPE;
  const isHoardRecovery = type === HOARD_RECOVERY_TYPE;
  const isWrit = isBlockade || isHoardRecovery;
  const canProclaim =
    funding !== 'directive' &&
    (data.proclamation_types || []).includes(type);
  const useProclaimed = canProclaim && proclaimed;
  const regionHasActiveWrit =
    isWrit && !!region && (data.active_writ_regions || []).includes(region);
  const directivesRemaining =
    (data.directives_per_day ?? 0) - (data.directives_issued_today ?? 0);
  const pledgeAvailable = !!data.pledge_available;
  const bonusLightMult = data.bonus_pay_light_mult ?? 1.25;
  const bonusFullMult = data.bonus_pay_full_mult ?? 1.5;
  // Bonus Pay is disabled for Requests (no reward to sweeten, no coin to burn).
  const bonusPayEligible = funding !== 'directive';
  const effectiveLevel = bonusPayEligible ? bonusPayLevel : 0;
  const bonusMult =
    effectiveLevel === 2
      ? bonusFullMult
      : effectiveLevel === 1
        ? bonusLightMult
        : 1;
  const scaledCost = effectiveLevel !== 0 ? Math.round(cost * bonusMult) : cost;
  const effectiveCost = funding === 'directive' ? 0 : scaledCost;
  const pledgeShortfall =
    funding === 'pledge' && !pledgeOnly
      ? Math.max(0, scaledCost - data.pledge_balance)
      : 0;
  const topupActive = pledgeShortfall > 0 && crownTopup;
  const writBasePay =
    isWrit && region ? data.writ_base_pay?.[type]?.[region] : undefined;
  const writPay = (asProclaimed: boolean) =>
    Math.round(
      Math.round((writBasePay ?? 0) * (asProclaimed ? data.proclamation_pay_mult : 1)) *
        bonusMult,
    );
  const costLabel = topupActive
    ? `${coin(scaledCost - pledgeShortfall)} Pledge + ${coin(pledgeShortfall)} Purse`
    : coin(effectiveCost);

  // If the currently-selected funding disappears (pledge repealed, quota spent), fall back.
  if (funding === 'pledge' && !pledgeAvailable) {
    setFunding('crown');
  }
  if (funding === 'directive' && directivesRemaining <= 0) {
    setFunding(pledgeAvailable ? 'pledge' : 'crown');
  }
  // Pledge-only issuers are restricted to the Pledge - if they wandered onto another source via stale state,
  // snap them back. Server enforces this independently; the UI just keeps the state coherent.
  if (pledgeOnly && funding !== 'pledge') {
    setFunding('pledge');
  }
  if (pledgeOnly && levyExempt) {
    setLevyExempt(false);
  }

  const onTypeChange = (next: string) => {
    setType(next);
    const newRegions = data.defense_regions_by_type?.[next] || [];
    if (!newRegions.includes(region)) setRegion('');
  };

  const fundingDisabledReason =
    funding === 'pledge' && data.pledge_balance < scaledCost && !topupActive
      ? `Not enough Burgher Pledge (need ${coin(scaledCost)}, have ${coin(data.pledge_balance)}).`
      : topupActive && data.crown_purse_balance < pledgeShortfall
        ? `The Treasury can't cover the shortfall (need ${coin(pledgeShortfall)}, have ${coin(data.crown_purse_balance)}).`
        : funding === 'crown' && data.crown_purse_balance < scaledCost
        ? `The Treasury can't afford this (need ${coin(scaledCost)}, have ${coin(data.crown_purse_balance)}).`
        : funding === 'directive' && directivesRemaining <= 0
          ? "You've used all of today's Requests."
          : undefined;

  const disabledReason = inflight
    ? 'Drafting...'
    : !type
      ? 'Pick a contract type.'
      : !region
        ? isBlockade
          ? 'No blockade to clear.'
          : isHoardRecovery
            ? 'No hoard is large enough.'
            : 'Pick a region.'
        : isWrit && regionHasActiveWrit
          ? 'A scroll is already in circulation for this region.'
          : fundingDisabledReason;

  const dispatch = () => {
    if (disabledReason) return;
    setInflight(true);
    const isDirective = funding === 'directive';
    act('commission_defense', {
      type,
      region,
      // Blockade, hoard recovery, and directive writs are always bearer-bond; ignore the mode control.
      in_hands: isWrit || isDirective ? 1 : mode === 'hands' ? 1 : 0,
      // Directives skip the levy-exempt stamp (no reward to exempt).
      levy_exempt: isDirective ? 0 : levyExempt ? 1 : 0,
      // Bonus Pay forced off for Requests (directive) server-side as well.
      bonus_pay_level: effectiveLevel,
      funding,
      crown_topup: topupActive ? 1 : 0,
      proclaimed: useProclaimed ? 1 : 0,
    });
    setTimeout(() => setInflight(false), DISPATCH_DEBOUNCE_MS);
  };

  return (
    <>
      <div className="ContractLedger__InnkeeperFlavor">
        Commission adventurers against the Realm's enemies.
      </div>
      {restrictedAs && (
        <div
          className="ContractLedger__InnkeeperFlavor"
          style={{ color: '#7a5616', fontWeight: 'bold' }}
        >
          {restrictedAs}, you can only pay from the Burgher Pledge.
        </div>
      )}

      <FormRow label="Contract Type">
        <select
          className="ContractLedger__InnkeeperSelect"
          value={type}
          onChange={(e) => onTypeChange(e.target.value)}
        >
          {typeOptions.map((t) => (
            <option key={t} value={t}>
              {COMMISSION_LABELS[t] || t} ({coin(data.defense_costs[t])})
            </option>
          ))}
        </select>
      </FormRow>

      <FormRow
        label={
          isBlockade ? 'Blockaded Region' : isHoardRecovery ? 'Hoard Region' : 'Region'
        }
      >
        <select
          className="ContractLedger__InnkeeperSelect"
          value={region}
          onChange={(e) => setRegion(e.target.value)}
          disabled={regionsForType.length === 0}
        >
          <option value="">
            {regionsForType.length === 0
              ? isBlockade
                ? 'No blockades are active.'
                : isHoardRecovery
                  ? 'No hoard is large enough.'
                  : 'No region will host this type'
              : isBlockade
                ? '- pick a blockade -'
                : '- pick a region -'}
          </option>
          {regionsForType.map((r) => {
            const mult = data.region_scales_by_type?.[type]?.[r];
            // Only annotate non-writ regions - blockade rows route through economic
            // regions, which don't carry a TP multiplier, and writ rewards are flat.
            const suffix =
              !isWrit && typeof mult === 'number' && mult !== 1
                ? ` (×${mult} reward)`
                : '';
            const label = isBlockade
              ? data.blockade_region_labels?.[r] || r
              : r;
            return (
              <option key={r} value={r}>
                {label}
                {suffix}
              </option>
            );
          })}
        </select>
      </FormRow>

      {!isWrit &&
        region &&
        (() => {
          const flavor = regionRewardFlavor(
            region,
            data.region_scales_by_type?.[type]?.[region],
          );
          if (!flavor) return null;
          return (
            <div
              style={{
                fontSize: '12px',
                color: '#6b4e2a',
                padding: '2px 0 6px 0',
                marginLeft: '6px',
              }}
            >
              {flavor}
            </div>
          );
        })()}

      <FormRow label="Fund">
        <div className="ContractLedger__InnkeeperModeRow">
          <label>
            <input
              type="radio"
              name="fundingSource"
              checked={funding === 'pledge'}
              disabled={!pledgeAvailable}
              onChange={() => setFunding('pledge')}
            />
            &nbsp;Burgher Pledge ({coin(data.pledge_balance)})
          </label>
          <label
            style={
              restrictedAs
                ? { textDecoration: 'line-through', color: '#8a7250' }
                : undefined
            }
            title={
              restrictedAs
                ? `${restrictedAs}, you can't pay from the Treasury.`
                : undefined
            }
          >
            <input
              type="radio"
              name="fundingSource"
              checked={funding === 'crown'}
              disabled={pledgeOnly}
              onChange={() => setFunding('crown')}
            />
            &nbsp;Treasury ({coin(data.crown_purse_balance)})
          </label>
          <label
            style={
              restrictedAs
                ? { textDecoration: 'line-through', color: '#8a7250' }
                : undefined
            }
            title={
              restrictedAs
                ? `${restrictedAs}, you can't issue Requests.`
                : undefined
            }
          >
            <input
              type="radio"
              name="fundingSource"
              checked={funding === 'directive'}
              disabled={pledgeOnly || directivesRemaining <= 0}
              onChange={() => setFunding('directive')}
            />
            &nbsp;Request ({directivesRemaining}/{data.directives_per_day ?? 0}{' '}
            left)
          </label>
        </div>
      </FormRow>

      {pledgeShortfall > 0 && (
        <FormRow label="Shortfall">
          <label>
            <input
              type="checkbox"
              checked={crownTopup}
              onChange={(e) => setCrownTopup(e.target.checked)}
            />
            &nbsp;Cover the {coin(pledgeShortfall)} shortfall from the
            Treasury ({coin(data.crown_purse_balance)})
          </label>
        </FormRow>
      )}

      {funding === 'directive' && (
        <div className="ContractLedger__InnkeeperFlavor">
          A Request asks someone to do the work out of duty. No coin changes
          hands. The scroll goes to your hand for you to give to whoever will take
          it on.
        </div>
      )}

      {bonusPayEligible && (
        <FormRow label="Bonus Pay">
          <div style={{ display: 'flex', gap: '6px', flexWrap: 'wrap' }}>
            <BonusPayOption
              active={bonusPayLevel === 0}
              onClick={() => setBonusPayLevel(0)}
              label="None"
              sublabel="x1.0"
            />
            <BonusPayOption
              active={bonusPayLevel === 1}
              onClick={() => setBonusPayLevel(1)}
              label="Light"
              sublabel={`x${bonusLightMult}`}
            />
            <BonusPayOption
              active={bonusPayLevel === 2}
              onClick={() => setBonusPayLevel(2)}
              label="Full"
              sublabel={`x${bonusFullMult}`}
            />
          </div>
        </FormRow>
      )}

      {canProclaim && (
        <FormRow label="Proclaim">
          <label>
            <input
              type="checkbox"
              checked={proclaimed}
              onChange={(e) => setProclaimed(e.target.checked)}
            />
            &nbsp;+{data.proclamation_threat_pct}% threat, up to +
            {data.proclamation_pay_pct}% pay{' '}
            <span
              title={data.proclamation_help}
              style={{ cursor: 'help', fontWeight: 'bold' }}
            >
              (?)
            </span>
          </label>
        </FormRow>
      )}

      {typeof writBasePay === 'number' && funding !== 'directive' && (
        <FormRow label="Reward">
          <span>
            {coin(writPay(useProclaimed))}
            {canProclaim && !useProclaimed
              ? ` (${coin(writPay(true))} if Proclaimed)`
              : ''}
          </span>
        </FormRow>
      )}

      {!isWrit && funding !== 'directive' && (
        <FormRow label="Deliver As">
          <div className="ContractLedger__InnkeeperModeRow">
            <ModeRadio
              value="board"
              selected={mode}
              onChange={setMode}
              label="Post on the Ledger"
            />
            <ModeRadio
              value="hands"
              selected={mode}
              onChange={setMode}
              label="Put in my hands"
            />
          </div>
        </FormRow>
      )}

      {funding !== 'directive' && (
        <LevyStampRow
          restrictedAs={restrictedAs}
          levyExempt={levyExempt}
          onChange={setLevyExempt}
        />
      )}
      {isBlockade && funding !== 'directive' && (
        <div className="ContractLedger__InnkeeperFlavor">
          Blockade scrolls always go to your hand. Pin one to the Ledger and it
          needs a fellowship of {data.hoard_recovery_fellowship_min} to sign.
          You can also give it to a fellowship you trust.
        </div>
      )}
      {isBlockade && (
        <div className="ContractLedger__InnkeeperFlavor">
          {data.blockade_triumph_note}
        </div>
      )}

      {isHoardRecovery && funding !== 'directive' && (
        <div className="ContractLedger__InnkeeperFlavor">
          Hoard recovery scrolls always go to your hand and work like blockade
          scrolls: pin one to the Ledger and it needs a fellowship of{' '}
          {data.hoard_recovery_fellowship_min} to sign. You can also give it to
          a fellowship you trust. On top of the usual blockade reward, the
          fellowship splits the region&apos;s brigand hoard. The hoard is taxed as
          Recovered Spoils. The scroll doesn&apos;t block any trade route.
        </div>
      )}

      {regionHasActiveWrit && (
        <div className="ContractLedger__InnkeeperFlavor">
          A scroll is already in circulation for {region}. It can be withdrawn
          from Your Postings.
        </div>
      )}

      <div className="ContractLedger__InnkeeperFormFooter">
        <button
          type="button"
          className="ContractLedger__SignButton"
          disabled={!!disabledReason}
          title={disabledReason}
          onClick={dispatch}
        >
          {funding === 'directive'
            ? 'Submit Request'
            : isWrit
              ? `Print Scroll (${costLabel})`
              : `Commission (${costLabel})`}
        </button>
      </div>
    </>
  );
};

export const StewardDefensePanel = () => {
  const { data } = useBackend<StewardData>();
  const [subTab, setSubTab] = useState<SubTab>('compose');

  const guildBonus = data.pledge_guild_bonus || 0;
  const baseDailyRefill =
    data.pledge_refill_base +
    data.pledge_refill_per_player * data.pledge_active_players;
  const dailyRefill = baseDailyRefill + guildBonus;

  return (
    <div className="ContractLedger__Innkeeper">
      <div className="ContractLedger__InnkeeperHeader">
        <div className="ContractLedger__InnkeeperTitle">
          By the Pledge of the Burghers&hellip;
        </div>
        <div className="ContractLedger__InnkeeperBalance">
          Burgher Pledge:&nbsp;<b>{coin(data.pledge_balance)}</b>
          <span className="ContractLedger__InnkeeperBalanceFormula">
            {' '}
            (+{coin(data.pledge_refill_base)} base, +
            {coin(data.pledge_refill_per_player)}/player &times;{' '}
            {data.pledge_active_players}
            {guildBonus > 0
              ? `, +${coin(guildBonus)} Guild of Arms tribute`
              : ''}{' '}
            = {coin(dailyRefill)}/day, cap {coin(2 * dailyRefill)})
          </span>
        </div>
        {!data.pledge_golden_active && (
          <div
            className="ContractLedger__InnkeeperBalanceFormula"
            style={{ color: '#c84' }}
          >
            The Golden Bull is suspended. The Pledge won&apos;t refill.
          </div>
        )}
      </div>

      <LedgerSubTabBar
        tabs={[
          { id: 'compose', label: 'Commission' },
          {
            id: 'history',
            label: `History (${(data.defense_log || []).length})`,
          },
        ]}
        active={subTab}
        onSelect={setSubTab}
      />

      {subTab === 'compose' && <ComposeView />}
      {subTab === 'history' && <HistoryView log={data.defense_log || []} />}
    </div>
  );
};
