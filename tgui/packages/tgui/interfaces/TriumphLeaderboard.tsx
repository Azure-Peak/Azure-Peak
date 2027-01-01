import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  FONT_SMALL,
  INK_SOFT,
  ParchmentPage,
  tintedInk,
} from './common/parchment';

type Data = {
  champions: { key: string; triumphs: number; color: string }[];
  triumph_average: string | null;
  pq_average: string | null;
  total_player_deaths: string | null;
  total_hours_lived: string | null;
  most_played_classes: string[];
};

const ROW_STYLE = {
  display: 'grid',
  gridTemplateColumns: '24px minmax(0, 1fr) auto',
  gap: '8px',
  padding: '0 12px',
};

const STAT_STYLE = {
  justifyContent: 'space-between',
  padding: '2px 12px',
};

export const TriumphLeaderboard = () => {
  const { data } = useBackend<Data>();
  const { champions, most_played_classes } = data;
  const stats = [
    ['Triumph average', data.triumph_average],
    ['PQ average', data.pq_average],
    ['Total player deaths', data.total_player_deaths],
    ['Total hours lived', data.total_hours_lived],
  ];

  return (
    <Window
      title="Champions of Azure"
      theme="parchment"
      width={320}
      height={760}
    >
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '10px' }}>
          <div
            className="Parchment__Sheet Parchment__Sheet--list"
            style={{ flex: '0 1 auto', minHeight: 0, marginBottom: '10px' }}
          >
            <div className="Parchment__Scroll Parchment__Rows">
              {champions.length ? (
                champions.map(({ key, triumphs, color }, index) => (
                  <div
                    key={key}
                    style={{ ...ROW_STYLE, color: tintedInk(color) }}
                  >
                    <span style={{ textAlign: 'right' }}>{index + 1}.</span>
                    <span
                      title={key}
                      style={{
                        overflow: 'hidden',
                        textOverflow: 'ellipsis',
                        whiteSpace: 'nowrap',
                      }}
                    >
                      {key}
                    </span>
                    <b>{triumphs}</b>
                  </div>
                ))
              ) : (
                <div style={{ padding: '6px 12px' }}>
                  The hall of triumphs is quite empty, Yes?
                </div>
              )}
            </div>
          </div>
          <div
            className="Parchment__Sheet Parchment__Card"
            style={{ flex: 'none', margin: 0, padding: '0 12px 6px' }}
          >
            {stats.map(([label, value]) => (
              <div key={label} className="Parchment__Field" style={STAT_STYLE}>
                <span>{label}</span>
                <b>{value ?? 'N/A'}</b>
              </div>
            ))}
            <div className="Parchment__Header" style={{ marginTop: 0 }}>
              Most played classes
            </div>
            {most_played_classes.length ? (
              <ol style={{ margin: 0, paddingLeft: '24px' }}>
                {most_played_classes.map((name) => (
                  <li key={name}>{name}</li>
                ))}
              </ol>
            ) : (
              'N/A'
            )}
          </div>
          <div
            style={{
              flex: 'none',
              marginTop: '8px',
              color: INK_SOFT,
              fontSize: FONT_SMALL,
              lineHeight: 1.3,
              textAlign: 'center',
            }}
          >
            Only players with at least 3 hours of living playtime are eligible.
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
