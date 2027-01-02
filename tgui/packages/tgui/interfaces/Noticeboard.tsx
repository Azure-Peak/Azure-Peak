import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  inkButtonStyle,
  ParchmentPage,
  rulerStyle,
  subtitleStyle,
  tabBarStyle,
  tabStyle,
} from './common/parchment';
import { AvisaTab } from './Noticeboard/AvisaTab';
import { PostingsTab } from './Noticeboard/PostingsTab';
import { RosterTab } from './Noticeboard/RosterTab';
import type { NoticeboardData, TabKey } from './Noticeboard/types';

export const Noticeboard = () => {
  const { data, act } = useBackend<NoticeboardData>();
  const [tab, setTab] = useState<TabKey>('postings');

  return (
    <Window
      title={`The Notice Board of ${data.realm_name || 'the realm'}`}
      width={1000}
      height={760}
      material="wood"
      theme="skin_leatherbound:wood"
    >
      <Window.Content scrollable>
        <ParchmentPage>
          <button
            type="button"
            title={`Refresh market data (${data.market_refresh_cooldown}s cooldown)`}
            style={{
              ...inkButtonStyle({}),
              position: 'absolute',
              top: 8,
              right: 8,
            }}
            onClick={() => act('refresh_market')}
          >
            ↻
          </button>
          <div style={subtitleStyle}>Postings of the realm and her commons</div>
          <hr style={rulerStyle} />

          <div style={tabBarStyle}>
            <div
              style={tabStyle(tab === 'postings')}
              onClick={() => setTab('postings')}
            >
              Postings
            </div>
            <div
              style={tabStyle(tab === 'avisa')}
              onClick={() => setTab('avisa')}
            >
              The Avisa
            </div>
            <div
              style={tabStyle(tab === 'roster')}
              onClick={() => setTab('roster')}
            >
              Mercenary Roster
            </div>
          </div>

          {tab === 'postings' && <PostingsTab data={data} act={act} />}
          {tab === 'avisa' && <AvisaTab data={data} act={act} />}
          {tab === 'roster' && <RosterTab data={data} act={act} />}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--snail-hunt" />
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
