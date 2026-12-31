import type { ReactNode } from 'react';

import { useBackend } from '../../backend';
import { compactButtonStyle, INK_SOFT } from './parchment';

export type StewardWindow = 'front' | 'trade' | 'treasury' | 'ledger';

const WINDOWS: { key: StewardWindow; label: string }[] = [
  { key: 'front', label: 'Nerve Master' },
  { key: 'trade', label: 'Trade' },
  { key: 'treasury', label: 'Treasury' },
  { key: 'ledger', label: 'Ledger' },
];

export const StewardHeader = (props: {
  current: StewardWindow;
  children?: ReactNode;
}) => {
  const { act } = useBackend();
  return (
    <div
      className="Parchment__Card Parchment__Sheet"
      style={{
        display: 'flex',
        alignItems: 'center',
        gap: '16px',
        padding: '6px 12px',
      }}
    >
      <div
        style={{
          display: 'flex',
          flex: '1 1 0',
          flexWrap: 'wrap',
          alignItems: 'baseline',
          gap: '2px 16px',
          color: INK_SOFT,
        }}
      >
        {props.children}
      </div>
      <div style={{ display: 'flex', flex: '0 0 auto', gap: '4px' }}>
        {WINDOWS.filter((w) => w.key !== props.current).map((w) => (
          <button
            key={w.key}
            type="button"
            onClick={() => act('open_window', { window: w.key })}
            style={compactButtonStyle()}
          >
            {w.label}
          </button>
        ))}
      </div>
    </div>
  );
};
