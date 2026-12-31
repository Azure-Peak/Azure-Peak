import type { ReactNode } from 'react';
import { Button } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { pageStyle, SEAL_GREEN, SEAL_RED, tintedInk } from './common/parchment';

type Data = {
  ckey: string;
  pq_name: string;
  pq: string;
  commends: number;
  round_points: number;
  rounds_survived: number;
  history: string[];
  is_admin: BooleanLike;
};

const STANDING = /color: (#\w+);?'>(.*?)</;
const AMOUNT = /^([+-][\d.]+) (.*)$/;

export const PlayerQuality = () => {
  const { act, data } = useBackend<Data>();
  const {
    ckey,
    pq_name,
    pq,
    commends,
    round_points,
    rounds_survived,
    history,
    is_admin,
  } = data;

  const [, standingColor, standing] = pq_name.match(STANDING) ?? [];

  const row = (label: string, value: ReactNode) => (
    <div className="Parchment__Field PlayerQuality__Row">
      <span>{label}</span>
      <b>{value}</b>
    </div>
  );

  return (
    <Window title="Player Quality" theme="parchment" width={480} height={520}>
      <Window.Content>
        <div
          className="Parchment Parchment--page PlayerQuality"
          style={{ ...pageStyle, padding: '10px' }}
        >
          <div className="Parchment__Sheet Parchment__Card">
            <div className="Parchment__Header">{ckey}</div>
            {row(
              'PQ',
              <>
                <span
                  style={{ color: standingColor && tintedInk(standingColor) }}
                >
                  {standing ?? pq_name}
                </span>{' '}
                ({pq})
              </>,
            )}
            {row('Commends', commends)}
            {row('Round Contributor Points', round_points)}
            {row('Rounds Survived', rounds_survived)}
            {is_admin ? (
              <div className="PlayerQuality__Admin">
                <Button onClick={() => act('commends')}>Commends</Button>
                <Button onClick={() => act('curses')}>Curses</Button>
              </div>
            ) : null}
          </div>
          <div className="Parchment__Sheet Parchment__Sheet--list">
            <div className="Parchment__Header">History</div>
            <div className="Parchment__Scroll Parchment__Rows">
              {history.length ? (
                history.map((line, index) => (
                  <HistoryLine key={index} line={decodeHtmlEntities(line)} />
                ))
              ) : (
                <div className="PlayerQuality__Empty">
                  No data on record. Create some.
                </div>
              )}
            </div>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};

const HistoryLine = (props: { line: string }) => {
  const [, amount, text] = props.line.match(AMOUNT) ?? [];

  return (
    <div className="PlayerQuality__Line">
      <b style={{ color: amount?.startsWith('-') ? SEAL_RED : SEAL_GREEN }}>
        {amount}
      </b>
      <span>{text ?? props.line}</span>
    </div>
  );
};
