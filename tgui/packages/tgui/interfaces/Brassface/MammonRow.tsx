import {
  cardStyle,
  fieldValueStyle,
  inkButtonStyle,
  SEAL_AMBER,
  SERIF,
} from '../common/parchment';
import type { ActFn } from './types';
import { formatMammon } from '../common/format';

type Props = {
  budget: number;
  act: ActFn;
};

export const MammonRow = (props: Props) => {
  const { budget, act } = props;
  return (
    <div
      style={{
        ...cardStyle,
        display: 'flex',
        alignItems: 'center',
        marginBottom: 0,
      }}
    >
      <div
        style={{
          flex: '0 0 auto',
          fontFamily: SERIF,
          color: SEAL_AMBER,
          marginRight: '12px',
        }}
      >
        Mammon Loaded
      </div>
      <div style={{ ...fieldValueStyle, fontWeight: 'bold' }}>
        {formatMammon(budget)}m
      </div>
      <button
        type="button"
        style={inkButtonStyle({ disabled: budget <= 0 })}
        disabled={budget <= 0}
        onClick={() => act('change')}
      >
        Withdraw as Coin
      </button>
    </div>
  );
};
