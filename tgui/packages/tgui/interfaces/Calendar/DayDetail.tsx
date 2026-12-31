import type { CSSProperties } from 'react';

import { FONT_BODY, INK, INK_SOFT, tintedInk } from '../common/parchment';
import type { CalendarEvent } from './shared';

const eventTitleStyle = (color: string): CSSProperties => ({
  fontWeight: 'bold',
  fontSize: FONT_BODY,
  color: color ? tintedInk(color) : INK,
  marginBottom: '2px',
});

const eventDescStyle: CSSProperties = {
  fontSize: FONT_BODY,
  color: INK,
  marginBottom: '6px',
  lineHeight: 1.45,
};

const splitParagraphs = (text: string): string[] =>
  text
    .split(/\n{2,}/)
    .map((p) => p.trim())
    .filter((p) => p.length > 0);

const eventSpanStyle: CSSProperties = {
  fontSize: FONT_BODY,
  color: INK_SOFT,
};

const emptyHintStyle: CSSProperties = {
  textAlign: 'center',
  fontStyle: 'italic',
  color: INK_SOFT,
  fontSize: FONT_BODY,
};

const eventRowStyle: CSSProperties = {
  marginBottom: '10px',
};

type DayDetailProps = {
  monthName: string;
  year: number;
  selectedDay: number | null;
  events: CalendarEvent[];
};

export const DayDetail = (props: DayDetailProps) => {
  const { monthName, year, selectedDay, events } = props;
  return (
    <div
      className="Parchment__Sheet Parchment__Sheet--list"
      style={{ flex: 1 }}
    >
      {selectedDay !== null && (
        <div className="Parchment__Header">
          {monthName} {selectedDay}, {year} AP
        </div>
      )}
      <div
        key={`${monthName}-${selectedDay}`}
        className="Parchment__Scroll"
        style={{
          flex: 1,
          display: 'flex',
          flexDirection: 'column',
          padding: '8px 12px',
        }}
      >
        <div style={{ flexShrink: 0 }}>
          {selectedDay === null ? (
            <div style={emptyHintStyle}>Click a day to see its festivals.</div>
          ) : events.length === 0 ? (
            <div style={emptyHintStyle}>No events on this date.</div>
          ) : (
            events.map((e) => (
              <div key={e.id} style={eventRowStyle}>
                <div style={eventTitleStyle(e.color_tag)}>{e.title}</div>
                {e.desc &&
                  splitParagraphs(e.desc).map((para, i) => (
                    <div key={i} style={eventDescStyle}>
                      {para}
                    </div>
                  ))}
                {e.duration_days > 1 && (
                  <div style={eventSpanStyle}>
                    {monthName} {e.day}
                    {' - '}
                    {monthName} {e.day + e.duration_days - 1}
                  </div>
                )}
              </div>
            ))
          )}
        </div>
        <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--ploughmen" />
      </div>
    </div>
  );
};
