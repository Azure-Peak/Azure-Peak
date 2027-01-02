import { useState } from 'react';

import {
  FONT_BODY,
  INK_FAINT,
  inkButtonStyle,
  LOOSE_INK,
  rulerStyle,
  subTabBarStyle,
  subTabStyle,
  subtitleStyle,
  titleStyle,
} from '../common/parchment';
import { ChartersSection } from './AvisaSections/ChartersSection';
import { EncampmentsSection } from './AvisaSections/EncampmentsSection';
import { EventsSection } from './AvisaSections/EventsSection';
import { HarborSection } from './AvisaSections/HarborSection';
import { MarketSection } from './AvisaSections/MarketSection';
import { ScoutsSection } from './AvisaSections/ScoutsSection';
import { TradeOrdersSection } from './AvisaSections/TradeOrdersSection';
import type { TabProps } from './types';

type AvisaSection =
  | 'charters'
  | 'trade_orders'
  | 'harbor'
  | 'market'
  | 'scouts'
  | 'encampments'
  | 'events'
  | 'assembly';

type SectionMeta = {
  key: AvisaSection;
  label: string;
  blurb: string;
};

const SECTIONS: SectionMeta[] = [
  {
    key: 'trade_orders',
    label: 'Trade Orders',
    blurb: "What the realm's merchants and stockpiles still need.",
  },
  {
    key: 'harbor',
    label: 'Harbor',
    blurb:
      'Foreign ships at the pier: what they want in bulk and the wares they brought ashore.',
  },
  {
    key: 'market',
    label: 'Market',
    blurb:
      "The criers' tally of what the realm's buyers hunger for and what they will no longer take.",
  },
  {
    key: 'scouts',
    label: 'Scouts',
    blurb: 'The wardens report on the dangers of each region.',
  },
  {
    key: 'encampments',
    label: 'Encampments & Ruins',
    blurb: 'Known Encampments of foes hostile to the Duchy.',
  },
  {
    key: 'events',
    label: 'Events',
    blurb: 'Shortages and gluts now disturbing the markets.',
  },
  {
    key: 'assembly',
    label: 'Assembly',
    blurb: 'The business of the City Assembly.',
  },
  {
    key: 'charters',
    label: 'Charters',
    blurb: "The Crown's standing edicts and whether each is in force.",
  },
];

export const AvisaTab = ({ data, act }: TabProps) => {
  const [section, setSection] = useState<AvisaSection>('trade_orders');
  const active = SECTIONS.find((s) => s.key === section) ?? SECTIONS[0];

  return (
    <div className="Parchment__Paper">
      <div
        style={{
          ...titleStyle,
          fontSize: '20px',
          marginTop: 6,
        }}
      >
        The Azurian Avisa
      </div>
      <div style={subtitleStyle}>Tidings, edicts, and trade of the realm</div>
      <hr style={rulerStyle} />

      <div style={subTabBarStyle}>
        {SECTIONS.map((s) => (
          <div
            key={s.key}
            style={subTabStyle(section === s.key)}
            onClick={() => setSection(s.key)}
          >
            {s.label}
          </div>
        ))}
        {section === 'market' && (
          <button
            type="button"
            title="Open the economy guidebook"
            style={{ ...inkButtonStyle({}), marginLeft: 'auto' }}
            onClick={() => act('help_market')}
          >
            ?
          </button>
        )}
      </div>

      <div
        style={{
          color: LOOSE_INK,
          fontStyle: 'italic',
          fontSize: FONT_BODY,
          marginTop: 8,
          marginBottom: 8,
        }}
      >
        {active.blurb}
      </div>

      {section === 'charters' && <ChartersSection data={data} />}
      {section === 'trade_orders' && <TradeOrdersSection data={data} />}
      {section === 'harbor' && <HarborSection data={data} />}
      {section === 'market' && <MarketSection data={data} />}
      {section === 'scouts' && <ScoutsSection data={data} />}
      {section === 'encampments' && <EncampmentsSection data={data} />}
      {section === 'events' && <EventsSection data={data} />}
      {section === 'assembly' && <AssemblySection act={act} />}
    </div>
  );
};

const AssemblySection = ({ act }: { act: TabProps['act'] }) => (
  <div
    className="Parchment__Sheet"
    style={{ padding: '18px 12px', textAlign: 'center' }}
  >
    <div
      style={{
        color: INK_FAINT,
        fontSize: FONT_BODY,
        marginBottom: 12,
      }}
    >
      Raise petitions and vote in the Assembly.
    </div>
    <button
      type="button"
      style={inkButtonStyle({})}
      onClick={() => act('open_assembly')}
    >
      Open the Assembly
    </button>
  </div>
);
