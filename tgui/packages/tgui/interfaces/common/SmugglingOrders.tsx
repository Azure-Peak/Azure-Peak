import { type CSSProperties, useState } from 'react';
import { NumberInput } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import {
  compactButtonStyle,
  INK_SOFT,
  PARCHMENT_SHADOW,
  SEAL_AMBER,
  sectionHeaderStyle,
} from './parchment';

export type SmugglingOrder = {
  id: string;
  goods: { name: string; wanted: number; pay: number }[];
  total_pay: number;
  share: number;
  region: string | null;
  taken: BooleanLike;
  minutes_left: number;
};

const cellStyle: CSSProperties = {
  padding: '4px 8px 4px 0',
  borderBottom: `1px dashed ${PARCHMENT_SHADOW}`,
  textAlign: 'left',
  verticalAlign: 'middle',
};

const headStyle: CSSProperties = {
  ...cellStyle,
  color: INK_SOFT,
  whiteSpace: 'nowrap',
};

const numberStyle: CSSProperties = {
  textAlign: 'right',
  whiteSpace: 'nowrap',
};

const OrderRow = (props: {
  order: SmugglingOrder;
  shareMin: number;
  shareMax: number;
  onTake: (id: string, share: number) => void;
}) => {
  const { order } = props;
  const [picked, setPicked] = useState(order.share);
  const share = order.taken ? order.share : picked;
  return (
    <tr>
      <td style={cellStyle}>
        {order.goods.map((good) => (
          <div key={good.name} title={`${good.pay}m each`}>
            {good.wanted} {good.name}
          </div>
        ))}
      </td>
      <td style={cellStyle}>{order.region}</td>
      <td style={{ ...cellStyle, ...numberStyle }}>{order.total_pay}m</td>
      <td style={{ ...cellStyle, ...numberStyle }}>
        {order.taken ? (
          `${share}%`
        ) : (
          <NumberInput
            step={5}
            minValue={props.shareMin}
            maxValue={props.shareMax}
            unit="%"
            width="55px"
            value={picked}
            onChange={setPicked}
          />
        )}{' '}
        ({Math.floor((order.total_pay * share) / 100)}m)
      </td>
      <td style={{ ...cellStyle, ...numberStyle }}>
        {order.taken ? `${order.minutes_left} min` : 'Until dawn'}
      </td>
      <td style={{ ...cellStyle, ...numberStyle, paddingRight: 0 }}>
        {order.taken ? (
          <span style={{ color: SEAL_AMBER }}>Taken</span>
        ) : (
          <button
            type="button"
            style={compactButtonStyle({})}
            onClick={() => props.onTake(order.id, picked)}
          >
            Take
          </button>
        )}
      </td>
    </tr>
  );
};

export const SmugglingOrders = (props: {
  orders?: SmugglingOrder[];
  deliveries?: number;
  quietOrders?: number;
  bonusAfter?: number;
  bonusPercent?: number;
  shareMin?: number;
  shareMax?: number;
  onTake: (id: string, share: number) => void;
}) => {
  const orders = props.orders || [];
  return (
    <div>
      <div style={sectionHeaderStyle}>Smuggling Orders</div>
      <div style={{ color: INK_SOFT }}>
        Delivered this dae: {props.deliveries ?? 0}. Orders past{' '}
        {props.quietOrders ?? 0} raise threat and alert the Duke and Steward. Deliveries past the first{' '}
        {props.bonusAfter ?? 0} pay {props.bonusPercent ?? 0}% more.
      </div>
      {orders.length === 0 ? (
        <div style={{ color: INK_SOFT }}>No orders right now.</div>
      ) : (
        <table style={{ width: '100%', borderCollapse: 'collapse' }}>
          <thead>
            <tr>
              <th style={headStyle}>Demands</th>
              <th style={headStyle}>Region</th>
              <th style={{ ...headStyle, ...numberStyle }}>Pay</th>
              <th style={{ ...headStyle, ...numberStyle }}>Bathhouse Share</th>
              <th style={{ ...headStyle, ...numberStyle }}>Time Left</th>
              <th style={headStyle} />
            </tr>
          </thead>
          <tbody>
            {orders.map((order) => (
              <OrderRow
                key={order.id}
                order={order}
                shareMin={props.shareMin ?? 0}
                shareMax={props.shareMax ?? 100}
                onTake={props.onTake}
              />
            ))}
          </tbody>
        </table>
      )}
    </div>
  );
};
