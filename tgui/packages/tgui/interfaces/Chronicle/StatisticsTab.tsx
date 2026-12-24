import { type CSSProperties, useState } from 'react';
import { Icon } from 'tgui-core/components';

import {
  BUTTON_BG,
  cardStyle,
  INK,
  INK_FAINT,
  SEAL_RED,
  sectionHeaderStyle,
  tintedInk,
} from '../common/parchment';
import type {
  FeaturedCategory,
  FeaturedEntry,
  LeadingGod,
  StatisticsSnapshot,
  StatRow,
} from './types';

const OTHER_GROUP = 'Other';

const FEATURED_GROUPS: Record<string, string[]> = {
  Trades: [
    'tree_fellers',
    'miners',
    'fishers',
    'farmers',
    'crafters',
    'alchemists',
    'mages',
  ],
  Habits: [
    'speakers',
    'screamers',
    'emos',
    'gourmets',
    'alcohol_drinkers',
    'smokers',
    'criminals',
    'tax_payers',
  ],
  Favorites: ['crafted_items', 'drinks', 'spells', 'storytellers'],
  Backgrounds: [
    'origins',
    'estates',
    'political_factions',
    'vices',
    'virtues',
    'subvirtues',
    'quirks',
    'statpacks',
  ],
};

const groupOf = (key: string) =>
  Object.keys(FEATURED_GROUPS).find((name) =>
    FEATURED_GROUPS[name].includes(key),
  ) ?? OTHER_GROUP;

const headerStyle: CSSProperties = { ...sectionHeaderStyle, marginTop: 0 };

const pairStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: '1fr 1fr',
  columnGap: '18px',
  alignItems: 'start',
};

const columnsStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: '30fr 31fr 39fr',
  columnGap: '10px',
  alignItems: 'start',
};

const groupHeaderStyle: CSSProperties = {
  cursor: 'pointer',
  fontWeight: 'bold',
  color: INK,
  background: BUTTON_BG,
  border: `1px solid ${INK_FAINT}`,
  borderRadius: '2px',
  padding: '1px 6px',
};

const rowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '1px 0',
};

const CollapseMark = (props: { open: boolean }) => (
  <Icon
    name={props.open ? 'caret-down' : 'caret-right'}
    style={{ width: '14px' }}
  />
);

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

const Leaderboard = (props: { entries: FeaturedEntry[] }) => (
  <div>
    {props.entries.map((entry, index) => (
      <div key={entry.name} style={{ ...rowStyle, alignItems: 'baseline' }}>
        <span style={{ color: INK_FAINT, width: '20px' }}>
          {index + 1}.
        </span>
        <span style={{ flex: 1, minWidth: 0, overflowWrap: 'anywhere' }}>
          {entry.name}
        </span>
        <b>{entry.count}</b>
      </div>
    ))}
  </div>
);

const FeaturedRow = (props: {
  category: FeaturedCategory;
  open: boolean;
  onToggle: () => void;
}) => {
  const { category, open, onToggle } = props;
  return (
    <div>
      <div
        style={{
          cursor: 'pointer',
          color: tintedInk(category.color),
          fontWeight: 'bold',
          padding: '1px 0',
        }}
        onClick={onToggle}
      >
        <CollapseMark open={open} />
        {category.name.replace(/^TOP (10 )?/, '')}
        {!!category.admin_only && (
          <span style={{ color: SEAL_RED }}> (ADMIN ONLY)</span>
        )}
      </div>
      {open && (
        <div style={{ padding: '0 0 4px 14px' }}>
          {category.entries.length === 0 ? (
            <i style={{ color: INK_FAINT }}>
              {category.is_object ? 'None' : 'Nobody'}
            </i>
          ) : (
            <Leaderboard entries={category.entries} />
          )}
        </div>
      )}
    </div>
  );
};

const FeaturedCard = (props: { categories: FeaturedCategory[] }) => {
  const { categories } = props;
  const [openKey, setOpenKey] = useState<string | null>(
    () =>
      categories[Math.floor(Math.random() * categories.length)]?.key ?? null,
  );
  const [openGroup, setOpenGroup] = useState<string | null>(() =>
    openKey ? groupOf(openKey) : null,
  );
  const groups = [...Object.keys(FEATURED_GROUPS), OTHER_GROUP]
    .map((name) => ({
      name,
      members: categories.filter((category) => groupOf(category.key) === name),
    }))
    .filter((group) => group.members.length > 0);
  return (
    <div style={cardStyle}>
      <div style={headerStyle}>Featured Statistics</div>
      {groups.map((group) => {
        const open = group.name === openGroup;
        return (
          <div key={group.name} style={{ marginBottom: '3px' }}>
            <div
              style={groupHeaderStyle}
              onClick={() => setOpenGroup(open ? null : group.name)}
            >
              <CollapseMark open={open} />
              {group.name}
            </div>
            {open && (
              <div style={{ padding: '2px 0 4px 10px' }}>
                {group.members.map((category) => (
                  <FeaturedRow
                    key={category.key}
                    category={category}
                    open={category.key === openKey}
                    onToggle={() =>
                      setOpenKey(category.key === openKey ? null : category.key)
                    }
                  />
                ))}
              </div>
            )}
          </div>
        );
      })}
    </div>
  );
};

export const StatisticsTab = (props: { statistics: StatisticsSnapshot }) => {
  const { gods, general, census, featured } = props.statistics;
  const half = Math.ceil(general.length / 2);
  return (
    <>
      <LeadingGods gods={gods} />
      <div style={columnsStyle}>
        <FeaturedCard categories={featured} />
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
