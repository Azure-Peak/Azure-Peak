import type { CSSProperties } from 'react';

import { FONT_BODY, INK, INK_FAINT, INK_SOFT } from '../common/parchment';
import { EventBar } from './EventBar';
import type { CalendarEvent } from './shared';

type SlottedEvent = { event: CalendarEvent; slot: number };

type DayCellProps = {
  day: number;
  lined: boolean;
  ruled: boolean;
  daysLeftInWeek: number;
  isToday: boolean;
  isSelected: boolean;
  events: CalendarEvent[];
  visible: SlottedEvent[];
  overflow: number;
  onClick: () => void;
};

const CELL_LINE = '1px solid var(--pm-groove-dark)';

const cellStyle = (props: DayCellProps): CSSProperties => ({
  boxSizing: 'border-box',
  height: '66px',
  padding: '3px 4px',
  cursor: 'pointer',
  borderLeft: props.lined ? CELL_LINE : undefined,
  borderTop: props.ruled ? CELL_LINE : undefined,
  background: props.isSelected ? 'var(--p-tab-pressed)' : undefined,
  boxShadow: props.isToday
    ? 'inset 0 0 0 2px var(--pm-link)'
    : props.isSelected
      ? 'var(--p-tab-pressed-shadow)'
      : undefined,
  display: 'flex',
  flexDirection: 'column',
  fontSize: FONT_BODY,
  color: INK,
});

const dayNumberStyle = (isToday: boolean): CSSProperties => ({
  color: isToday ? INK : INK_SOFT,
  lineHeight: 1.3,
});

const barsContainerStyle: CSSProperties = {
  marginTop: 'auto',
  display: 'flex',
  flexDirection: 'column',
  gap: '1px',
};

const overflowStyle: CSSProperties = {
  fontSize: FONT_BODY,
  color: INK_FAINT,
  textAlign: 'right',
  paddingRight: '2px',
};

export const DayCell = (props: DayCellProps) => {
  const { day, lined, daysLeftInWeek, isToday, events, visible } = props;
  const { overflow, onClick } = props;
  return (
    <div
      style={cellStyle(props)}
      onClick={onClick}
      title={events.map((e) => e.title).join(', ')}
    >
      <div style={dayNumberStyle(isToday)}>{day}</div>
      <div style={barsContainerStyle}>
        {visible.map(({ event: e }) => (
          <EventBar
            key={e.id}
            color={e.color_tag}
            isDrawn={day === e.day || !lined}
            isStart={day === e.day}
            daysLeft={e.day + e.duration_days - day}
            daysLeftInWeek={daysLeftInWeek}
            label={e.title}
          />
        ))}
        {overflow > 0 && <div style={overflowStyle}>+{overflow} more</div>}
      </div>
    </div>
  );
};
