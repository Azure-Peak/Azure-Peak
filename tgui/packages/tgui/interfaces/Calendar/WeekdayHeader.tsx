import type { CSSProperties } from 'react';

import { FONT_BODY, INK_SOFT } from '../common/parchment';

const rowStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'repeat(7, 1fr)',
  borderBottom: '1px solid var(--pm-edge)',
};

const cellStyle: CSSProperties = {
  textAlign: 'center',
  fontSize: FONT_BODY,
  color: INK_SOFT,
  padding: '4px 0',
};

type Props = { names: string[] };

export const WeekdayHeader = ({ names }: Props) => (
  <div style={rowStyle}>
    {names.map((name) => (
      <div key={name} style={cellStyle}>
        {name}
      </div>
    ))}
  </div>
);
