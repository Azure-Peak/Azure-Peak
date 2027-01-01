import { useBackend } from '../backend';
import { Window } from '../layouts';
import { ParchmentPage } from './common/parchment';

type Data = {
  ckey: string;
  rows: { name: string; value: string }[];
};

export const PlayerRecord = () => {
  const { data } = useBackend<Data>();
  const { ckey, rows } = data;

  return (
    <Window theme="parchment" width={370} height={260}>
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '10px' }}>
          <div className="Parchment__Sheet Parchment__Sheet--list">
            <div className="Parchment__Header">{ckey}</div>
            <div className="Parchment__Scroll Parchment__Rows">
              {rows.map((row) => (
                <div
                  key={row.name}
                  style={{
                    display: 'flex',
                    justifyContent: 'space-between',
                    gap: '12px',
                    padding: '4px 12px',
                  }}
                >
                  <span style={{ minWidth: 0, overflowWrap: 'anywhere' }}>
                    {row.name}
                  </span>
                  <b>{row.value}</b>
                </div>
              ))}
            </div>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
