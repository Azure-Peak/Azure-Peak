import { type CSSProperties, useState } from 'react';
import { Button } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { formatMammon } from './common/format';
import { SEAL_AMBER } from './common/parchment';
import {
  buttonRowStyle,
  SealButton,
  softStyle,
  Stacked,
} from './ContractLedger/shared';

type Tier = 'medium' | 'hard' | 'perilous';
type Funder = 'personal' | 'crown' | 'company';

type Delivery = 'hand' | 'board';
type Funding = 'treasury' | 'pledge';

const TIER_ORDER: Tier[] = ['medium', 'hard', 'perilous'];

const TIER_LABELS: Record<Tier, string> = {
  medium: 'Medium',
  hard: 'Hard',
  perilous: 'Perilous',
};

type TierSummary = {
  bearer_summary: string;
  cost: number;
};

type Variety = {
  key: string;
  label: string;
  blurb: string;
  poster_summaries: Record<Tier, string>;
};

type Region = {
  name: string;
  foes_pct: number;
  haul_pct: number;
};

const signedPct = (pct: number) => `${pct >= 0 ? '+' : ''}${pct}%`;

type Posting = {
  type: string;
  label: string;
  blurb: string;
  rules?: string[];
  eligible: BooleanLike;
  eligible_jobs: string[];
  funder: Funder | null;
  tiers: Record<Tier, TierSummary>;
  varieties: Variety[];
};

type TownerData = {
  balance: number;
  towner_purse_balance: number;
  towner_company_balance: number;
  towner_pledge_balance: number;
  towner_can_pledge: BooleanLike;
  towner_postings: Posting[];
  towner_regions: Region[];
  towner_crown_cost_mult: number;
  towner_company_cost_mult: number;
  towner_active_postings: number;
  towner_max_postings: number;
};

const sectionGridStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'repeat(3, minmax(0, 1fr))',
  gap: '10px',
};

const cardStyle: CSSProperties = {
  display: 'flex',
  flexDirection: 'column',
  gap: '8px',
  marginBottom: 0,
};

const PostingHeader = (props: { posting: Posting }) => (
  <div className="Parchment__Header" style={{ marginBottom: 0 }}>
    {props.posting.label}
  </div>
);

const RulesBlock = (props: { rules?: string[] }) => {
  if (!props.rules || props.rules.length === 0) return null;
  return (
    <div style={softStyle}>
      {props.rules.map((r, i) => (
        <div key={i}>- {r}</div>
      ))}
    </div>
  );
};

const SummaryLine = (props: {
  label: string;
  items: (string | undefined)[];
  active?: string;
}) => {
  const items = props.items.filter((item): item is string => !!item);
  if (!items.length) return null;
  return (
    <div>
      <b>{props.label}</b>
      <Stacked
        items={items.map((item) => `${item}.`)}
        active={`${props.active}.`}
      />
    </div>
  );
};

