import type { CSSProperties } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import {
  compactButtonStyle,
  INK_SOFT,
  PARCHMENT_SHADOW,
  SEAL_AMBER,
  sectionHeaderStyle,
} from './parchment';

export type SmugglingOrder = {
  goods: { name: string; wanted: number; pay: number }[];
  total_pay: number;
  share: number;
  deposit: number;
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

export const SmugglingOrders = (props: {
  orders?: SmugglingOrder[];
  deliveries?: number;
  quietOrders?: number;
  onTake: (index: number) => void;
}) => {
  const orders = props.orders || [];
  return (
    <div>
      <div style={sectionHeaderStyle}>Smuggling Orders</div>
      <div style={{ color: INK_SOFT }}>
        Delivered this dae: {props.deliveries ?? 0}. Orders past{' '}
        {props.quietOrders ?? 0} raise threat.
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
              <th
                style={{ ...headStyle, ...numberStyle }}
                title="Taken from the Bathhouse Fund. Returned when the order is delivered."
              >
                Deposit
              </th>
              <th style={{ ...headStyle, ...numberStyle }}>Time Left</th>
              <th style={headStyle} />
            </tr>
          </thead>
          <tbody>
            {orders.map((order, i) => (
              <tr key={`${i}-${order.goods.map((good) => good.name).join()}`}>
                <td style={cellStyle}>
                  {order.goods.map((good) => (
                    <div key={good.name} title={`${good.pay}m each`}>
                      {good.wanted} {good.name}
                    </div>
                  ))}
                </td>
                <td style={cellStyle}>{order.region}</td>
                <td style={{ ...cellStyle, ...numberStyle }}>
                  {order.total_pay}m
                </td>
                <td style={{ ...cellStyle, ...numberStyle }}>{order.share}m</td>
                <td style={{ ...cellStyle, ...numberStyle }}>
                  {order.deposit}m
                </td>
                <td style={{ ...cellStyle, ...numberStyle }}>
                  {order.minutes_left} min
                </td>
                <td style={{ ...cellStyle, ...numberStyle, paddingRight: 0 }}>
                  {order.taken ? (
                    <span style={{ color: SEAL_AMBER }}>Taken</span>
                  ) : (
                    <button
                      type="button"
                      style={compactButtonStyle({})}
                      onClick={() => props.onTake(i + 1)}
                    >
                      Take
                    </button>
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </div>
  );
};
