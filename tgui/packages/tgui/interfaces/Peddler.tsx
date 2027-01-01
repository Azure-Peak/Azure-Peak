import { DmIcon } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { formatMammon } from './common/format';
import { MachineField, MachineRows, readText } from './common/MachineWares';
import { ParchmentPage } from './common/parchment';

type Ware = {
  ref: string;
  name: string;
  count: number;
  price: number;
  icon: string;
  icon_state: string;
};

type Data = {
  can_read: BooleanLike;
  locked: BooleanLike;
  money: number;
  wares: Ware[];
};

export const Peddler = () => {
  const { act, data } = useBackend<Data>();
  const locked = !!data.locked;
  const text = (words: string) => readText(!!data.can_read, words);

  return (
    <Window
      title={text('The Peddler, Third Iteration')}
      width={480}
      height={460}
      theme="parchment"
    >
      <Window.Content scrollable>
        <ParchmentPage style={{ padding: '12px' }}>
          <div
            className="Parchment__Sheet"
            style={{ marginBottom: '10px', padding: '0 12px' }}
          >
            <MachineField
              label={text(locked ? 'Stored Mammon' : 'Stored Profits')}
              value={formatMammon(data.money)}
              disabled={data.money <= 0}
              onClick={() => act(locked ? 'change' : 'withdrawgain')}
            />
          </div>
          {!!data.wares.length && (
            <div className="Parchment__Sheet">
              <MachineRows
                priceWidth="66px"
                rows={data.wares.map((ware) => {
                  const params = { ref: ware.ref };
                  return {
                    key: ware.ref,
                    icon: (
                      <DmIcon
                        icon={ware.icon}
                        icon_state={ware.icon_state}
                        width="32px"
                        height="32px"
                        style={{ flex: 'none' }}
                        fallback={<span style={{ flex: '0 0 32px' }} />}
                      />
                    ),
                    name: ware.name,
                    amount: `x${ware.count}`,
                    price: formatMammon(ware.price),
                    button: text(locked ? 'Buy' : 'Take'),
                    onButton: () => act(locked ? 'buy' : 'retrieve', params),
                    onName: locked ? undefined : () => act('setname', params),
                    onPrice: locked ? undefined : () => act('setprice', params),
                  };
                })}
              />
            </div>
          )}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--merchants" />
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
