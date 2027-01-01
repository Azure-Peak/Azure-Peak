import { type CSSProperties, type ReactNode, useState } from 'react';
import { Button, Icon } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { formatMammon, formatRatioPct } from './common/format';
import {
  badgeStyle,
  FONT_BODY,
  INK,
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  PETITION_PURPLE,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  subTabStyle,
  tabBarStyle,
  tabStyle,
  tintedInk,
} from './common/parchment';
import {
  buttonRowStyle,
  emptyStyle,
  FormRow,
  HelpIcon,
  LedgerDialog,
  listRowStyle,
  SealButton,
  softStyle,
  Stacked,
} from './ContractLedger/shared';
import { InnkeeperRumorPanel } from './ContractLedgerInnkeeper';
import {
  type IssuedContract,
  IssuedContractsView,
} from './ContractLedgerIssued';
import { StewardDefensePanel } from './ContractLedgerSteward';
import { TownerPostingPanel } from './ContractLedgerTowner';

type SizeRow = {
  size: number;
  threat_pct: number;
  reward: number;
  short: BooleanLike;
};

type SizeTableData = {
  reward: number[];
  threat_pct: number[];
};

const toSizeRows = (table: SizeTableData, requiredSize: number): SizeRow[] =>
  table.reward.map((reward, i) => ({
    size: i + 1,
    threat_pct: table.threat_pct[i],
    reward,
    short: i + 1 < requiredSize,
  }));

const SizeTable = (props: {
  rows: SizeRow[];
  mySize: number;
  levyRate: number;
  guildRate: number;
  scanRange: number;
  capPct: number;
}) => {
  const { rows, mySize, levyRate, guildRate, scanRange, capPct } = props;
  const cell = { padding: '1px 6px', textAlign: 'right' } as const;
  return (
    <div>
      <table style={{ borderCollapse: 'collapse' }}>
        <thead>
          <tr>
            <th style={cell}>Size</th>
            <th style={cell}>Foes</th>
            <th style={cell}>Pay</th>
            <th style={cell}>Each</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((r) => {
            const net =
              r.reward -
              Math.round(r.reward * levyRate) -
              Math.round(r.reward * guildRate);
            return (
              <tr
                key={r.size}
                style={{
                  fontWeight: r.size === mySize ? 'bold' : undefined,
                  color: r.short ? SEAL_RED : undefined,
                }}
              >
                <td style={cell}>
                  {r.size}
                  {r.short ? ' (short)' : ''}
                  {r.size === mySize ? ' ◀' : ''}
                </td>
                <td style={cell}>{r.threat_pct}%</td>
                <td style={cell}>{r.reward}</td>
                <td style={cell}>{Math.floor(net / r.size)}</td>
              </tr>
            );
          })}
        </tbody>
      </table>
      <div style={{ marginTop: '4px', maxWidth: '260px' }}>
        {`Estimates from this contract's rolled threat. Foes are relative to the listed threat. Members count only if within ${scanRange} tiles of the contract when it starts. Pay from extra members stops at +${capPct}%, but foes keep scaling and still count. This assumes an even split after cut.`}
      </div>
    </div>
  );
};

type FoeOption = {
  key: string;
  label: string;
  title?: string;
  objective?: string;
  proclaimed_objective?: string | null;
};

type Contract = {
  ref: string;
  title: string;
  type: string;
  difficulty: string;
  reward: number;
  projected_reward: number;
  fellowship_reward_rate: number;
  solo_pay_share: number | null;
  size_table: SizeTableData | null;
  proclaimed_size_table: SizeTableData | null;
  deposit: number;
  area: string;
  region: string;
  objective: string;
  explanation: { title: string; text: string }[] | null;
  threat_bands: number;
  levy_exempt: BooleanLike;
  guild_cut_rate: number;
  is_rumor: BooleanLike;
  shows_commission_seal: BooleanLike;
  is_towner: BooleanLike;
  claim_barred: BooleanLike;
  solo_limited: BooleanLike;
  is_standing: BooleanLike;
  required_fellowship_size: number;
  lapse_minutes: number | null;
  can_proclaim: BooleanLike;
  proclaim_label: string;
  proclaim_help: string;
  proclaimed: BooleanLike;
  proclaimed_reward: number | null;
  proclaimed_objective: string | null;
  foes: string | null;
  foe_options: FoeOption[] | null;
  can_lieutenant_mode?: BooleanLike;
  lieutenant_mode_label?: string;
  lieutenant_mode_help?: string;
  lieutenant_mode_reward?: number | null;
  lieutenant_mode_size_table?: SizeTableData | null;
  lieutenant_mode_proclaimed_reward?: number | null;
  lieutenant_mode_proclaimed_size_table?: SizeTableData | null;
};

type ActiveContract = {
  ref: string;
  title: string;
  type: string;
  difficulty: string;
  area: string;
  region: string;
  progress_current: number;
  progress_required: number;
  complete: BooleanLike;
  proclaimed: BooleanLike;
};

type DetailsSection = { title?: string; text: string };

type LedgerDetails = { title: string; sections: DetailsSection[] };

type HoardRecoveryRegion = {
  region: string;
  hoard: number;
  danger: string;
  active: BooleanLike;
};

type ScoutBlockade = {
  gathering: BooleanLike;
  writ_out: BooleanLike;
  faction_label: string;
  region_label: string;
  days_active: number;
};

type ScoutRegion = {
  region_name: string;
  danger_level: string;
  danger_color: string;
  ic_descriptions: string[];
  blockaded: BooleanLike;
  blockades: ScoutBlockade[];
};