const ActivePostingCard = (props: {
  posting: Posting;
  balance: number;
  purseBalance: number;
  companyBalance: number;
  pledgeBalance: number;
  canPledge: boolean;
  crownCostMult: number;
  companyCostMult: number;
  atCap: boolean;
  onPost: (
    tier: Tier,
    delivery: Delivery,
    variety: string,
    funding: Funding,
  ) => void;
}) => {
  const [tier, setTier] = useState<Tier>('medium');
  const [delivery, setDelivery] = useState<Delivery>('hand');
  const [funding, setFunding] = useState<Funding>('treasury');
  const varieties = props.posting.varieties || [];
  const [varietyKey, setVarietyKey] = useState<string>(
    varieties.length > 0 ? varieties[0].key : '',
  );
  const selectedVariety =
    varieties.find((v) => v.key === varietyKey) || varieties[0];
  const summary = props.posting.tiers[tier];
  const cost = summary ? summary.cost : 0;
  const crown = props.posting.funder === 'crown';
  const company = props.posting.funder === 'company';
  const usePledge = crown && props.canPledge && funding === 'pledge';
  const crownSource = usePledge ? 'the Burgher Pledge' : 'the Treasury';
  const purse = usePledge
    ? props.pledgeBalance
    : crown
      ? props.purseBalance
      : company
        ? props.companyBalance
        : props.balance;
  const canAfford = purse >= cost;
  const crownNote = (source: string) =>
    `Crown contract: paid from ${source} at ${props.crownCostMult}x the price.`;
  return (
    <div className="Parchment__Sheet Parchment__Card" style={cardStyle}>
      <PostingHeader posting={props.posting} />
      <div>{props.posting.blurb}</div>
      {crown && (
        <b>
          <Stacked
            items={(props.canPledge
              ? ['the Treasury', 'the Burgher Pledge']
              : ['the Treasury']
            ).map(crownNote)}
            active={crownNote(crownSource)}
          />
        </b>
      )}
      {crown && props.canPledge && (
        <div style={buttonRowStyle}>
          <Button
            m={0}
            selected={funding === 'treasury'}
            onClick={() => setFunding('treasury')}
          >
            Treasury ({formatMammon(props.purseBalance)}m)
          </Button>
          <Button
            m={0}
            selected={funding === 'pledge'}
            onClick={() => setFunding('pledge')}
          >
            Burgher Pledge ({formatMammon(props.pledgeBalance)}m)
          </Button>
        </div>
      )}
      {company && (
        <b>
          Company contract: paid from the ATC's treasury at{' '}
          {props.companyCostMult}x the price.
        </b>
      )}
      <RulesBlock rules={props.posting.rules} />
      {varieties.length > 1 && (
        <div style={buttonRowStyle}>
          {varieties.map((v) => (
            <Button
              key={v.key}
              m={0}
              selected={selectedVariety?.key === v.key}
              onClick={() => setVarietyKey(v.key)}
              tooltip={v.blurb}
            >
              {v.label}
            </Button>
          ))}
        </div>
      )}
      <SummaryLine
        label="To holder:"
        items={TIER_ORDER.map((t) => props.posting.tiers[t]?.bearer_summary)}
        active={summary?.bearer_summary}
      />
      <SummaryLine
        label="To poster:"
        items={varieties.flatMap((v) =>
          TIER_ORDER.map((t) => v.poster_summaries?.[t]),
        )}
        active={selectedVariety?.poster_summaries?.[tier]}
      />
      <div style={{ ...buttonRowStyle, marginTop: 'auto' }}>
        {TIER_ORDER.map((t) => (
          <Button
            key={t}
            m={0}
            selected={tier === t}
            onClick={() => setTier(t)}
          >
            {TIER_LABELS[t]} ({props.posting.tiers[t]?.cost}m)
          </Button>
        ))}
      </div>
      <div style={buttonRowStyle}>
        <Button
          m={0}
          selected={delivery === 'hand'}
          onClick={() => setDelivery('hand')}
          tooltip="Take the scroll in hand and give it to someone yourself."
        >
          Scroll in hand
        </Button>
        <Button
          m={0}
          selected={delivery === 'board'}
          onClick={() => setDelivery('board')}
          tooltip="Pin it to the Ledger."
        >
          Post to the Ledger
        </Button>
      </div>
      <div style={{ display: 'flex' }}>
        <SealButton
          disabled={!canAfford || props.atCap}
          title={
            props.atCap
              ? 'You have as many postings out as you can. Withdraw one or wait for one to be fulfilled.'
              : !canAfford
                ? crown
                  ? `${usePledge ? 'The Burgher Pledge' : 'The Treasury'} can't afford ${cost}m.`
                  : company
                    ? `The ATC can't afford ${cost}m.`
                    : `You need ${cost}m on account.`
                : undefined
          }
          onClick={() =>
            props.onPost(tier, delivery, selectedVariety?.key || '', funding)
          }
        >
          {delivery === 'hand' ? 'Draw up' : 'Post'} ({cost}m)
        </SealButton>
      </div>
    </div>
  );
};

const ViewOnlyPostingCard = (props: { posting: Posting }) => {
  const jobs =
    props.posting.eligible_jobs.length > 0
      ? props.posting.eligible_jobs.join(', ')
      : 'unknown';
  const varieties = props.posting.varieties || [];
  return (
    <div className="Parchment__Sheet Parchment__Card" style={cardStyle}>
      <PostingHeader posting={props.posting} />
      <div>{props.posting.blurb}</div>
      <RulesBlock rules={props.posting.rules} />
      {TIER_ORDER.map((t) => (
        <div key={t}>
          <b>
            {TIER_LABELS[t]} ({props.posting.tiers[t]?.cost}m):
          </b>{' '}
          {props.posting.tiers[t]?.bearer_summary}.
        </div>
      ))}
      {varieties.length > 0 && (
        <div>
          <b>Veins:</b>
          {varieties.map((v) => (
            <div key={v.key}>
              - {v.label}: {v.blurb}
            </div>
          ))}
        </div>
      )}
      <div style={{ marginTop: 'auto' }}>
        <span style={{ color: SEAL_AMBER }}>Posted by:</span> {jobs}
      </div>
    </div>
  );
};

