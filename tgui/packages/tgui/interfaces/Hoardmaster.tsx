import { useState } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  SEAL_AMBER,
  tabStyle,
} from './common/parchment';
import { WareIcon } from './common/WareIcon';

type Pack = {
  path: string;
  name: string;
  group: string;
  section: string;
  count: number;
  cost: number;
  has_stats: BooleanLike;
  icon?: string;
  icon_state?: string;
};

type Data = {
  favor: number;
  categories: string[];
  packs: Pack[];
};

const SECTION_ORDER = [
  'Weapons',
  'Ranged',
  'Shields',
  'Explosives',
  'Head',
  'Neck',
  'Body',
  'Arms',
  'Legs',
  'Potions',
  'Food',
  'Supplies',
  'Belts & Bags',
  'Smokes & Powders',
  'Trinkets',
  'Prosthetics',
  'Crates',
];

const sectionPacks = (packs: Pack[]) =>
  SECTION_ORDER.map((section) => ({
    section,
    packs: packs
      .filter((pack) => pack.section === section)
      .sort((a, b) => a.cost - b.cost || a.name.localeCompare(b.name)),
  })).filter((entry) => entry.packs.length > 0);

const PackRow = (props: { pack: Pack; favor: number }) => {
  const { act } = useBackend<Data>();
  const { pack, favor } = props;
  const affordable = favor >= pack.cost;
  const params = { path: pack.path };

  return (
    <div
      style={{
        display: 'flex',
        alignItems: 'center',
        gap: '8px',
        padding: '2px 10px',
        lineHeight: 1.25,
      }}
    >
      <WareIcon icon={pack.icon} icon_state={pack.icon_state} />
      <span style={{ flex: 1, minWidth: 0 }}>
        {pack.has_stats ? (
          <span
            title="Click to view properties"
            style={{
              cursor: 'pointer',
              textDecoration: 'underline dotted',
              textUnderlineOffset: '3px',
            }}
            onClick={() => act('preview', params)}
          >
            {pack.name}
          </span>
        ) : (
          pack.name
        )}
        {pack.count > 1 && (
          <span style={{ color: INK_SOFT }}> x{pack.count}</span>
        )}
      </span>
      <button
        type="button"
        style={{
          ...inkButtonStyle({ color: affordable ? INK : INK_FAINT }),
          flex: 'none',
          width: '64px',
          opacity: affordable ? 1 : 0.7,
        }}
        title={`Buy for ${pack.cost} favor`}
        onClick={() => act('buy', params)}
      >
        {pack.cost}
      </button>
    </div>
  );
};

export const Hoardmaster = () => {
  const { data } = useBackend<Data>();
  const [tab, setTab] = useState(data.categories[0]);
  const sections = sectionPacks(
    data.packs.filter((pack) => pack.group === tab),
  );

  return (
    <Window
      title="Wishes for the Free"
      width={760}
      height={700}
      theme="parchment"
    >
      <Window.Content>
        <ParchmentPage
          style={{
            boxSizing: 'border-box',
            height: '100%',
            padding: '10px 12px',
          }}
        >
          <div
            className="Parchment__Note"
            style={{
              display: 'flex',
              flexShrink: 0,
              alignItems: 'center',
              gap: '6px',
              marginBottom: '10px',
            }}
          >
            {data.categories.map((category) => (
              <button
                key={category}
                type="button"
                style={tabStyle(tab === category)}
                onClick={() => setTab(category)}
              >
                {category}
              </button>
            ))}
            <span style={{ marginLeft: 'auto', color: INK_SOFT }}>
              Your favor: <b style={{ color: SEAL_AMBER }}>{data.favor}</b>
            </span>
          </div>
          <div key={tab} className="Parchment__Scroll" style={{ flex: 1 }}>
            <div style={{ columnCount: 2, columnGap: '10px' }}>
              {sections.map(({ section, packs }) => (
                <div
                  key={section}
                  className="Parchment__Sheet"
                  style={{
                    breakInside: 'avoid',
                    marginBottom: '10px',
                    overflow: 'hidden',
                  }}
                >
                  <div className="Parchment__Header">{section}</div>
                  <div className="Parchment__Rows">
                    {packs.map((pack) => (
                      <PackRow key={pack.path} pack={pack} favor={data.favor} />
                    ))}
                  </div>
                </div>
              ))}
            </div>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
