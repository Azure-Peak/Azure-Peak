import type { CSSProperties } from 'react';

import { INK, INK_FAINT } from '../common/parchment';
import type { ChronicleTab } from './types';

type NavButton = {
  key: ChronicleTab;
  name: string;
  top: string;
  bottom: string;
  border: string;
  edge: string;
  text: string;
  solid?: boolean;
};

const TAB_BUTTONS: NavButton[] = [
  {
    key: 'gods',
    name: 'Gods',
    top: '#4a4a5a',
    bottom: '#2a2a3a',
    border: '#6a6a7a',
    edge: '#9a9aaa',
    text: '#e0e0f0',
  },
  {
    key: 'whispers',
    name: 'Whispers',
    top: '#3a2a1a',
    bottom: '#1a120a',
    border: '#5a4a3a',
    edge: '#8a7a6a',
    text: '#d4c4b4',
  },
  {
    key: 'notables',
    name: 'The Realm',
    top: '#2a2a3a',
    bottom: '#0a0a1a',
    border: '#4a4a5a',
    edge: '#7a7a8a',
    text: '#c4c4d4',
  },
  {
    key: 'statistics',
    name: 'Statistics',
    top: '#3a2a0a',
    bottom: '#1a1200',
    border: '#5a4a1a',
    edge: '#8a7a3a',
    text: '#dec97a',
  },
  {
    key: 'economics',
    name: 'Economics',
    top: '#4a3a1a',
    bottom: '#2a1a08',
    border: '#7a5a2a',
    edge: '#b89a4a',
    text: '#f0c759',
  },
  {
    key: 'heroes',
    name: 'Heroes',
    top: '#3a4a5a',
    bottom: '#1a1b2a',
    border: '#6a7b8a',
    edge: '#8f9caa',
    text: '#c0c0d0',
  },
  {
    key: 'villains',
    name: 'Villains',
    top: '#3a1a1a',
    bottom: '#1a0a0a',
    border: '#5a3a3a',
    edge: '#8a6a6a',
    text: '#d4b4b4',
  },
  {
    key: 'outlaws',
    name: 'Outlaws',
    top: '#5a3a0a',
    bottom: '#3a1a0a',
    border: '#7a5a2a',
    edge: '#aa8a5a',
    text: '#ffd494',
  },
];

const LARGE_BUTTONS: NavButton[] = [
  {
    key: 'influences',
    name: 'Influences',
    top: '#3a3a3a',
    bottom: '#1e1e1e',
    border: '#555555',
    edge: '#888888',
    text: '#dddddd',
  },
  {
    key: 'blood_toll',
    name: 'Blood Toll',
    top: '#8a1010',
    bottom: '#3a0606',
    border: '#c43030',
    edge: '#ff5a5a',
    text: '#ffe0e0',
    solid: true,
  },
  {
    key: 'church',
    name: 'Church',
    top: '#6a5420',
    bottom: '#30230a',
    border: '#aa8a38',
    edge: '#e6c46a',
    text: '#f5e6b5',
  },
];

const buttonFill = (button: NavButton, color: string) => {
  if (button.solid) {
    return color;
  }
  const hue = `color-mix(in srgb, ${color} var(--p-nav-depth, 100%), ${button.edge})`;
  return `color-mix(in srgb, ${hue} var(--p-nav-strength, 100%), var(--p-bg))`;
};

const buttonStyle = (
  button: NavButton,
  active: boolean,
  large: boolean,
): CSSProperties => ({
  boxSizing: 'border-box',
  flex: large ? '0 0 176px' : '0 1 126px',
  minWidth: 0,
  padding: large ? '7px 12px' : '5px 4px',
  background: `linear-gradient(to bottom, ${buttonFill(button, button.top)}, ${buttonFill(button, button.bottom)})`,
  border: `1px solid ${button.border}`,
  borderBottom: `2px solid ${button.edge}`,
  borderRadius: '2px',
  boxShadow: '0 1px 3px rgba(0, 0, 0, 0.5)',
  color: button.solid ? button.text : `var(--p-nav-ink, ${button.text})`,
  cursor: 'pointer',
  letterSpacing: large ? '0.08em' : undefined,
  outline: active ? `2px solid ${INK}` : undefined,
  outlineOffset: '1px',
  textAlign: 'center',
});

const ButtonRow = (props: {
  buttons: NavButton[];
  large: boolean;
  tab: ChronicleTab;
  onSelect: (tab: ChronicleTab) => void;
}) => (
  <div
    style={{
      display: 'flex',
      justifyContent: 'center',
      gap: '10px',
      margin: '10px 0',
    }}
  >
    {props.buttons.map((button) => (
      <div
        key={button.key}
        style={buttonStyle(button, button.key === props.tab, props.large)}
        onClick={() => props.onSelect(button.key)}
      >
        {button.name}
      </div>
    ))}
  </div>
);

export const ChronicleNav = (props: {
  tab: ChronicleTab;
  onSelect: (tab: ChronicleTab) => void;
}) => (
  <>
    <ButtonRow buttons={TAB_BUTTONS} large={false} {...props} />
    <ButtonRow buttons={LARGE_BUTTONS} large {...props} />
    <div
      style={{
        borderTop: `1px solid ${INK_FAINT}`,
        width: '80%',
        margin: '14px auto 18px auto',
      }}
    />
  </>
);
