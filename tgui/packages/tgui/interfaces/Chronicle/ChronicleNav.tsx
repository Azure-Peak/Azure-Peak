import type { CSSProperties } from 'react';

import { SEAL_RED, subTabStyle } from '../common/parchment';
import type { ChronicleTab } from './types';

type NavButton = {
  key: ChronicleTab;
  name: string;
  color?: string;
};

const TAB_ROWS: NavButton[][] = [
  [
    { key: 'gods', name: 'Gods' },
    { key: 'whispers', name: 'Whispers' },
    { key: 'notables', name: 'The Realm' },
    { key: 'statistics', name: 'Statistics' },
    { key: 'economics', name: 'Economics' },
    { key: 'heroes', name: 'Heroes' },
    { key: 'villains', name: 'Villains' },
    { key: 'outlaws', name: 'Outlaws' },
  ],
  [
    { key: 'influences', name: 'Influences' },
    { key: 'blood_toll', name: 'Blood Toll', color: SEAL_RED },
    { key: 'church', name: 'Church' },
  ],
];

const buttonStyle = (button: NavButton, active: boolean): CSSProperties => ({
  ...subTabStyle(active),
  ...(button.color && { color: button.color }),
  boxSizing: 'border-box',
  flex: '0 1 126px',
  minWidth: 0,
  padding: '5px 4px',
  textAlign: 'center',
});

export const ChronicleNav = (props: {
  tab: ChronicleTab;
  onSelect: (tab: ChronicleTab) => void;
}) => (
  <div style={{ marginBottom: '10px' }}>
    {TAB_ROWS.map((row, index) => (
      <div
        key={index}
        style={{
          display: 'flex',
          justifyContent: 'center',
          gap: '8px',
          marginTop: '8px',
        }}
      >
        {row.map((button) => (
          <div
            key={button.key}
            style={buttonStyle(button, button.key === props.tab)}
            onClick={() => props.onSelect(button.key)}
          >
            {button.name}
          </div>
        ))}
      </div>
    ))}
  </div>
);
