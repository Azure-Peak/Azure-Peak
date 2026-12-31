import type { CSSProperties } from 'react';

import { DayCell } from './DayCell';
import {
  assignBarSlots,
  buildWeekRows,
  type CalendarEvent,
  eventsForDay,
  MAX_BARS_PER_DAY,
} from './shared';

const weekRowStyle = (isCurrentWeek: boolean): CSSProperties => ({
  display: 'grid',
  gridTemplateColumns: 'repeat(7, minmax(0, 1fr))',
  background: isCurrentWeek ? 'var(--pm-sheet-stripe)' : undefined,
});

type MonthGridProps = {
  events: CalendarEvent[];
  daysInMonth: number;
  daysInWeek: number;
  selectedDay: number | null;
  todayDay: number;
  todayWeek: number;
  viewingToday: boolean;
  onSelectDay: (day: number) => void;
};

export const MonthGrid = (props: MonthGridProps) => {
  const {
    events,
    daysInMonth,
    daysInWeek,
    selectedDay,
    todayDay,
    todayWeek,
    viewingToday,
    onSelectDay,
  } = props;

  const slotByEventId = assignBarSlots(events);
  const weeks = buildWeekRows(daysInMonth, daysInWeek);

  return (
    <>
      {weeks.map((row, weekIndex) => {
        const weekNumber = weekIndex + 1;
        const isCurrentWeek = viewingToday && weekNumber === todayWeek;
        return (
          <div key={weekIndex} style={weekRowStyle(isCurrentWeek)}>
            {row.map((day, column) => {
              const dayEvents = eventsForDay(events, day);
              const slotted = dayEvents
                .map((e) => ({ event: e, slot: slotByEventId.get(e.id) ?? 0 }))
                .sort((a, b) => a.slot - b.slot);
              const visible = slotted.slice(0, MAX_BARS_PER_DAY);
              const overflow = slotted.length - visible.length;
              return (
                <DayCell
                  key={day}
                  day={day}
                  lined={column > 0}
                  ruled={weekIndex > 0}
                  daysLeftInWeek={row.length - column}
                  isToday={viewingToday && day === todayDay}
                  isSelected={selectedDay === day}
                  events={dayEvents}
                  visible={visible}
                  overflow={overflow}
                  onClick={() => onSelectDay(day)}
                />
              );
            })}
          </div>
        );
      })}
    </>
  );
};
