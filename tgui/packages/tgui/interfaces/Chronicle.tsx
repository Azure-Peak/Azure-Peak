import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { StatisticsTab } from './Chronicle/StatisticsTab';
import type { ChronicleData, ChronicleTab } from './Chronicle/types';
import {
  INK_FAINT,
  pageStyle,
  rulerStyle,
  subTabBarStyle,
  subTabStyle,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';

type TabGroup = {
  name: string;
  tabs: { key: ChronicleTab; name: string }[];
};

const TAB_GROUPS: TabGroup[] = [
  {
    name: 'The Realm',
    tabs: [
      { key: 'statistics', name: 'Statistics' },
      { key: 'notables', name: 'Notables' },
      { key: 'economics', name: 'Economics' },
    ],
  },
  {
    name: 'The Gods',
    tabs: [
      { key: 'gods', name: 'Gods' },
      { key: 'influences', name: 'Influences' },
      { key: 'church', name: 'Church' },
    ],
  },
  {
    name: 'Deeds',
    tabs: [
      { key: 'heroes', name: 'Heroes' },
      { key: 'villains', name: 'Villains' },
      { key: 'outlaws', name: 'Outlaws' },
      { key: 'blood_toll', name: 'Blood Toll' },
    ],
  },
  {
    name: 'Whispers',
    tabs: [{ key: 'whispers', name: 'Whispers' }],
  },
];

export const Chronicle = () => {
  const { data } = useBackend<ChronicleData>();
  const [tab, setTab] = useState<ChronicleTab>('statistics');
  const activeGroup =
    TAB_GROUPS.find((group) => group.tabs.some((entry) => entry.key === tab)) ??
    TAB_GROUPS[0];
  return (
    <Window title="The Chronicle" width={1100} height={800} theme="parchment">
      <Window.Content scrollable>
        <div style={{ ...pageStyle, padding: '10px 18px 18px 18px' }}>
          <div style={titleStyle}>The Chronicle</div>
          <div style={tabBarStyle}>
            {TAB_GROUPS.map((group) => (
              <div
                key={group.name}
                style={tabStyle(group === activeGroup)}
                onClick={() => setTab(group.tabs[0].key)}
              >
                {group.name}
              </div>
            ))}
          </div>
          {activeGroup.tabs.length > 1 && (
            <div style={{ ...subTabBarStyle, justifyContent: 'center' }}>
              {activeGroup.tabs.map((entry) => (
                <div
                  key={entry.key}
                  style={subTabStyle(entry.key === tab)}
                  onClick={() => setTab(entry.key)}
                >
                  {entry.name}
                </div>
              ))}
            </div>
          )}
          <hr style={rulerStyle} />
          {tab === 'statistics' ? (
            <StatisticsTab statistics={data.statistics} />
          ) : (
            <div style={{ textAlign: 'center', color: INK_FAINT }}>
              This page has yet to be written.
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
