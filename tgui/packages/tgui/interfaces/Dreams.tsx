import type { ReactNode } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  SEAL_AMBER,
  subtitleStyle,
} from './common/parchment';

type Skill = {
  type: string;
  name: string;
  level: string;
  cost: string;
  can_buy: BooleanLike;
};

type Data = {
  cycle: string;
  points: string;
  skills: Skill[];
  has_special: BooleanLike;
  special_cost: string;
  can_buy_special: BooleanLike;
};

export const Dreams = () => {
  const { act, data } = useBackend<Data>();
  const canBuySpecial = !!data.can_buy_special;

  return (
    <Window
      title="Dreams"
      width={400}
      height={500}
      theme="parchment"
      canClose={false}
    >
      <Window.Content>
        <ParchmentPage
          style={{ boxSizing: 'border-box', height: '100%', padding: '12px' }}
        >
          <div style={subtitleStyle}>
            Dream, for those who dream may reach higher heights
          </div>
          <div className="Parchment__Sheet Parchment__Sheet--list">
            <div
              className="Parchment__Header"
              style={{ display: 'flex', justifyContent: 'space-between' }}
            >
              <span>Cycle {data.cycle}</span>
              <span>Points: {data.points || '0'}</span>
            </div>
            {(!!data.skills.length || !!data.has_special) && (
              <div className="Parchment__Scroll Parchment__Rows">
                {data.skills.map((skill) => (
                  <DreamRow
                    key={skill.type}
                    cost={skill.cost}
                    canBuy={!!skill.can_buy}
                    onBuy={() => act('buy_skill', { skill_type: skill.type })}
                  >
                    {skill.name} ({skill.level})
                  </DreamRow>
                ))}
                {!!data.has_special && (
                  <DreamRow
                    cost={data.special_cost}
                    canBuy={canBuySpecial}
                    onBuy={() => act('buy_special')}
                    note="Specials can have negative or positive effects"
                  >
                    Dream something special
                  </DreamRow>
                )}
              </div>
            )}
          </div>
          <div className="Parchment__Figure Parchment__Figure--unicorn" />
          <div
            style={{ flex: 'none', paddingTop: '10px', textAlign: 'center' }}
          >
            <div style={{ color: INK_SOFT }}>Your points will be retained</div>
            <button
              type="button"
              style={{
                ...inkButtonStyle(),
                marginTop: '4px',
                padding: '5px 28px',
              }}
              onClick={() => act('continue')}
            >
              Continue
            </button>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};

const DreamRow = (props: {
  children: ReactNode;
  cost: string;
  canBuy: boolean;
  onBuy: () => void;
  note?: string;
}) => {
  const { children, cost, canBuy, onBuy, note } = props;
  return (
    <div style={{ padding: '4px 12px' }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
        <button
          type="button"
          disabled={!canBuy}
          style={{
            ...inkButtonStyle({ disabled: !canBuy }),
            flex: 1,
            minWidth: 0,
            textAlign: 'left',
          }}
          onClick={onBuy}
        >
          {children}
        </button>
        <span
          style={{
            flex: '0 0 36px',
            color: SEAL_AMBER,
            fontWeight: 'bold',
            textAlign: 'right',
          }}
        >
          {cost}
        </span>
      </div>
      {!!note && <div style={{ color: INK_SOFT }}>{note}</div>}
    </div>
  );
};