type ContractLedgerData = {
  is_handler: BooleanLike;
  balance: number;
  has_account: BooleanLike;
  active_count: number;
  fellows_active_count: number;
  active_max: number;
  active_max_base: number;
  active_fellowship_bonus: number;
  townie_gate_remaining: number;
  townie_gate_minutes: number;
  fellowship_bonus_first: number;
  fellowship_bonus_per_member: number;
  townie_contract_gate_exempt_jobs: string[];
  quest_claim_barred_jobs: string[];
  quest_claim_towner_jobs: string[];
  quest_claim_lowpop_jobs: string[];
  quest_claim_lowpop_active: BooleanLike;
  proclamation_help: string;
  take_cooldown_remaining: number;
  user_fellowship_size: number;
  user_is_fellowship_leader: BooleanLike;
  fellowship_member_locked: BooleanLike;
  claim_barred: BooleanLike;
  claim_barred_reason: string;
  claim_lowpop_lifted: BooleanLike;
  solo_limit_applies: BooleanLike;
  solo_limit_ready: BooleanLike;
  solo_limit_reason: string;
  solo_limit_minutes: number;
  quest_claim_solo_jobs: string[];
  arrival_scan_range: number;
  fellowship_reward_cap_pct: number;
  pool: Contract[];
  active: ActiveContract[];
  issued: IssuedContract[];
  issuer_cancel_window_minutes: number;
  refund_on_not_taken_pct: number;
  refund_on_failure_pct: number;
  regions: string[];
  hoard_recovery_regions: HoardRecoveryRegion[];
  hoard_recovery_pledge: number;
  hoard_recovery_fellowship_min: number;
  hoard_recovery_hoard_min: number;
  can_ask_purge?: BooleanLike;
  purge_cooldown_remaining?: number;
  ghost_count?: number;
  purge_cost: number;
  purge_details?: DetailsSection[] | null;
  scout_regions: ScoutRegion[];
  spoils_tax_rate: number;
  tax_rate: number;
  can_proxy_turnin: BooleanLike;
  can_admin_complete?: BooleanLike;
  dynamic_role: string | null;
  dynamic_roles?: string[];
  rumor_points?: number;
  rumor_costs?: Record<string, number>;
  rumor_regions_by_type?: Record<string, string[]>;
  rumor_destinations?: string[];
};

const ALL_REGIONS = 'All';
const ALL_DIFFICULTIES = 'All';
const STANDING_FILTER = 'Standing';
const DIFFICULTIES = [
  'Easy',
  'Medium',
  'Hard',
  'Incursion',
  'Notorious',
  'Infamous',
];
const FILTER_BUTTONS = [ALL_DIFFICULTIES, STANDING_FILTER, ...DIFFICULTIES];

type LedgerMode =
  | { kind: 'contracts' }
  | { kind: 'scouts' }
  | { kind: 'special' }
  | { kind: 'dynamic'; role: string };

type StripTab = 'contracts' | 'postings';

const DYNAMIC_TAB_LABELS: Record<string, string> = {
  innkeeper: 'Rumors',
  steward: 'Commissions',
  towner: 'Postings',
};

const renderDynamicPanel = (role: string) => {
  switch (role) {
    case 'innkeeper':
      return <InnkeeperRumorPanel />;
    case 'steward':
      return <StewardDefensePanel />;
    case 'towner':
      return <TownerPostingPanel />;
    default:
      return null;
  }
};

const PIN_DIFFICULTIES = DIFFICULTIES.map((d) => d.toLowerCase());

const difficultyPinClass = (difficulty: string) => {
  const key = difficulty.toLowerCase();
  return classes([
    'ContractLedger__Pin',
    PIN_DIFFICULTIES.includes(key) && `ContractLedger__Pin--${key}`,
  ]);
};

const contractGridStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'repeat(4, minmax(0, 1fr))',
  gap: '12px 10px',
};

const CardRow = (props: {
  label: ReactNode;
  help?: ReactNode;
  color?: string;
  bold?: boolean;
  children: ReactNode;
}) => (
  <div className="Parchment__Field" style={{ gap: '8px', padding: '2px 12px' }}>
    <span style={{ flexShrink: 0, color: SEAL_AMBER }}>
      {props.label}
      {!!props.help && <HelpIcon content={props.help} />}
    </span>
    <span
      style={{
        flex: 1,
        minWidth: 0,
        textAlign: 'right',
        overflowWrap: 'break-word',
        color: props.color,
        fontWeight: props.bold ? 'bold' : undefined,
      }}
    >
      {props.children}
    </span>
  </div>
);

const SwitchValue = (props: {
  on: boolean;
  rewardIfOn?: number | null;
  onToggle: () => void;
}) => (
  <>
    <Button.Checkbox
      compact
      m={0}
      checked={props.on}
      onClick={props.onToggle}
    />
    {props.rewardIfOn != null && (
      <span
        style={{
          ...softStyle,
          marginLeft: '0.4em',
          visibility: props.on ? 'hidden' : 'visible',
        }}
      >
        ({props.rewardIfOn} if on)
      </span>
    )}
  </>
);

