import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { formatMammon } from './common/format';
import { MachineField, MachineRows, readText } from './common/MachineWares';
import { choiceButtonStyle, INK_SOFT, ParchmentPage } from './common/parchment';

type Ware = {
  ref: string;
  name: string;
  volume?: number;
  unit?: string;
  price?: number;
  price_text?: string;
  free?: BooleanLike;
};

type Data = {
  can_read: BooleanLike;
  locked: BooleanLike;
  money: number;
  bottle_type?: string;
  vials?: number;
  bottles?: number;
  wares: Ware[];
  empty: BooleanLike;
};

const BOTTLE_TYPES = ['vials', 'bottles'];

export const PotionSeller = () => {
  const { act, data } = useBackend<Data>();
  const locked = !!data.locked;
  const canRead = !!data.can_read;
  const text = (words: string) => readText(canRead, words);

  const priceOf = (ware: Ware) => {
    if (ware.price_text !== undefined) {
      return ware.price_text;
    }
    if (locked && !ware.price) {
      return 'Free';
    }
    return `${formatMammon(ware.price)} ${text('per dram')}`;
  };

  return (
    <Window
      title={text('Potion Seller, First Iteration')}
      width={520}
      height={500}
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
            {canRead && (
              <>
                <MachineField
                  label="Currently dispensing"
                  value={BOTTLE_TYPES.map((type) => (
                    <button
                      key={type}
                      type="button"
                      style={choiceButtonStyle(data.bottle_type === type)}
                      onClick={() => act('set_bottle_type', { type })}
                    >
                      {type}
                    </button>
                  ))}
                />
                <MachineField
                  label="Vials remaining"
                  value={data.vials}
                  disabled={!data.vials}
                  onClick={locked ? undefined : () => act('remove_vial')}
                />
                <MachineField
                  label="Bottles remaining"
                  value={data.bottles}
                  disabled={!data.bottles}
                  onClick={locked ? undefined : () => act('remove_bottle')}
                />
              </>
            )}
          </div>
          {(!!data.empty || !!data.wares.length) && (
            <div className="Parchment__Sheet">
              {data.empty ? (
                <div
                  style={{
                    padding: '10px 12px',
                    color: INK_SOFT,
                    textAlign: 'center',
                  }}
                >
                  No reagents inserted
                </div>
              ) : (
                <MachineRows
                  priceWidth="112px"
                  rows={data.wares.map((ware) => {
                    const params = { ref: ware.ref };
                    const free = locked && (!!ware.free || ware.price === 0);
                    return {
                      key: ware.ref,
                      name: ware.name,
                      amount:
                        ware.volume === undefined
                          ? undefined
                          : `${formatMammon(ware.volume)} ${ware.unit}`,
                      price: priceOf(ware),
                      button: text(locked && !free ? 'Buy' : 'Take'),
                      onButton: () => act(locked ? 'buy' : 'retrieve', params),
                      onName: locked ? undefined : () => act('setname', params),
                      onPrice: locked
                        ? undefined
                        : () => act('setprice', params),
                    };
                  })}
                />
              )}
            </div>
          )}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--druggist" />
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
