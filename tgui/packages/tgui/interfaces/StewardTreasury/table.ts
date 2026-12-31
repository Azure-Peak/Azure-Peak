import type { CSSProperties } from 'react';

import { FONT_SMALL, INK_SOFT } from '../common/parchment';

type Align = 'left' | 'right';

export const tableStyle = (columns: string): CSSProperties => ({
  display: 'grid',
  gridTemplateColumns: columns,
});

export const rowStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'subgrid',
  gridColumn: '1 / -1',
  padding: '0 6px',
};

export const rowClass = (index: number) =>
  index % 2 ? undefined : 'Parchment__Row--odd';

export const headerStyle: CSSProperties = {
  display: 'flex',
  justifyContent: 'space-between',
  alignItems: 'center',
};

export const emptyStyle: CSSProperties = {
  padding: '6px 12px',
  color: INK_SOFT,
  fontStyle: 'italic',
};

export const headCell = (align: Align = 'left'): CSSProperties => ({
  fontSize: FONT_SMALL,
  color: INK_SOFT,
  padding: '4px 6px 2px 6px',
  textAlign: align,
  whiteSpace: 'nowrap',
});

export const bodyCell = (align: Align = 'left'): CSSProperties => ({
  display: 'flex',
  flexDirection: 'column',
  justifyContent: 'center',
  alignItems: align === 'right' ? 'flex-end' : 'flex-start',
  minWidth: 0,
  padding: '4px 6px',
});

export const buttonCell: CSSProperties = {
  ...bodyCell(),
  flexDirection: 'row',
  alignItems: 'center',
  justifyContent: 'flex-end',
  gap: '4px',
};
