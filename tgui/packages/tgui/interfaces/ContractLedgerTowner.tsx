import { useState } from 'react';
import { Button } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { formatMammon } from './common/format';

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

const toggleStyle = (selected: boolean): React.CSSProperties =>
  selected
    ? {
        backgroundColor: 'hsl(28, 40%, 22%)',
        color: 'hsl(46, 55%, 92%)',
        border: '2px solid hsl(28, 40%, 12%)',
        fontWeight: 'bold',
      }
    : {
        backgroundColor: 'hsl(34, 28%, 70%)',
        color: 'hsl(28, 40%, 18%)',
        border: '2px solid hsl(28, 40%, 22%)',
      };

const RulesBlock = (props: { rules?: string[] }) => {
  if (!props.rules || props.rules.length === 0) return null;
  return (
    <div
      className="ContractLedger__CardObjective"
      style={{ marginTop: 4, fontSize: '0.85em', opacity: 0.8 }}
    >
      {props.rules.map((r, i) => (
        <div key={i}>- {r}</div>
      ))}
    </div>
  );
};

const SummaryBlock = (props: { bearer?: string; poster?: string }) => {
  if (!props.bearer && !props.poster) return null;
  return (
    <div
      className="ContractLedger__CardObjective"
      style={{ marginTop: 6, fontSize: '0.9em', opacity: 0.85 }}
    >
      {props.bearer && (
        <div>
          <b>To holder:</b> {props.bearer}.
        </div>
      )}
      {props.poster && (
        <div>
          <b>To poster:</b> {props.poster}.
        </div>
      )}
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
  return (
    <div className="ContractLedger__Card" style={{ width: 300 }}>
      <div className="ContractLedger__CardTitle">{props.posting.label}</div>
      <div className="ContractLedger__CardObjective">{props.posting.blurb}</div>
      {crown && (
        <div
          className="ContractLedger__CardObjective"
          style={{ marginTop: 4, fontSize: '0.85em', fontWeight: 'bold' }}
        >
          Crown contract: paid from {crownSource} at {props.crownCostMult}x the
          price.
        </div>
      )}
      {crown && props.canPledge && (
        <div
          className="ContractLedger__CardRow"
          style={{ marginTop: 6, justifyContent: 'flex-start' }}
        >
          <Button
            selected={funding === 'treasury'}
            onClick={() => setFunding('treasury')}
            style={toggleStyle(funding === 'treasury')}
          >
            Treasury ({formatMammon(props.purseBalance)}m)
          </Button>
          <Button
            selected={funding === 'pledge'}
            onClick={() => setFunding('pledge')}
            style={toggleStyle(funding === 'pledge')}
          >
            Burgher Pledge ({formatMammon(props.pledgeBalance)}m)
          </Button>
        </div>
      )}
      {company && (
        <div
          className="ContractLedger__CardObjective"
          style={{ marginTop: 4, fontSize: '0.85em', fontWeight: 'bold' }}
        >
          Company contract: paid from the ATC's treasury at{' '}
          {props.companyCostMult}x the price.
        </div>
      )}
      <RulesBlock rules={props.posting.rules} />
      {varieties.length > 1 && (
        <div
          className="ContractLedger__CardRow"
          style={{
            marginTop: 8,
            flexWrap: 'wrap',
            justifyContent: 'flex-start',
          }}
        >
          {varieties.map((v) => (
            <Button
              key={v.key}
              selected={selectedVariety?.key === v.key}
              onClick={() => setVarietyKey(v.key)}
              style={toggleStyle(selectedVariety?.key === v.key)}
              tooltip={v.blurb}
            >
              {v.label}
            </Button>
          ))}
        </div>
      )}
      <SummaryBlock
        bearer={summary?.bearer_summary}
        poster={selectedVariety?.poster_summaries?.[tier]}
      />
      <div
        className="ContractLedger__CardRow"
        style={{
          marginTop: 8,
          justifyContent: 'flex-start',
          flexWrap: 'wrap',
        }}
      >
        {TIER_ORDER.map((t) => (
          <Button
            key={t}
            selected={tier === t}
            onClick={() => setTier(t)}
            style={toggleStyle(tier === t)}
          >
            {TIER_LABELS[t]} ({props.posting.tiers[t]?.cost}m)
          </Button>
        ))}
      </div>
      <div
        className="ContractLedger__CardRow"
        style={{ marginTop: 6, justifyContent: 'flex-start' }}
      >
        <Button
          selected={delivery === 'hand'}
          onClick={() => setDelivery('hand')}
          style={toggleStyle(delivery === 'hand')}
          tooltip="Take the scroll in hand and give it to someone yourself."
        >
          Scroll in hand
        </Button>
        <Button
          selected={delivery === 'board'}
          onClick={() => setDelivery('board')}
          style={toggleStyle(delivery === 'board')}
          tooltip="Pin it to the Ledger."
        >
          Post to the Ledger
        </Button>
      </div>
      <div className="ContractLedger__CardFooter">
        <button
          type="button"
          className="ContractLedger__SignButton"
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
        </button>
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
    <div className="ContractLedger__Card" style={{ width: 300, opacity: 0.65 }}>
      <div className="ContractLedger__CardTitle">{props.posting.label}</div>
      <div className="ContractLedger__CardObjective">{props.posting.blurb}</div>
      <RulesBlock rules={props.posting.rules} />
      {TIER_ORDER.map((t) => (
        <div key={t}>
          <div
            className="ContractLedger__CardObjective"
            style={{ marginTop: 6, fontSize: '0.9em', opacity: 0.85 }}
          >
            <b>
              {TIER_LABELS[t]} ({props.posting.tiers[t]?.cost}m):
            </b>{' '}
            {props.posting.tiers[t]?.bearer_summary}.
          </div>
        </div>
      ))}
      {varieties.length > 0 && (
        <div
          className="ContractLedger__CardObjective"
          style={{ marginTop: 6, fontSize: '0.85em', opacity: 0.8 }}
        >
          <b>Veins:</b>
          {varieties.map((v) => (
            <div key={v.key}>
              - {v.label}: {v.blurb}
            </div>
          ))}
        </div>
      )}
      <div className="ContractLedger__CardRow" style={{ marginTop: 8 }}>
        <span className="ContractLedger__CardLabel">Posted by:</span>
        <span className="ContractLedger__CardValue">{jobs}</span>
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

  const sectionStyle: React.CSSProperties = {
    marginTop: 12,
    marginBottom: 6,
    fontWeight: 'bold',
    opacity: 0.85,
  };
  const blurbStyle: React.CSSProperties = {
    marginBottom: 8,
    opacity: 0.85,
  };

  return (
    <div style={{ padding: 12 }}>
      <div
        style={{
          display: 'flex',
          alignItems: 'baseline',
          justifyContent: 'space-between',
          marginBottom: 6,
        }}
      >
        <span style={{ fontSize: '1.1em', fontWeight: 'bold' }}>
          Towner Postings
        </span>
        <span>
          Postings: {data.towner_active_postings} / {data.towner_max_postings} |
          Balance: {formatMammon(data.balance)}m
          {anyCrown && <> | Treasury: {formatMammon(data.towner_purse_balance)}m</>}
          {anyCrown && !!data.towner_can_pledge && (
            <> | Pledge: {formatMammon(data.towner_pledge_balance)}m</>
          )}
          {anyCompany && <> | ATC: {formatMammon(data.towner_company_balance)}m</>}
        </span>
      </div>
      <div style={blurbStyle}>
        Post a contract paid with your own mammons for goods useful to you. The taker must bring it to you or send it through a HERMES. Only you can open the package.
      </div>

      {yourPostings.length > 0 && (
        <>
          <div style={sectionStyle}>AVAILABLE TO YOU</div>
          <TownerRegionBar region={region} onPick={setRegion} />
          <div className="ContractLedger__Grid">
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
          <div style={sectionStyle}>OTHER POSTINGS</div>
          <div className="ContractLedger__Grid">
            {otherPostings.map((p) => (
              <ViewOnlyPostingCard key={p.type} posting={p} />
            ))}
          </div>
        </>
      )}

    </div>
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
        display: 'flex',
        flexWrap: 'wrap',
        alignItems: 'center',
        gap: 4,
        marginBottom: 8,
      }}
    >
      <b>Region:</b>
      <Button
        selected={!selectedRegion}
        onClick={() => props.onPick('')}
        style={toggleStyle(!selectedRegion)}
      >
        Any
      </Button>
      {regions.map((r) => (
        <Button
          key={r.name}
          selected={selectedRegion?.name === r.name}
          onClick={() => props.onPick(r.name)}
          style={toggleStyle(selectedRegion?.name === r.name)}
          tooltip={`${signedPct(r.foes_pct)} foes, ${signedPct(r.haul_pct)} goods.`}
        >
          {r.name}
        </Button>
      ))}
      {selectedRegion && (
        <span style={{ opacity: 0.8 }}>
          {signedPct(selectedRegion.foes_pct)} foes,{' '}
          {signedPct(selectedRegion.haul_pct)} goods.
        </span>
      )}
    </div>
  );
};
