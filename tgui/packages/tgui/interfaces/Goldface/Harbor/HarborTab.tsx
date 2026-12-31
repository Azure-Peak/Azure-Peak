import { useState } from 'react';

import {
  cardStyle,
  FONT_BODY,
  INK,
  INK_SOFT,
  pageStyle,
  SEAL_AMBER,
  SERIF,
  subTabBarStyle,
  subTabStyle,
} from '../../common/parchment';
import { KinshipBanner } from '../KinshipBanner';
import type { ActFn, HarborData } from '../types';
import { RealmsView } from './RealmsView';
import { ShipsView } from './ShipsView';

type HarborSubTab = 'ships' | 'realms';

const BudgetPair = (props: { label: string; value: React.ReactNode }) => (
  <div
    style={{
      display: 'flex',
      alignItems: 'baseline',
      gap: '8px',
    }}
  >
    <span
      style={{
        fontFamily: SERIF,
        color: SEAL_AMBER,
        fontSize: FONT_BODY,
      }}
    >
      {props.label}
    </span>
    <span style={{ fontFamily: SERIF, fontSize: FONT_BODY, color: INK }}>
      {props.value}
    </span>
  </div>
);

const BudgetStrip = (props: { harbor: HarborData }) => {
  const { harbor } = props;
  return (
    <div
      style={{
        ...cardStyle,
        display: 'flex',
        flexWrap: 'wrap',
        gap: '0 32px',
      }}
    >
      <BudgetPair
        label="Hails Today"
        value={
          <>
            <b>{harbor.hails_remaining}</b> / {harbor.hails_per_day}
          </>
        }
      />
      <BudgetPair
        label="Pier Spots"
        value={
          <>
            <b>{harbor.dock_spots_used}</b> / {harbor.dock_spots_max}
          </>
        }
      />
      <div style={{ marginLeft: 'auto', color: INK_SOFT }}>
        Tip: Ctrl+F in this window to find a good or realm quickly.
      </div>
    </div>
  );
};

export const HarborTab = (props: {
  harbor?: HarborData;
  budget: number;
  isAgent?: boolean;
  act: ActFn;
}) => {
  const { harbor, budget, isAgent, act } = props;
  const [tab, setTab] = useState<HarborSubTab>('ships');

  const agentBanner = isAgent ? (
    <KinshipBanner title="Chartered Agent">
      As an agent of the Azurian Trading Company, you are allowed to access, buy
      the Cultural Stock of any docked ship and hail ships for the Factor.
    </KinshipBanner>
  ) : null;

  if (!harbor) {
    return (
      <div style={pageStyle}>
        {agentBanner}
        <div
          style={{
            ...cardStyle,
            textAlign: 'center',
            color: INK_SOFT,
          }}
        >
          The harbor reports are not yet drawn up.
        </div>
      </div>
    );
  }

  return (
    <div style={pageStyle}>
      {agentBanner}
      <BudgetStrip harbor={harbor} />
      {harbor.kinship?.realm_name && (
        <KinshipBanner title={<>Kinship: {harbor.kinship.realm_name}</>}>
          At least one ship from {harbor.kinship.realm_name} will sail per dae,
          sell {harbor.kinship.buy_pct}% cheaper, and pay{' '}
          {harbor.kinship.sell_pct}% more on bulk demand.
        </KinshipBanner>
      )}
      {harbor.kinship?.agent_realm_name && (
        <KinshipBanner
          title={<>Agent Kinship: {harbor.kinship.agent_realm_name}</>}
        >
          As an Agent, your buys from {harbor.kinship.agent_realm_name} ships
          cost {harbor.kinship.buy_pct}% less.
        </KinshipBanner>
      )}
      <div style={subTabBarStyle}>
        <button
          type="button"
          style={subTabStyle(tab === 'ships')}
          onClick={() => setTab('ships')}
        >
          Ships
        </button>
        <button
          type="button"
          style={subTabStyle(tab === 'realms')}
          onClick={() => setTab('realms')}
        >
          Realms
        </button>
      </div>
      {tab === 'ships' && (
        <ShipsView
          docked={harbor.ships_docked}
          departing={harbor.ships_departing}
          pool={harbor.ships_pool}
          dockSpotsUsed={harbor.dock_spots_used}
          dockSpotsMax={harbor.dock_spots_max}
          hailsRemaining={harbor.hails_remaining}
          budget={budget}
          act={act}
          realms={harbor.realms}
        />
      )}
      {tab === 'realms' && <RealmsView realms={harbor.realms} />}
    </div>
  );
};