export const ContractLedger = () => {
  const { data } = useBackend<ContractLedgerData>();
  const [mode, setMode] = useState<LedgerMode>({ kind: 'contracts' });
  const [details, setDetails] = useState<LedgerDetails | null>(null);
  const [activeRegion, setActiveRegion] = useState<string>(ALL_REGIONS);
  const [activeDifficulty, setActiveDifficulty] =
    useState<string>(ALL_DIFFICULTIES);

  const dynamicRoles =
    data.dynamic_roles && data.dynamic_roles.length > 0
      ? data.dynamic_roles
      : data.dynamic_role
        ? [data.dynamic_role]
        : [];
  const showingDynamic = mode.kind === 'dynamic';
  const showingContracts = mode.kind === 'contracts';
  const activeDynamicRole = mode.kind === 'dynamic' ? mode.role : null;
  const hasSpecial =
    (data.hoard_recovery_regions || []).length > 0 || !!data.can_ask_purge;

  const matchesRegion = (c: Contract) =>
    activeRegion === ALL_REGIONS || c.region === activeRegion;
  const matchesDifficulty = (c: Contract) => {
    if (activeDifficulty === ALL_DIFFICULTIES) return true;
    if (activeDifficulty === STANDING_FILTER) return !!c.is_standing;
    return c.difficulty === activeDifficulty;
  };

  const filtered = data.pool
    .filter((c) => matchesRegion(c) && matchesDifficulty(c))
    .sort((a, b) => {
      const sa = a.is_standing ? 0 : 1;
      const sb = b.is_standing ? 0 : 1;
      return sa - sb;
    });

  const regionTabs = [ALL_REGIONS, ...(data.regions || [])];

  const modeTab = (
    key: string,
    label: string,
    active: boolean,
    next: LedgerMode,
    color?: string,
  ) => (
    <div
      key={key}
      style={{ ...tabStyle(active), ...(color ? { color } : undefined) }}
      onClick={() => setMode(next)}
    >
      {label}
    </div>
  );

  return (
    <Window
      title="Contract Ledger"
      width={1000}
      height={760}
      theme="parchment"
      material="wood"
    >
      <Window.Content fitted>
        <ParchmentPage
          style={{
            height: '100%',
            boxSizing: 'border-box',
            padding: '12px 14px',
            gap: '8px',
          }}
        >
          <div style={{ ...tabBarStyle, flexShrink: 0, margin: 0 }}>
            {modeTab('contracts', 'Contract Ledger', showingContracts, {
              kind: 'contracts',
            })}
            {modeTab('scouts', 'Scout Reports', mode.kind === 'scouts', {
              kind: 'scouts',
            })}
            {hasSpecial &&
              modeTab(
                'special',
                'Special',
                mode.kind === 'special',
                { kind: 'special' },
                SEAL_RED,
              )}
            {dynamicRoles.map((role) =>
              modeTab(
                role,
                DYNAMIC_TAB_LABELS[role] || role,
                activeDynamicRole === role,
                { kind: 'dynamic', role },
              ),
            )}
          </div>

          {showingContracts && (
            <div
              className="Parchment__Sheet"
              style={{ flexShrink: 0, padding: '0 12px' }}
            >
              <FormRow label="Region" labelWidth={60}>
                <div style={buttonRowStyle}>
                  {regionTabs.map((region) => {
                    const count = data.pool.filter(
                      (c) => region === ALL_REGIONS || c.region === region,
                    ).length;
                    return (
                      <Button
                        key={region}
                        m={0}
                        selected={region === activeRegion}
                        onClick={() => setActiveRegion(region)}
                      >
                        {region} ({count})
                      </Button>
                    );
                  })}
                </div>
              </FormRow>
              <FormRow label="Kind" labelWidth={60}>
                <div style={buttonRowStyle}>
                  {FILTER_BUTTONS.map((diff) => {
                    const count = data.pool.filter((c) => {
                      if (!matchesRegion(c)) return false;
                      if (diff === ALL_DIFFICULTIES) return true;
                      if (diff === STANDING_FILTER) return !!c.is_standing;
                      return c.difficulty === diff;
                    }).length;
                    return (
                      <Button
                        key={diff}
                        m={0}
                        selected={diff === activeDifficulty}
                        onClick={() => setActiveDifficulty(diff)}
                      >
                        {diff} ({count})
                      </Button>
                    );
                  })}
                </div>
              </FormRow>
            </div>
          )}

          <div
            style={{
              flex: 1,
              minHeight: 0,
              overflowY: 'auto',
              scrollbarGutter: 'stable',
              padding: '8px 4px 4px 0',
            }}
          >
            {mode.kind === 'scouts' ? (
              <ScoutsPanel />
            ) : mode.kind === 'special' ? (
              <>
                <HoardRecoveryCallStrip />
                <PurgeCallStrip onShowDetails={setDetails} />
              </>
            ) : showingDynamic && activeDynamicRole ? (
              renderDynamicPanel(activeDynamicRole)
            ) : filtered.length === 0 ? (
              <div className="Parchment__Sheet" style={emptyStyle}>
                No contracts match this filter. Broaden your search or return
                later.
              </div>
            ) : (
              <div style={contractGridStyle}>
                {filtered.map((c) => (
                  <ContractCard
                    key={c.ref}
                    contract={c}
                    onShowDetails={(shown) =>
                      setDetails({
                        title: shown.title,
                        sections: shown.explanation || [],
                      })
                    }
                  />
                ))}
              </div>
            )}
          </div>

          <ActiveStrip
            active={data.active}
            activeMax={data.active_max}
            balance={data.balance}
          />
          {!!details?.sections.length && (
            <LedgerDialog
              title={details.title}
              onClose={() => setDetails(null)}
            >
              {details.sections.map((section, i) => (
                <div
                  key={section.text}
                  style={{ marginTop: i === 0 ? 0 : '8px' }}
                >
                  {!!section.title && <b>{section.title}</b>}
                  <div>{section.text}</div>
                </div>
              ))}
            </LedgerDialog>
          )}
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};

const HoardRecoveryCallStrip = () => {
  const { act, data } = useBackend<ContractLedgerData>();
  const regions = data.hoard_recovery_regions || [];
  if (regions.length === 0) return null;
  const minFellows = data.hoard_recovery_fellowship_min || 3;
  const pledge = data.hoard_recovery_pledge || 0;
  const hoardMin = data.hoard_recovery_hoard_min || 0;
  const fellowshipShort = (data.user_fellowship_size || 0) < minFellows;
  const noAccount = !data.has_account;
  const cantAfford = data.balance < pledge;
  const taxPct = formatRatioPct(data.spoils_tax_rate || 0);
  const blockReason = noAccount
    ? 'No bank account. Register with a Meister first.'
    : fellowshipShort
      ? `You need a fellowship of ${minFellows}. Yours has ${data.user_fellowship_size || 0}.`
      : cantAfford
        ? `You need ${pledge} mammon in your account for the stake.`
        : undefined;
  return (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">Hoard Recovery</div>
      <div style={{ marginBottom: '8px' }}>
        A fellowship of {minFellows} or more can put up a {pledge}m stake to
        call for a recovery scroll on any region whose brigand hoard has reached{' '}
        {hoardMin}m. It pays the usual blockade reward. The Crown taxes {taxPct}{' '}
        of the recovered hoard as Recovered Spoils.
      </div>
      <div className="Parchment__Rows" style={{ margin: '0 -12px' }}>
        {regions.map((r) => (
          <div
            key={r.region}
            style={{
              ...listRowStyle,
              justifyContent: 'space-between',
              minHeight: '22px',
            }}
          >
            <span>
              {r.region} ({r.danger}) - hoard of {r.hoard}m
            </span>
            {r.active ? (
              <i style={softStyle}>scroll already in circulation</i>
            ) : (
              <Button
                m={0}
                disabled={!!blockReason}
                tooltip={blockReason}
                onClick={() =>
                  act('request_hoard_recovery', { region: r.region })
                }
              >
                Call for Recovery
              </Button>
            )}
          </div>
        ))}
      </div>
    </div>
  );
};

const PurgeCallStrip = (props: {
  onShowDetails: (details: LedgerDetails) => void;
}) => {
  const { act, data } = useBackend<ContractLedgerData>();
  const [pveOnly, setPveOnly] = useState(false);
  if (!data.can_ask_purge) return null;
  const cost = data.purge_cost || 0;
  const cooldown = data.purge_cooldown_remaining || 0;
  const blockReason = !data.has_account
    ? 'No bank account. Register with a Meister first.'
    : cooldown > 0
      ? `Another Purge can be prepared in ${Math.ceil(cooldown / 60)}m.`
      : data.balance < cost
        ? `You need ${cost} mammon in your account.`
        : undefined;
  return (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">Purge</div>
      <div>
        For {cost}m, members of the Inquisition can ask for a location of a
        wanted heretic. The number of heretics will scale up to the amount of
        people in your fellowship and so does the challenge.
      </div>
      <div style={{ margin: '4px 0 8px' }}>
        Number of ghosts and lobby-sitter: {data.ghost_count || 0}
      </div>
      <div style={buttonRowStyle}>
        <Button
          m={0}
          icon="book-open"
          onClick={() =>
            props.onShowDetails({
              title: 'Purge',
              sections: data.purge_details || [],
            })
          }
        >
          Details
        </Button>
        <Button
          m={0}
          disabled={!!blockReason}
          tooltip={blockReason}
          onClick={() => act('request_purge', { pve_only: pveOnly ? 1 : 0 })}
        >
          Ask for a Purge
        </Button>
        <Button.Checkbox
          m={0}
          checked={pveOnly}
          tooltip="Ghosts are not offered the heretics."
          onClick={() => setPveOnly(!pveOnly)}
        >
          PVE only
        </Button.Checkbox>
      </div>
    </div>
  );
};

const ScoutsPanel = () => {
  const { data } = useBackend<ContractLedgerData>();
  const regions = data.scout_regions || [];
  if (regions.length === 0) {
    return (
      <div className="Parchment__Sheet" style={emptyStyle}>
        {/* TODO: flavor - plain placeholder, rewrite */}
        No scout reports are available.
      </div>
    );
  }
  return (
    <div className="Parchment__Sheet">
      <table className="Parchment__Table">
        <thead>
          <tr>
            <th>Region</th>
            <th>Danger</th>
            <th>Blockade</th>
            <th>Scout Report</th>
          </tr>
        </thead>
        <tbody>
          {regions.map((r) => (
            <tr key={r.region_name}>
              <td style={{ fontWeight: 'bold', whiteSpace: 'nowrap' }}>
                {r.region_name}
              </td>
              <td style={{ color: tintedInk(r.danger_color) }}>
                {r.danger_level}
              </td>
              <td>
                {r.blockaded ? (
                  r.blockades.map((b, i) => (
                    <div key={i} style={{ marginTop: i === 0 ? 0 : 6 }}>
                      <div style={{ color: SEAL_RED, fontWeight: 'bold' }}>
                        {b.faction_label || 'unknown raiders'}
                        {!b.gathering && (
                          <span
                            style={{
                              ...softStyle,
                              marginLeft: 6,
                              fontWeight: 'normal',
                            }}
                          >
                            {b.days_active}d
                          </span>
                        )}
                      </div>
                      {!!b.region_label && (
                        <div style={softStyle}>
                          {b.gathering ? 'massing on the road to' : 'blocking'}{' '}
                          {b.region_label}
                        </div>
                      )}
                      {b.gathering ? (
                        <div style={{ color: SEAL_RED }}>Strikes at dawn</div>
                      ) : (
                        <div style={{ color: SEAL_AMBER }}>
                          {b.writ_out ? 'Scroll out' : 'Awaiting scroll'}
                        </div>
                      )}
                    </div>
                  ))
                ) : (
                  <span style={softStyle}>-</span>
                )}
              </td>
              <td style={softStyle}>
                {r.ic_descriptions.length > 0
                  ? r.ic_descriptions.join('; ')
                  : 'nothing to report'}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

const ContractCard = (props: {
  contract: Contract;
  onShowDetails: (contract: Contract) => void;
}) => {
  const { act, data } = useBackend<ContractLedgerData>();
  const c = props.contract;
  const noAccount = !data.has_account;
  const claimBarred = !!c.claim_barred;
  const soloLimited = !!c.solo_limited;
  const memberLocked = !!data.fellowship_member_locked;
  const gateRemaining = data.townie_gate_remaining || 0;
  const takeCooldown = data.take_cooldown_remaining || 0;
  const fellowsHeld = data.fellows_active_count || 0;
  const atCap = data.active_count + fellowsHeld >= data.active_max;
  const cantAfford = data.balance < c.deposit;
  const fellowshipShort =
    c.required_fellowship_size > 0 &&
    (data.user_fellowship_size || 0) < c.required_fellowship_size;
  const notLeader =
    c.required_fellowship_size > 0 &&
    !fellowshipShort &&
    !data.user_is_fellowship_leader;
  const disabled =
    noAccount ||
    claimBarred ||
    memberLocked ||
    gateRemaining > 0 ||
    soloLimited ||
    takeCooldown > 0 ||
    atCap ||
    cantAfford ||
    fellowshipShort ||
    notLeader;
  const [proclaimed, setProclaimed] = useState(false);
  const [lieutenantMode, setLieutenantMode] = useState(false);
  const [foes, setFoes] = useState<string | null>(null);
  const useProclaimed = proclaimed && !!c.can_proclaim;
  const useLieutenantMode = lieutenantMode && !!c.can_lieutenant_mode;
  const lieutenantModeReward = useProclaimed
    ? c.lieutenant_mode_proclaimed_reward
    : c.lieutenant_mode_reward;
  const proclaimedReward = useLieutenantMode
    ? (c.lieutenant_mode_proclaimed_reward ?? c.proclaimed_reward)
    : c.proclaimed_reward;
  const foeOptions = c.foe_options || [];
  const pickedFoes = foeOptions.find((o) => o.key === (foes ?? c.foes));
  const cycleFoes = (step: number) => {
    const count = foeOptions.length;
    const index = pickedFoes ? foeOptions.indexOf(pickedFoes) : 0;
    setFoes(foeOptions[(index + step + count) % count].key);
  };
  const payout =
    (useLieutenantMode ? lieutenantModeReward : null) ??
    (useProclaimed
      ? (c.proclaimed_reward ?? c.reward)
      : (c.projected_reward ?? c.reward));
  const objectiveFor = (
    option: FoeOption | undefined,
    asProclaimed: boolean,
  ) =>
    asProclaimed
      ? option?.proclaimed_objective || c.proclaimed_objective || c.objective
      : option?.objective || c.objective;
  const objective = objectiveFor(pickedFoes, useProclaimed);
  const foeChoices = foeOptions.length > 0 ? foeOptions : [undefined];
  const objectives = foeChoices.flatMap((o) =>
    c.can_proclaim
      ? [objectiveFor(o, false), objectiveFor(o, true)]
      : [objectiveFor(o, false)],
  );
  const title = noAccount
    ? 'No bank account. Register with a Meister first.'
    : claimBarred
      ? data.claim_barred_reason
      : memberLocked
        ? 'Only your fellowship leader can sign contracts.'
        : gateRemaining > 0
          ? `For the first ${data.townie_gate_minutes} minutes, only certain roles can sign contracts. Everyone else can sign in ${Math.ceil(gateRemaining / 60)}m.`
          : soloLimited
            ? data.solo_limit_reason
            : takeCooldown > 0
              ? `You've signed too many contracts recently. Wait ${takeCooldown}s before signing another.`
              : atCap
                ? fellowsHeld > 0
                  ? `Your fellowship already holds ${data.active_max} contracts.`
                  : `You already hold ${data.active_max} contracts.`
                : cantAfford
                  ? `You need ${c.deposit} mammon in your account for the deposit.`
                  : fellowshipShort
                    ? `You need a fellowship of ${c.required_fellowship_size}. Yours has ${data.user_fellowship_size || 0}.`
                    : notLeader
                      ? 'Only the fellowship leader can sign this contract.'
                      : undefined;
  const stamps: { label: string; color: string }[] = [];
  if (c.is_rumor) stamps.push({ label: 'Rumored!', color: PETITION_PURPLE });
  if (c.shows_commission_seal)
    stamps.push({ label: 'Commissioned', color: SEAL_AMBER });
  if (c.levy_exempt) stamps.push({ label: 'Levy Exempt', color: SEAL_GREEN });
  const levyRate = c.levy_exempt ? 0 : data.tax_rate;
  const guildRate = c.guild_cut_rate || 0;
  const levy = Math.round(payout * levyRate);
  const guild = Math.round(payout * guildRate);
  const sizeTable =
    (useLieutenantMode &&
      (useProclaimed
        ? c.lieutenant_mode_proclaimed_size_table
        : c.lieutenant_mode_size_table)) ||
    (useProclaimed && c.proclaimed_size_table) ||
    c.size_table;
  const sizeRows = sizeTable
    ? toSizeRows(sizeTable, c.required_fellowship_size)
    : null;
  const mySize = Math.min(
    Math.max(data.user_fellowship_size || 1, 1),
    sizeRows?.length || 1,
  );
  return (
    <div
      className="Parchment__Sheet Parchment__Card"
      style={{
        position: 'relative',
        display: 'flex',
        flexDirection: 'column',
        marginBottom: 0,
      }}
    >
      <div
        className="Parchment__Header"
        style={{ marginBottom: 0, textAlign: 'center' }}
      >
        <div className={difficultyPinClass(c.difficulty)} />
        <Stacked
          items={foeChoices.map((o) => o?.title || c.title)}
          active={pickedFoes?.title || c.title}
        />
      </div>
      {stamps.length > 0 && (
        <div
          style={{
            ...buttonRowStyle,
            justifyContent: 'center',
            padding: '6px 0',
          }}
        >
          {stamps.map((s) => (
            <span
              key={s.label}
              style={{ ...badgeStyle(s.color), marginLeft: 0 }}
            >
              {s.label}
            </span>
          ))}
        </div>
      )}
      <CardRow label="Locale">{c.area || c.region || 'Unknown'}</CardRow>
      <CardRow label="Type">{c.type}</CardRow>
      <CardRow label="Difficulty">{c.difficulty}</CardRow>
      {c.required_fellowship_size > 0 && (
        <CardRow
          label="Fellowship"
          help="If fewer members show up than the contract needs, the threat and reward scales down. Contracts handed to you directly are not affected."
          color={fellowshipShort ? SEAL_RED : undefined}
          bold
        >
          {data.user_fellowship_size || 0} / {c.required_fellowship_size}
          {fellowshipShort ? ' (short)' : ''}
        </CardRow>
      )}
      <CardRow label="Reward" bold>
        {payout}
        {payout !== c.reward && (
          <span
            style={{
              ...softStyle,
              marginLeft: '0.4em',
              fontWeight: 'normal',
            }}
          >
            ({c.reward} base)
          </span>
        )}
      </CardRow>
      {foeOptions.length > 0 && (
        <CardRow label="Foes">
          <span
            style={{
              display: 'inline-flex',
              alignItems: 'center',
              gap: '4px',
              textAlign: 'center',
            }}
          >
            <Button
              compact
              m={0}
              icon="chevron-left"
              onClick={() => cycleFoes(-1)}
            />
            <Stacked
              items={foeOptions.map((o) => o.label)}
              active={pickedFoes?.label || ''}
            />
            <Button
              compact
              m={0}
              icon="chevron-right"
              onClick={() => cycleFoes(1)}
            />
          </span>
        </CardRow>
      )}
      {(!!c.can_proclaim || !!c.proclaimed) && (
        <CardRow label={c.proclaim_label} help={c.proclaim_help}>
          {c.proclaimed ? (
            'On'
          ) : (
            <SwitchValue
              on={proclaimed}
              rewardIfOn={proclaimedReward}
              onToggle={() => setProclaimed(!proclaimed)}
            />
          )}
        </CardRow>
      )}
      {!!c.can_lieutenant_mode && (
        <CardRow label={c.lieutenant_mode_label} help={c.lieutenant_mode_help}>
          <SwitchValue
            on={lieutenantMode}
            rewardIfOn={lieutenantModeReward}
            onToggle={() => setLieutenantMode(!lieutenantMode)}
          />
        </CardRow>
      )}
      {!!sizeRows && (
        <CardRow
          label="By group size"
          help={
            <SizeTable
              rows={sizeRows}
              mySize={mySize}
              levyRate={levyRate}
              guildRate={guildRate}
              scanRange={data.arrival_scan_range}
              capPct={data.fellowship_reward_cap_pct}
            />
          }
        >
          {c.solo_pay_share
            ? `Solo ${formatRatioPct(c.solo_pay_share)}. +${formatRatioPct(c.fellowship_reward_rate)} per member past two`
            : c.fellowship_reward_rate > 0
              ? `+${formatRatioPct(c.fellowship_reward_rate)} per member`
              : 'Cut if short'}
        </CardRow>
      )}
      {!c.levy_exempt && data.tax_rate > 0 && (
        <CardRow
          label={`Crown Levy (${formatRatioPct(data.tax_rate)})`}
          color={SEAL_RED}
        >
          -{levy}
        </CardRow>
      )}
      {guildRate > 0 && (
        <CardRow
          label={`Guild Cut (${formatRatioPct(guildRate)})`}
          color={SEAL_RED}
        >
          -{guild}
        </CardRow>
      )}
      {(levy > 0 || guild > 0) && (
        <CardRow label="Purse" bold>
          {payout - levy - guild}
        </CardRow>
      )}
      <CardRow label="Deposit">{c.deposit}</CardRow>
      {c.lapse_minutes !== null && (
        <CardRow label="Lapses">
          {c.lapse_minutes > 0 ? `~${c.lapse_minutes}m` : '<1m'}
        </CardRow>
      )}
      {c.threat_bands > 0 && (
        <CardRow label="Clears">
          {c.threat_bands} band{c.threat_bands === 1 ? '' : 's'} of threat
        </CardRow>
      )}
      {objective && (
        <div
          style={{
            ...softStyle,
            marginTop: '6px',
            fontStyle: 'italic',
            lineHeight: 1.35,
            textAlign: 'center',
          }}
        >
          <Stacked items={objectives.filter(Boolean)} active={objective} />
        </div>
      )}
      <div
        style={{
          display: 'flex',
          gap: '6px',
          marginTop: 'auto',
          paddingTop: '8px',
        }}
      >
        {!!c.explanation?.length && (
          <button
            type="button"
            style={{ ...inkButtonStyle(), flex: 1, padding: '4px 10px' }}
            onClick={() => props.onShowDetails(c)}
          >
            <Icon name="book-open" mr={0.5} />
            Details
          </button>
        )}
        <SealButton
          disabled={disabled}
          title={title}
          onClick={() =>
            act('sign', {
              ref: c.ref,
              proclaimed: useProclaimed ? 1 : 0,
              foes: pickedFoes?.key,
              lieutenant_mode: useLieutenantMode ? 1 : 0,
            })
          }
        >
          Sign
        </SealButton>
      </div>
    </div>
  );
};

const ActiveStrip = (props: {
  active: ActiveContract[];
  activeMax: number;
  balance: number;
}) => {
  const { act, data } = useBackend<ContractLedgerData>();
  const [tab, setTab] = useState<StripTab>('contracts');
  const [showFellowshipHelp, setShowFellowshipHelp] = useState(false);
  const [showSigningHelp, setShowSigningHelp] = useState(false);
  const issued = data.issued || [];
  const stripTab = (id: StripTab, label: string) => (
    <div style={subTabStyle(tab === id)} onClick={() => setTab(id)}>
      {label}
    </div>
  );
  const signingHelpButton = (
    <Button
      compact
      m={0}
      icon="question-circle"
      selected={showSigningHelp}
      tooltip="Who can sign contracts"
      onClick={() => setShowSigningHelp(true)}
    />
  );
  const gateRemaining = data.townie_gate_remaining || 0;
  const takeCooldown = data.take_cooldown_remaining || 0;
  const exemptList = (data.townie_contract_gate_exempt_jobs || []).join(', ');
  const barredList = (data.quest_claim_barred_jobs || []).join(', ');
  const townerList = (data.quest_claim_towner_jobs || []).join(', ');
  const lowpopList = (data.quest_claim_lowpop_jobs || []).join(', ');
  const claimBarred = !!data.claim_barred;
  const soloList = (data.quest_claim_solo_jobs || []).join(', ');
  const lowpopLifted = !!data.has_account && !!data.claim_lowpop_lifted;
  const soloApplies =
    !!data.has_account &&
    !claimBarred &&
    gateRemaining <= 0 &&
    !!data.solo_limit_applies &&
    !data.fellowship_member_locked;
  const soloReady = soloApplies && !!data.solo_limit_ready;
  const soloLimited = soloApplies && !data.solo_limit_ready;
  const signingHelp =
    !!data.has_account && (claimBarred || gateRemaining > 0 || soloLimited);
  const blockReason = !data.has_account
    ? 'You have no bank account. Register with a Meister before signing any contract.'
    : claimBarred
      ? data.claim_barred_reason
      : gateRemaining > 0
        ? `For the first ${data.townie_gate_minutes} minutes, only certain roles can sign contracts:`
        : soloLimited
          ? data.solo_limit_reason
          : takeCooldown > 0
            ? `You've signed too many contracts recently. Wait ${takeCooldown}s before signing another.`
            : null;
  const fellowshipBonus = data.active_fellowship_bonus || 0;
  const fellowsHeld = data.fellows_active_count || 0;
  const fellowshipNote =
    fellowshipBonus > 0
      ? `+${fellowshipBonus} from leading your fellowship${fellowsHeld > 0 ? `, ${fellowsHeld} held by your fellows` : ''}`
      : 'Form a fellowship for more benefits.';
  return (
    <div className="Parchment__Sheet" style={{ flexShrink: 0 }}>
      <div
        className="Parchment__Header"
        style={{
          display: 'flex',
          alignItems: 'center',
          gap: '6px',
          fontWeight: 'normal',
          fontSize: FONT_BODY,
        }}
      >
        {stripTab(
          'contracts',
          `Your Contracts (${props.active.length} / ${props.activeMax})`,
        )}
        {stripTab('postings', `Your Postings (${issued.length})`)}
        {tab === 'contracts' && (
          <>
            <span
              style={{
                marginLeft: '8px',
                color: fellowshipBonus > 0 ? SEAL_GREEN : INK_SOFT,
              }}
            >
              {fellowshipNote}
            </span>
            <Button
              compact
              m={0}
              icon="question-circle"
              selected={showFellowshipHelp}
              tooltip="Fellowship benefits"
              onClick={() => setShowFellowshipHelp(true)}
            />
          </>
        )}
        <b style={{ marginLeft: 'auto', color: INK, whiteSpace: 'nowrap' }}>
          Balance: {formatMammon(props.balance)} mammon
        </b>
      </div>
      {showFellowshipHelp && (
        <LedgerDialog
          title="Form a fellowship for more benefits"
          onClose={() => setShowFellowshipHelp(false)}
        >
          <div>
            <div style={{ marginBottom: '6px' }}>
              Open the IC tab to form a fellowship and invite people nearby.
            </div>
            <div style={{ marginBottom: '6px' }}>
              Only the fellowship leader can sign contracts. The leader gets{' '}
              {data.fellowship_bonus_first} more contract slots for the first
              member and {data.fellowship_bonus_per_member} more for each member
              after.
            </div>
            <div style={{ marginBottom: '6px' }}>
              Fellowship members can turn in each other&apos;s contracts. By
              default the reward is split evenly between everyone in the
              fellowship when the contract was taken. Each member&apos;s levy
              exemption applies to their own share. The leader can switch to
              paying whoever turns it in. Contracts taken while rewards were
              split stay split.
            </div>
            <div style={{ marginBottom: '6px' }}>
              Hired sellswords count as members of your fellowship. While one is
              under contract, rewards are always split evenly and the sellsword
              cannot be kicked.
            </div>
            <div>
              Threat is increased for each additional fellow, but rewards scale
              up even more.
            </div>
          </div>
        </LedgerDialog>
      )}
      {showSigningHelp && (
        <LedgerDialog
          title="Who can sign contracts"
          onClose={() => setShowSigningHelp(false)}
        >
          <div>
            {gateRemaining > 0 && (
              <div style={{ marginBottom: '6px' }}>
                For the first {data.townie_gate_minutes} minutes, only these can
                sign contracts: {exemptList}. Everyone else can sign in{' '}
                {Math.ceil(gateRemaining / 60)}m.
              </div>
            )}
            <div>These jobs can never sign contracts: {barredList}.</div>
            {!!townerList && (
              <div style={{ marginTop: '6px' }}>
                These jobs can always sign towner postings: {townerList}.
              </div>
            )}
            {!!soloList && (
              <div style={{ marginTop: '6px' }}>
                These jobs are limited to one contract every{' '}
                {data.solo_limit_minutes} minutes and must finish it before
                signing the next, even when leading a fellowship: {soloList}.
                Courier and retrieval contracts are included in the cooldown.
                When one of them signs a contract, any other player with the
                same job in their fellowship waits as well. Find a fellowship
                leader with another job to avoid this. The limit is lifted in
                lowpop.
              </div>
            )}
            {!!lowpopList && (
              <div style={{ marginTop: '6px' }}>
                In lowpop, these jobs can sign any contracts: {lowpopList}.{' '}
                {data.quest_claim_lowpop_active
                  ? 'Lowpop is in effect now.'
                  : 'Lowpop is not in effect now.'}
              </div>
            )}
            <div style={{ marginTop: '6px' }}>
              A contract handed to you directly always works. None of these
              limits apply to it.
            </div>
          </div>
        </LedgerDialog>
      )}
      <div style={{ height: '108px', overflowY: 'auto', padding: '2px 0' }}>
        {tab === 'postings' ? (
          <IssuedContractsView
            entries={issued}
            windowMinutes={data.issuer_cancel_window_minutes}
            notTakenPct={data.refund_on_not_taken_pct}
            failurePct={data.refund_on_failure_pct}
          />
        ) : (
          <>
            {!!data.can_proxy_turnin && (
              <div style={{ ...softStyle, padding: '4px 12px' }}>
                You can turn in any completed contract on its holder&apos;s
                behalf. The reward goes to the holder. You take no cut.
              </div>
            )}
            {blockReason && (
              <div
                style={{ ...listRowStyle, color: SEAL_RED, fontWeight: 'bold' }}
              >
                <span>{blockReason}</span>
                {signingHelp && signingHelpButton}
              </div>
            )}
            {lowpopLifted && (
              <div
                style={{
                  ...listRowStyle,
                  color: SEAL_GREEN,
                  fontWeight: 'bold',
                }}
              >
                <span>
                  The town is quiet todae. You are allowed to take on ledger
                  contracts as a Mercenary. Medium contracts are open to
                  everyone seeking employment.
                </span>
                {signingHelpButton}
              </div>
            )}
            {soloReady && (
              <div
                style={{
                  ...listRowStyle,
                  color: SEAL_GREEN,
                  fontWeight: 'bold',
                }}
              >
                <span>
                  You may only sign one contract on your own every{' '}
                  {data.solo_limit_minutes} minutes. Towner postings do not
                  count.
                </span>
                {signingHelpButton}
              </div>
            )}
            {props.active.length === 0 ? (
              <div style={{ ...softStyle, padding: '4px 12px' }}>
                You hold no active contracts.
              </div>
            ) : (
              <div className="Parchment__Rows">
                {props.active.map((a) => (
                  <div key={a.ref} style={listRowStyle}>
                    <b style={{ flexShrink: 0 }}>{a.title}</b>
                    <span style={{ ...softStyle, flex: 1 }}>
                      {a.type} &middot; {a.difficulty}
                      {!!a.proclaimed && ' (Proclaimed)'} &middot;{' '}
                      {a.region || a.area || 'Unknown'}
                      {a.progress_required > 1 &&
                        ` - ${a.progress_current}/${a.progress_required}`}
                      {!!a.complete && ' - ready to turn in'}
                    </span>
                    {!a.complete && (
                      <Button
                        icon="times"
                        color="bad"
                        m={0}
                        tooltip="Give up the contract and lose your deposit."
                        onClick={() => act('abandon', { ref: a.ref })}
                      >
                        Abandon
                      </Button>
                    )}
                    {!!data.can_admin_complete && (
                      <Button
                        icon="user-shield"
                        m={0}
                        tooltip="Admin (localhost only): force-complete and turn in this contract."
                        onClick={() => act('admin_complete', { ref: a.ref })}
                      >
                        [ADMIN] Force Complete
                      </Button>
                    )}
                  </div>
                ))}
              </div>
            )}
          </>
        )}
      </div>
    </div>
  );
};
