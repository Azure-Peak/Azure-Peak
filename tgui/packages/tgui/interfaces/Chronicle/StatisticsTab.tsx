import { type CSSProperties, useState } from 'react';

import {
  cardStyle,
  INK,
  INK_FAINT,
  SEAL_RED,
  sectionHeaderStyle,
  subTabStyle,
  tintedInk,
} from '../common/parchment';
import type {
  FeaturedCategory,
  FeaturedEntry,
  LeadingGod,
  StatisticsSnapshot,
  StatRow,
} from './types';

const LEADERBOARD_COLUMN = 7;

const headerStyle: CSSProperties = { ...sectionHeaderStyle, marginTop: 0 };

const pairStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: '1fr 1fr',
  columnGap: '18px',
  alignItems: 'start',
};

const rowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '1px 0',
};

const StatList = (props: { rows: StatRow[] }) => (
  <div>
    {props.rows.map((row) => (
      <div key={row.label} style={rowStyle}>
        <b style={{ flex: 1, color: tintedInk(row.color) }}>{row.label}:</b>
        <span style={{ color: INK }}>{row.value}</span>
      </div>
    ))}
  </div>
);

const LeadingGods = (props: { gods: StatisticsSnapshot['gods'] }) => {
  const { influential, reigning } = props.gods;
  const dominant = influential?.name === reigning?.name;
  const name = (god: LeadingGod) => (
    <b style={{ color: tintedInk(god.color) }}>{god.name}</b>
  );
  return (
    <div style={{ textAlign: 'center', margin: '6px 0 10px 0' }}>
      {!influential && !reigning && (
        <b>
          No <span style={{ color: SEAL_RED }}>Gods</span>, No{' '}
          <span style={{ color: SEAL_RED }}>Masters</span>
        </b>
      )}
      {influential && dominant && (
        <div>The most dominant God was {name(influential)}</div>
      )}
      {influential && !dominant && (
        <div>The most influential God is {name(influential)}</div>
      )}
      {reigning && !dominant && (
        <div>The longest reigning God was {name(reigning)}</div>
      )}
    </div>
  );
};

const Leaderboard = (props: { entries: FeaturedEntry[]; offset: number }) => (
  <div>
    {props.entries.map((entry, index) => (
      <div key={entry.name} style={{ ...rowStyle, alignItems: 'baseline' }}>
        <span style={{ color: INK_FAINT, width: '20px' }}>
          {props.offset + index + 1}.
        </span>
        <span style={{ flex: 1, minWidth: 0, overflowWrap: 'anywhere' }}>
          {entry.name}
        </span>
        <b>{entry.count}</b>
      </div>
    ))}
  </div>
);

const FeaturedCard = (props: { categories: FeaturedCategory[] }) => {
  const { categories } = props;
  const [selectedKey, setSelectedKey] = useState(
    () => categories[Math.floor(Math.random() * categories.length)]?.key,
  );
  const selected =
    categories.find((category) => category.key === selectedKey) ??
    categories[0];
  if (!selected) {
    return null;
  }
  return (
    <div style={cardStyle}>
      <div style={headerStyle}>Featured Statistics</div>
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          gap: '4px',
          marginBottom: '8px',
        }}
      >
        {categories.map((category) => (
          <div
            key={category.key}
            style={{
              ...subTabStyle(category.key === selected.key),
              color: tintedInk(category.color),
              padding: '1px 7px',
            }}
            onClick={() => setSelectedKey(category.key)}
          >
            {category.name.replace(/^TOP (10 )?/, '')}
          </div>
        ))}
      </div>
      <div
        style={{
          fontWeight: 'bold',
          color: tintedInk(selected.color),
          marginBottom: '3px',
        }}
      >
        {selected.name}
      </div>
      <div style={{ minHeight: '130px' }}>
        {selected.entries.length === 0 ? (
          <i style={{ color: INK_FAINT }}>
            {selected.is_object ? 'None' : 'Nobody'}
          </i>
        ) : (
          <div style={pairStyle}>
            <Leaderboard
              entries={selected.entries.slice(0, LEADERBOARD_COLUMN)}
              offset={0}
            />
            <Leaderboard
              entries={selected.entries.slice(LEADERBOARD_COLUMN)}
              offset={LEADERBOARD_COLUMN}
            />
          </div>
        )}
      </div>
    </div>
  );
};

export const StatisticsTab = (props: { statistics: StatisticsSnapshot }) => {
  const { gods, general, census, featured } = props.statistics;
  const half = Math.ceil(general.length / 2);
  return (
    <>
      <LeadingGods gods={gods} />
      <FeaturedCard categories={featured} />
      <div style={{ ...pairStyle, columnGap: '10px' }}>
        <div style={cardStyle}>
          <div style={headerStyle}>General Statistics</div>
          <div style={pairStyle}>
            <StatList rows={general.slice(0, half)} />
            <StatList rows={general.slice(half)} />
          </div>
        </div>
        <div style={cardStyle}>
          <div style={headerStyle}>Census</div>
          <div style={{ marginBottom: '4px' }}>
            <b style={{ color: tintedInk('#8f1dc0') }}>Ruler&apos;s Patron:</b>{' '}
            {census.ruler_patron}
          </div>
          <div style={pairStyle}>
            <StatList rows={census.people} />
            <StatList rows={census.races} />
          </div>
        </div>
      </div>
    </>
  );
};
