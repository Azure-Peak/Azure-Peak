import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { Header } from './Brassface/Header';
import { MammonRow } from './Brassface/MammonRow';
import { PacksGrid } from './Brassface/PacksGrid';
import { SearchBar } from './Brassface/SearchBar';
import { SecretsPanel } from './Brassface/SecretsPanel';
import type { BrassfaceData, HoardEntry } from './Brassface/types';
import { starsIfIlliterate } from './Brassface/util';
import {
  cardStyle,
  FONT_BODY,
  INK,
  INK_FAINT,
  INK_SOFT,
  machineTitle,
  ParchmentPage,
  rulerStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SERIF,
  subTabBarStyle,
  subTabStyle,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';
import { SmugglingOrders } from './common/SmugglingOrders';
import { MarketView } from './Noticeboard/AvisaSections/MarketSection';

const HoardRow = (props: { entry: HoardEntry }) => {
  const { entry } = props;
  const isPayout = entry.kind === 'payout';
  const isPolicy = entry.kind === 'policy';
  const color = isPolicy ? INK_FAINT : isPayout ? SEAL_GREEN : SEAL_AMBER;
  const whoLabel = isPolicy ? 'by' : isPayout ? 'by' : 'by';

  return (
    <div
      style={{
        display: 'grid',
        gridTemplateColumns: '52px minmax(0, 1fr) 72px',
        columnGap: '8px',
        padding: '4px 12px',
        fontFamily: SERIF,
        fontSize: FONT_BODY,
        color: INK,
      }}
    >
      <span style={{ color: INK_FAINT }}>{entry.time}</span>
      <span
        style={{
          overflow: 'hidden',
          textOverflow: 'ellipsis',
          whiteSpace: 'nowrap',
        }}
      >
        {`${entry.text}${entry.who ? ` - ${whoLabel} ${entry.who}` : ''}`}
      </span>
      <span style={{ textAlign: 'right', color, fontWeight: 'bold' }}>
        {!isPolicy && (isPayout ? `+${entry.amount}m` : `${entry.amount}m`)}
      </span>
    </div>
  );
};

const HoardTab = (props: { entries: HoardEntry[]; canRead: boolean }) => {
  const { entries, canRead } = props;

  return (
    <div className="Parchment__Sheet" style={{ marginTop: '8px' }}>
      <div className="Parchment__Header">
        {starsIfIlliterate(`Hoard Ledger (${entries.length})`, canRead)}
      </div>
      {entries.length === 0 ? (
        <div
          style={{
            padding: '10px 12px',
            textAlign: 'center',
            color: INK_SOFT,
          }}
        >
          {starsIfIlliterate('The hoard keeps no records yet.', canRead)}
        </div>
      ) : (
        <div className="Parchment__Rows">
          {entries.map((entry, i) => (
            <HoardRow key={i} entry={entry} />
          ))}
        </div>
      )}
    </div>
  );
};

const LockedView = (props: { motto: string; canRead: boolean }) => (
  <ParchmentPage>
    <div style={titleStyle}>
      {starsIfIlliterate(props.motto, props.canRead)}
    </div>
    <div style={rulerStyle} />
    <div
      style={{
        ...cardStyle,
        textAlign: 'center',
        fontStyle: 'italic',
        color: INK_SOFT,
      }}
    >
      It is locked.
    </div>
    <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--merchants" />
  </ParchmentPage>
);

export const Brassface = () => {
  const { act, data, config } = useBackend<BrassfaceData>();
  const [tab, setTab] = useState<'shop' | 'hoard' | 'orders' | 'market'>(
    'shop',
  );
  const canRead = !!data.can_read;
  const isPublic = !!data.is_public;
  const locked = !!data.locked;
  const isProprietor = !!data.is_proprietor;
  const canAccessSecrets = isProprietor && !isPublic;
  const inSearchMode = !!data.search_mode;

  if (locked && !isPublic) {
    return (
      <Window
        title={machineTitle(config.title)}
        width={720}
        height={760}
        theme="parchment"
      >
        <Window.Content scrollable>
          <LockedView motto={data.motto} canRead={canRead} />
        </Window.Content>
      </Window>
    );
  }

  return (
    <Window
      title={machineTitle(config.title)}
      width={720}
      height={760}
      theme="parchment"
    >
      <Window.Content scrollable>
        <ParchmentPage>
          <Header
            motto={data.motto}
            canRead={canRead}
            ordinanceActive={!!data.ordinance_active}
            titheRatePct={data.tithe_rate_pct}
            tariffRatePct={data.tariff_rate_pct}
            churchTithePaid={data.church_tithe_paid}
            tariffPaid={data.tariff_paid}
            tariffEvaded={data.tariff_evaded}
            isProprietor={isProprietor}
            dodging={!!data.dodging}
          />
          <div style={tabBarStyle}>
            <button
              type="button"
              style={tabStyle(tab === 'shop')}
              onClick={() => setTab('shop')}
            >
              Shop
            </button>
            {canAccessSecrets && (
              <button
                type="button"
                style={tabStyle(tab === 'hoard')}
                onClick={() => setTab('hoard')}
              >
                Hoard
              </button>
            )}
            {canAccessSecrets && (
              <button
                type="button"
                style={tabStyle(tab === 'orders')}
                onClick={() => setTab('orders')}
              >
                Orders
              </button>
            )}
            {canAccessSecrets && (
              <button
                type="button"
                style={tabStyle(tab === 'market')}
                onClick={() => setTab('market')}
              >
                Market
              </button>
            )}
          </div>
          {(tab === 'shop' || !canAccessSecrets) && (
            <>
              <MammonRow budget={data.budget} act={act} />
              {canAccessSecrets && (
                <SecretsPanel dodging={!!data.dodging} act={act} />
              )}
              <div style={subTabBarStyle}>
                {data.categories.map((cat) => {
                  const isActive = data.current_category === cat;
                  return (
                    <button
                      type="button"
                      key={cat}
                      style={subTabStyle(isActive)}
                      onClick={() =>
                        act('changecat', { category: isActive ? '' : cat })
                      }
                      title={
                        isActive
                          ? `Click again to clear the category filter`
                          : `Browse ${cat}`
                      }
                    >
                      {cat}
                    </button>
                  );
                })}
                {!!data.current_category && (
                  <button
                    type="button"
                    style={subTabStyle(false)}
                    onClick={() => act('changecat', { category: '' })}
                    title="Clear category filter (keeps any active search)"
                  >
                    × Clear
                  </button>
                )}
              </div>
              <SearchBar serverSearch={data.search} act={act} />
              <PacksGrid
                packs={data.packs}
                budget={data.budget}
                canRead={canRead}
                inSearchMode={inSearchMode}
                serverSearch={data.search}
                hasCategory={!!data.current_category}
                resultCap={data.result_cap}
                totalMatches={data.total_matches}
                act={act}
              />
            </>
          )}
          {tab === 'orders' && canAccessSecrets && (
            <SmugglingOrders
              orders={data.smuggling_orders}
              deliveries={data.smuggling_deliveries}
              quietOrders={data.smuggling_quiet_orders}
              bonusAfter={data.smuggling_bonus_after}
              bonusPercent={data.smuggling_bonus_percent}
              shareMin={data.smuggling_share_min}
              shareMax={data.smuggling_share_max}
              onTake={(id, share) => act('take_order', { id, share })}
            />
          )}
          {tab === 'market' && canAccessSecrets && (
            <MarketView
              market={data.smuggler_market}
              headerLabel="State of the Shadow Market"
              headerNote="Shadow pool - off the books"
            />
          )}
          {tab === 'hoard' && canAccessSecrets && (
            <HoardTab entries={data.hoard_log} canRead={canRead} />
          )}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--merchants" />
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
