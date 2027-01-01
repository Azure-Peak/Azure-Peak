import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  SEAL_AMBER,
  subtitleStyle,
  tabBarStyle,
  tabStyle,
} from './common/parchment';

type Pack = {
  path: string;
  name: string;
  group: string;
  count: number;
  cost: number;
};

type Data = {
  favor: number;
  categories: string[];
  packs: Pack[];
};

export const Hoardmaster = () => {
  const { act, data } = useBackend<Data>();
  const [tab, setTab] = useState(data.categories[0]);

  return (
    <Window
      title="Wishes for the Free"
      width={440}
      height={600}
      theme="parchment"
    >
      <Window.Content>
        <ParchmentPage
          style={{
            boxSizing: 'border-box',
            height: '100%',
            padding: '12px',
          }}
        >
          <div style={{ ...subtitleStyle, marginBottom: 0 }}>
            Your favor: <b style={{ color: SEAL_AMBER }}>{data.favor}</b>
          </div>
          <div style={tabBarStyle}>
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
          </div>
          <div
            key={tab}
            className="Parchment__Sheet Parchment__Scroll Parchment__Rows"
          >
            {data.packs
              .filter((pack) => pack.group === tab)
              .map((pack) => (
                <div
                  key={pack.path}
                  style={{
                    display: 'flex',
                    alignItems: 'center',
                    gap: '10px',
                    padding: '4px 12px',
                  }}
                >
                  <span style={{ flex: 1, minWidth: 0 }}>
                    <b>{pack.name}</b>
                    {pack.count > 1 && (
                      <span style={{ color: INK_SOFT }}> x{pack.count}</span>
                    )}
                  </span>
                  <span style={{ color: SEAL_AMBER, fontWeight: 'bold' }}>
                    {pack.cost}
                  </span>
                  <button
                    type="button"
                    style={{ ...inkButtonStyle(), width: '64px' }}
                    onClick={() => act('buy', { path: pack.path })}
                  >
                    Buy
                  </button>
                </div>
              ))}
          </div>
          <div className="Parchment__Figure Parchment__Figure--dragons" />
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
