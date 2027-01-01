import { useBackend } from '../backend';
import { Window } from '../layouts';
import { INK_SOFT, ParchmentPage } from './common/parchment';

type Entry = {
  number: number;
  name: string | null;
};

type Data = {
  entries: Entry[];
};

export const MachineDirectory = () => {
  const { data } = useBackend<Data>();

  return (
    <Window width={387} height={420} theme="parchment">
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '6px' }}>
          <div className="Parchment__Sheet Parchment__Sheet--list">
            <div className="Parchment__Scroll Parchment__Rows">
              {data.entries.map((entry, index) => (
                <div
                  key={index}
                  style={{ display: 'flex', padding: '4px 12px' }}
                >
                  <span style={{ flex: '0 0 44px', color: INK_SOFT }}>
                    #{entry.number}
                  </span>
                  <span
                    style={{ flex: 1, minWidth: 0, overflowWrap: 'anywhere' }}
                  >
                    {entry.name}
                  </span>
                </div>
              ))}
            </div>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
