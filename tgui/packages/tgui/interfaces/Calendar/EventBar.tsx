import type { CSSProperties } from 'react';

import { FONT_SMALL, SERIF } from '../common/parchment';

const RIBBON_TEXT = '#f7eccb';
const CELL_GAP = 9;
const CELL_PADDING = 4;

type EventBarProps = {
  color: string;
  isDrawn: boolean;
  isStart: boolean;
  daysLeft: number;
  daysLeftInWeek: number;
  label: string;
};

export const EventBar = (props: EventBarProps) => {
  const { color, isDrawn, isStart, daysLeft, daysLeftInWeek, label } = props;
  const isEnd = daysLeft <= daysLeftInWeek;
  const span = Math.min(daysLeft, daysLeftInWeek);
  const bleedLeft = isStart ? 0 : CELL_PADDING;
  const bleedRight = isEnd ? 0 : CELL_PADDING;
  const extraWidth = (span - 1) * CELL_GAP + bleedLeft + bleedRight;
  const style: CSSProperties = {
    position: 'absolute',
    left: `${-bleedLeft}px`,
    width: `calc(${span * 100}% + ${extraWidth}px)`,
    boxSizing: 'border-box',
    height: '100%',
    padding: '0 4px',
    borderRadius: `${isStart ? 2 : 0}px ${isEnd ? '2px 2px' : '0 0'} ${isStart ? 2 : 0}px`,
    background: color,
    color: RIBBON_TEXT,
    fontFamily: SERIF,
    fontSize: FONT_SMALL,
    lineHeight: '17px',
    overflow: 'hidden',
    textOverflow: 'ellipsis',
    whiteSpace: 'nowrap',
    pointerEvents: 'none',
    zIndex: 1,
  };

  return (
    <div style={{ position: 'relative', height: '17px' }}>
      {isDrawn && <div style={style}>{label}</div>}
    </div>
  );
};
