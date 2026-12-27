import { INK_FAINT, INK_SOFT, tintedInk } from '../common/parchment';
import {
  CenteredEmpty,
  Empty,
  frameStyle,
  gridStyle,
  pairStyle,
  rowStyle,
  TabHeading,
} from './shared';
import type { GodsSnapshot } from './types';

const MAX_POINTS = 100;
const HEADING = '#e0e0f0';
const SLATE = '#6a6a7a';
const TITLE_COLOR = tintedInk(HEADING);

const RankingRow = (props: { god: GodsSnapshot['rankings'][number] }) => {
  const { name, color, points } = props.god;
  const width = Math.max(0, Math.min(points / MAX_POINTS, 1)) * 100;
  return (
    <div style={rowStyle}>
      <span style={{ width: '80px', color: tintedInk(color) }}>{name}</span>
      <div
        style={{ flex: 1, height: '12px', border: `1px solid ${INK_FAINT}` }}
      >
        <div
          style={{ width: `${width}%`, height: '100%', background: color }}
        />
      </div>
      <span style={{ width: '60px', textAlign: 'right' }}>
        {points}/{MAX_POINTS}
      </span>
    </div>
  );
};

const EventTrack = (props: { track: GodsSnapshot['event_tracks'][number] }) => {
  const { name, events } = props.track;
  return (
    <div style={frameStyle(SLATE)}>
      <div
        style={{
          borderBottom: `1px solid ${SLATE}`,
          color: TITLE_COLOR,
          marginBottom: '8px',
          paddingBottom: '5px',
          textAlign: 'center',
        }}
      >
        {name}
      </div>
      {events.length === 0 && (
        <div style={{ textAlign: 'center' }}>
          <Empty>No events occurred</Empty>
        </div>
      )}
      {events.map((event, index) => (
        <div
          key={index}
          style={{
            borderLeft: `2px solid ${SLATE}`,
            marginBottom: '5px',
            paddingLeft: '8px',
          }}
        >
          <span style={{ color: INK_SOFT }}>{event.label}:</span> {event.value}
        </div>
      ))}
    </div>
  );
};

export const GodsTab = (props: { gods: GodsSnapshot }) => {
  const { interventions, rankings, event_tracks } = props.gods;
  const meddled = event_tracks.some((track) => track.events.length > 0);
  return (
    <>
      <TabHeading color={HEADING}>Gods&apos; Interventions</TabHeading>
      {interventions.length === 0 && (
        <CenteredEmpty>The Gods are silent</CenteredEmpty>
      )}
      {interventions.length > 0 && (
        <div style={gridStyle(3)}>
          {interventions.map((trait, index) => (
            <div key={index} style={frameStyle(SLATE)}>
              <span style={{ color: TITLE_COLOR }}>{trait.name}</span>
              <div style={{ color: INK_SOFT, fontStyle: 'italic' }}>
                {trait.desc}
              </div>
            </div>
          ))}
        </div>
      )}
      <TabHeading color={HEADING}>Ranking of the Gods</TabHeading>
      <div style={{ ...pairStyle, columnGap: '30px', marginBottom: '20px' }}>
        {rankings.map((god) => (
          <RankingRow key={god.name} god={god} />
        ))}
      </div>
      <TabHeading color={HEADING}>Gods&apos; Events</TabHeading>
      {!meddled && (
        <CenteredEmpty>
          The Gods did not meddle with mortals, yet
        </CenteredEmpty>
      )}
      {meddled && (
        <div style={gridStyle(3)}>
          {event_tracks.map((track) => (
            <EventTrack key={track.name} track={track} />
          ))}
        </div>
      )}
    </>
  );
};
