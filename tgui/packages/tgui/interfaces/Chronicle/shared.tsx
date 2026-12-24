import type { CSSProperties, ReactNode } from 'react';

import {
  INK,
  INK_FAINT,
  tintedInk,
} from '../common/parchment';
import type { StatRow } from './types';

export const pairStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: '1fr 1fr',
  columnGap: '18px',
  alignItems: 'start',
};

export const rowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '1px 0',
};

export const Empty = (props: { children: string }) => (
  <i style={{ color: INK_FAINT }}>{props.children}</i>
);

export const TabHeading = (props: { color: string; children: ReactNode }) => {
  const color = tintedInk(props.color);
  return (
    <>
      <div
        style={{
          color,
          fontSize: '1.2em',
          textAlign: 'center',
          marginBottom: '8px',
        }}
      >
        {props.children}
      </div>
      <div
        style={{
          background: color,
          height: '1px',
          width: '80%',
          margin: '0 auto 14px auto',
        }}
      />
    </>
  );
};

export const SealedNote = () => (
  <div
    style={{
      color: INK_FAINT,
      fontStyle: 'italic',
      marginBottom: '15px',
      textAlign: 'center',
    }}
  >
    Portraits are sealed until the Chronicle closes at round&apos;s end.
  </div>
);

export const frameInk = (color: string) =>
  `oklch(from ${color} min(l, var(--p-tint-max)) c h)`;

export const frameStyle = (color: string): CSSProperties => ({
  background: `color-mix(in srgb, ${color} 14%, transparent)`,
  border: `1px solid ${frameInk(color)}`,
  borderRadius: '4px',
  padding: '10px 12px',
  minWidth: 0,
});

export const subTabStyle = (color: string, active: boolean): CSSProperties => ({
  background: `color-mix(in srgb, ${color} ${active ? 35 : 10}%, transparent)`,
  border: `1px solid ${active ? frameInk(color) : `color-mix(in srgb, ${frameInk(color)} 45%, transparent)`}`,
  borderRadius: '3px',
  color: tintedInk(color),
  cursor: 'pointer',
  padding: '3px 12px',
});

export const gridStyle = (columns: number, gap = '15px'): CSSProperties => ({
  display: 'grid',
  gridTemplateColumns: `repeat(${columns}, minmax(0, 1fr))`,
  gap,
  marginBottom: '20px',
});

export const CenteredEmpty = (props: { children: string }) => (
  <div style={{ textAlign: 'center', padding: '20px 0' }}>
    <Empty>{props.children}</Empty>
  </div>
);

export const StatList = (props: { rows: StatRow[] }) => (
  <div>
    {props.rows.map((row) => (
      <div key={row.label} style={rowStyle}>
        <span style={{ flex: 1, color: tintedInk(row.color) }}>{row.label}:</span>
        <span style={{ color: INK }}>{row.value}</span>
      </div>
    ))}
  </div>
);
