import { useState } from 'react';
import { Dropdown } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { formatRatioPct } from './common/format';
import {
  buttonRowStyle,
  CheckLine,
  ChoiceButton,
  emptyStyle,
  FormRow,
  listRowStyle,
  noteStyle,
  SealButton,
  softStyle,
} from './ContractLedger/shared';
import { issueStatusSuffix, LedgerSubTabBar } from './ContractLedgerIssued';

type RumorLogEntry = {
  title: string;
  type: string;
  region: string;
  in_hands: BooleanLike;
  day: number;
  status?: string;
  refund?: string;
};

type InnkeeperData = {
  rumor_points: number;
  rumor_refill_base: number;
  rumor_refill_per_player: number;
  rumor_active_players: number;
  rumor_costs: Record<string, number>;
  rumor_regions_by_type: Record<string, string[]>;
  rumor_destinations: string[];
  rumor_log: RumorLogEntry[];
  rumor_lucrative_mult: number;
  region_scales_by_type: Record<string, Record<string, number>>;
  proclamation_types: string[];
  proclamation_help: string;
  proclamation_threat_pct: number;
  proclamation_pay_pct: number;
};

type DispatchMode = 'board' | 'hands';
type SubTab = 'compose' | 'history';
const RECOVERY_TYPE = 'Recovery';
const DISPATCH_DEBOUNCE_MS = 500;

const pts = (n: number) => `${n}\u00A0pt${n === 1 ? '' : 's'}`;

const regionRewardFlavor = (
  regionName: string,
  mult: number | undefined,
): string | null => {
  if (typeof mult !== 'number' || mult === 1) return null;
  if (mult > 1) {
    const descriptor = mult >= 1.4 ? 'bleak' : 'dangerous';
    return `${regionName} is a ${descriptor} region. Rumors from it tend to pay ${formatRatioPct(mult - 1)} more.`;
  }
  return `${regionName} is a safe region. Rumors from it tend to pay ${formatRatioPct(1 - mult)} less.`;
};

const HistoryView = (props: { log: RumorLogEntry[] }) => {
  if (!props.log.length) {
    return <div style={emptyStyle}>No rumors whispered yet this week.</div>;
  }
  const rows = [...props.log].reverse();
  return (
    <div className="Parchment__Rows" style={{ margin: '0 -12px' }}>
      {rows.map((r, i) => (
        <div
          key={i}
          style={{ ...listRowStyle, justifyContent: 'space-between' }}
        >
          <b>{r.title}</b>
          <span style={softStyle}>
            {r.type} &middot; {r.region} &middot; day {r.day} &middot;{' '}
            {r.in_hands ? 'in hands' : 'on the Ledger'}
            {issueStatusSuffix(r.status, r.refund)}
          </span>
        </div>
      ))}
    </div>
  );
};