export const TownerPostingPanel = () => {
  const { act, data } = useBackend<TownerData>();
  const postings = data.towner_postings || [];
  const [region, setRegion] = useState<string>('');

  const post = (
    postingType: string,
    tier: Tier,
    delivery: Delivery,
    variety: string,
    funding: Funding,
  ) => {
    act('compose_towner', {
      type: postingType,
      tier,
      delivery,
      variety,
      funding,
      region,
    });
  };

  const yourPostings = postings.filter((p) => !!p.eligible);
  const otherPostings = postings.filter((p) => !p.eligible);
  const anyCrown = yourPostings.some((p) => p.funder === 'crown');
  const anyCompany = yourPostings.some((p) => p.funder === 'company');

  return (
    <>
      <div
        className="Parchment__Sheet Parchment__Card"
        style={{ marginBottom: 0 }}
      >
        <div
          className="Parchment__Header"
          style={{ display: 'flex', gap: '20px' }}
        >
          <span style={{ marginRight: 'auto' }}>Towner Postings</span>
          <span>
            Postings: {data.towner_active_postings} / {data.towner_max_postings}
          </span>
          <span>Balance: {formatMammon(data.balance)}m</span>
          {anyCrown && (
            <span>Treasury: {formatMammon(data.towner_purse_balance)}m</span>
          )}
          {anyCrown && !!data.towner_can_pledge && (
            <span>Pledge: {formatMammon(data.towner_pledge_balance)}m</span>
          )}
          {anyCompany && (
            <span>ATC: {formatMammon(data.towner_company_balance)}m</span>
          )}
        </div>
        <div>
          Post a contract paid with your own mammons for goods useful to you.
          The taker must bring it to you or send it through a HERMES. Only you
          can open the package.
        </div>
        {yourPostings.length > 0 && (
          <TownerRegionBar region={region} onPick={setRegion} />
        )}
      </div>

      {yourPostings.length > 0 && (
        <>
          <div className="Parchment__Header Parchment__Header--bar">
            Available to You
          </div>
          <div style={sectionGridStyle}>
            {yourPostings.map((p) => (
              <ActivePostingCard
                key={p.type}
                posting={p}
                balance={data.balance}
                purseBalance={data.towner_purse_balance ?? 0}
                companyBalance={data.towner_company_balance ?? 0}
                pledgeBalance={data.towner_pledge_balance ?? 0}
                canPledge={!!data.towner_can_pledge}
                crownCostMult={data.towner_crown_cost_mult}
                companyCostMult={data.towner_company_cost_mult}
                atCap={data.towner_active_postings >= data.towner_max_postings}
                onPost={(t, d, v, f) => post(p.type, t, d, v, f)}
              />
            ))}
          </div>
        </>
      )}

      {otherPostings.length > 0 && (
        <>
          <div className="Parchment__Header Parchment__Header--bar">
            Other Postings
          </div>
          <div style={sectionGridStyle}>
            {otherPostings.map((p) => (
              <ViewOnlyPostingCard key={p.type} posting={p} />
            ))}
          </div>
        </>
      )}
    </>
  );
};

const TownerRegionBar = (props: {
  region: string;
  onPick: (region: string) => void;
}) => {
  const { data } = useBackend<TownerData>();
  const regions = data.towner_regions || [];
  const selectedRegion = regions.find((r) => r.name === props.region);
  return (
    <div
      style={{
        ...buttonRowStyle,
        margin: '8px -12px -10px',
        padding: '6px 12px',
        background: 'var(--pm-sheet-stripe)',
      }}
    >
      <span style={{ color: SEAL_AMBER, marginRight: '8px' }}>Region:</span>
      <Button m={0} selected={!selectedRegion} onClick={() => props.onPick('')}>
        Any
      </Button>
      {regions.map((r) => (
        <Button
          key={r.name}
          m={0}
          selected={selectedRegion?.name === r.name}
          onClick={() => props.onPick(r.name)}
          tooltip={`${signedPct(r.foes_pct)} foes, ${signedPct(r.haul_pct)} goods.`}
        >
          {r.name}
        </Button>
      ))}
      <span style={{ ...softStyle, flex: '0 0 150px', marginLeft: '8px' }}>
        {!!selectedRegion &&
          `${signedPct(selectedRegion.foes_pct)} foes, ${signedPct(selectedRegion.haul_pct)} goods.`}
      </span>
    </div>
  );
};