const ComposeView = () => {
  const { act, data } = useBackend<InnkeeperData>();

  const typeOptions = Object.keys(data.rumor_costs || {});
  const [type, setType] = useState<string>(typeOptions[0] || '');
  const [region, setRegion] = useState<string>('');
  const [destination, setDestination] = useState<string>('');
  const [mode, setMode] = useState<DispatchMode>('board');
  const [lucrative, setLucrative] = useState<boolean>(false);
  const [proclaimed, setProclaimed] = useState<boolean>(false);
  const [inflight, setInflight] = useState<boolean>(false);

  const canProclaim = (data.proclamation_types || []).includes(type);
  const useProclaimed = canProclaim && proclaimed;
  const regionsForType = data.rumor_regions_by_type?.[type] || [];
  const baseCost = data.rumor_costs?.[type] ?? 0;
  const lucrativeMult = data.rumor_lucrative_mult ?? 1.5;
  const cost = lucrative ? Math.round(baseCost * lucrativeMult) : baseCost;
  const needsDestination = type === RECOVERY_TYPE;

  const onTypeChange = (next: string) => {
    setType(next);
    const newRegions = data.rumor_regions_by_type?.[next] || [];
    if (!newRegions.includes(region)) setRegion('');
    if (next !== RECOVERY_TYPE) setDestination('');
  };

  const disabledReason = inflight
    ? 'Whispering...'
    : !type
      ? 'Pick a rumor type.'
      : !region
        ? 'Pick a region.'
        : needsDestination && !destination
          ? "Pick whose shipment it's rumored to be."
          : data.rumor_points < cost
            ? `Not enough Rumor Points (need ${cost}, have ${data.rumor_points}).`
            : undefined;

  const regionPlaceholder =
    regionsForType.length === 0
      ? 'No region will host this type'
      : '- pick a region -';
  const regionLabel = (r: string) => {
    const mult = data.region_scales_by_type?.[type]?.[r];
    return typeof mult === 'number' && mult !== 1
      ? `${r} (×${mult} reward)`
      : r;
  };
  const flavor = region
    ? regionRewardFlavor(region, data.region_scales_by_type?.[type]?.[region])
    : null;

  const dispatch = () => {
    if (disabledReason) return;
    setInflight(true);
    act('compose_rumor', {
      type,
      region,
      destination: needsDestination ? destination : null,
      in_hands: mode === 'hands' ? 1 : 0,
      lucrative: lucrative ? 1 : 0,
      proclaimed: useProclaimed ? 1 : 0,
    });
    setTimeout(() => setInflight(false), DISPATCH_DEBOUNCE_MS);
  };

  return (
    <>
      <div style={{ ...noteStyle, marginTop: 0, marginBottom: '8px' }}>
        Pick a rumor to pass to the Guild. The more trouble it brings, the more
        points it costs.
      </div>

      <FormRow label="Rumor Type">
        <Dropdown
          fluid
          selected={type}
          displayText={type ? `${type} (${pts(baseCost)})` : undefined}
          options={typeOptions.map((t) => ({
            value: t,
            displayText: `${t} (${pts(data.rumor_costs[t])})`,
          }))}
          onSelected={onTypeChange}
        />
      </FormRow>

      <FormRow label="Region">
        <Dropdown
          fluid
          disabled={regionsForType.length === 0}
          selected={region}
          displayText={region ? regionLabel(region) : regionPlaceholder}
          options={[
            { value: '', displayText: regionPlaceholder },
            ...regionsForType.map((r) => ({
              value: r,
              displayText: regionLabel(r),
            })),
          ]}
          onSelected={setRegion}
        />
        <div style={{ ...softStyle, minHeight: '1.5em' }}>{flavor}</div>
      </FormRow>

      <FormRow label="Rumored Shipment">
        <Dropdown
          fluid
          disabled={!needsDestination}
          selected={destination}
          displayText={
            needsDestination ? destination || '- pick a destination -' : '-'
          }
          options={[
            { value: '', displayText: '- pick a destination -' },
            ...(data.rumor_destinations || []),
          ]}
          onSelected={setDestination}
        />
      </FormRow>

      <FormRow label="Deliver As">
        <div style={buttonRowStyle}>
          <ChoiceButton
            active={mode === 'board'}
            onClick={() => setMode('board')}
          >
            Post on the Ledger
          </ChoiceButton>
          <ChoiceButton
            active={mode === 'hands'}
            onClick={() => setMode('hands')}
          >
            Put in my hands
          </ChoiceButton>
        </div>
      </FormRow>

      <FormRow label="Lucrative">
        <CheckLine checked={lucrative} onChange={setLucrative}>
          <div
            style={{
              display: 'grid',
              alignContent: 'center',
              minHeight: '3em',
            }}
          >
            <span>
              Spend {pts(Math.round(baseCost * lucrativeMult))} instead of{' '}
              {pts(baseCost)} for a x{lucrativeMult} reward. Your referral cut
              grows with the payout.
            </span>
          </div>
        </CheckLine>
      </FormRow>

      <FormRow label="Proclaim">
        <CheckLine
          checked={useProclaimed}
          disabled={!canProclaim}
          help={data.proclamation_help}
          onChange={setProclaimed}
        >
          +{data.proclamation_threat_pct}% threat, up to +
          {data.proclamation_pay_pct}% pay
        </CheckLine>
      </FormRow>

      <div style={{ display: 'flex', marginTop: '10px' }}>
        <SealButton
          disabled={!!disabledReason}
          title={disabledReason}
          onClick={dispatch}
        >
          Whisper Rumor ({pts(cost)}){lucrative ? ' - lucrative' : ''}
          {useProclaimed ? ' - proclaimed' : ''}
        </SealButton>
      </div>
    </>
  );
};

export const InnkeeperRumorPanel = () => {
  const { data } = useBackend<InnkeeperData>();
  const [subTab, setSubTab] = useState<SubTab>('compose');

  return (
    <div
      className="Parchment__Sheet Parchment__Card"
      style={{ width: '720px', margin: '0 auto' }}
    >
      <div
        className="Parchment__Header"
        style={{ display: 'flex', justifyContent: 'space-between' }}
      >
        <span>So I have heard&hellip;</span>
        <span>Rumor Points: {data.rumor_points}</span>
      </div>
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          gap: '12px',
          marginBottom: '8px',
        }}
      >
        <div style={{ flex: 1 }}>
          <div style={softStyle}>
            (+{data.rumor_refill_base} base, +
            {data.rumor_refill_per_player.toFixed(2)}/player &times;{' '}
            {data.rumor_active_players} ={' '}
            {(
              data.rumor_refill_base +
              data.rumor_refill_per_player * data.rumor_active_players
            ).toFixed(2)}
            /day, cap{' '}
            {Math.round(
              2 *
                (data.rumor_refill_base +
                  data.rumor_refill_per_player * data.rumor_active_players),
            )}
            )
          </div>
        </div>
        <LedgerSubTabBar
          tabs={[
            { id: 'compose', label: 'Compose' },
            {
              id: 'history',
              label: `History (${(data.rumor_log || []).length})`,
            },
          ]}
          active={subTab}
          onSelect={setSubTab}
        />
      </div>

      {subTab === 'compose' && <ComposeView />}
      {subTab === 'history' && <HistoryView log={data.rumor_log || []} />}
    </div>
  );
};
