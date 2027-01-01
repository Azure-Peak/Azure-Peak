import { useState } from 'react';

import { useBackend } from '../../backend';
import { formatMammon } from '../common/format';
import { MinutesLeft } from '../common/MinutesLeft';
import {
  FONT_BODY,
  FONT_SMALL,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SERIF,
} from '../common/parchment';
import type {
  CommissionCatalogEntry,
  CommissionOrder,
  CommissionRow,
  Data,
} from './types';

const ROW = 'minmax(0, 1fr) 80px 110px 120px';

const minutes = (n: number) => `${n} ${n === 1 ? 'minute' : 'minutes'}`;
const capitalize = (s: string) => s.charAt(0).toUpperCase() + s.slice(1);

const CommissionLine = (props: {
  row: CommissionRow;
  entry?: CommissionCatalogEntry;
  open: boolean;
  onToggle: () => void;
  onCommission: () => void;
}) => {
  const { row, entry, open } = props;
  const contents = entry?.contents;
  const expandable = !!contents?.length;
  return (
    <div
      style={{
        display: 'grid',
        gridTemplateColumns: ROW,
        gap: '8px',
        alignItems: 'center',
        padding: '4px 12px',
      }}
    >
      <button
        type="button"
        onClick={expandable ? props.onToggle : undefined}
        style={{
          minWidth: 0,
          padding: 0,
          border: 'none',
          background: 'transparent',
          textAlign: 'left',
          cursor: expandable ? 'pointer' : 'default',
          fontFamily: SERIF,
          fontSize: FONT_BODY,
          color: INK,
        }}
      >
        <b>{entry?.name}</b>
        {expandable && (
          <span style={{ fontSize: FONT_SMALL, color: INK_SOFT }}>
            {' '}
            {open ? '▴' : '▾'}
          </span>
        )}
        <div style={{ fontSize: FONT_SMALL, color: INK_SOFT }}>
          {entry?.desc}
        </div>
      </button>
      <span style={{ textAlign: 'right', color: INK }}>
        {formatMammon(row.price)}m
      </span>
      <span
        style={{
          fontSize: FONT_SMALL,
          color: row.stock > 0 ? INK_SOFT : INK_FAINT,
        }}
      >
        {row.stock} of {entry?.daily_stock} left today
      </span>
      <button
        type="button"
        disabled={!!row.blocker}
        title={row.blocker || undefined}
        onClick={props.onCommission}
        style={{
          ...inkButtonStyle({ color: SEAL_AMBER, disabled: !!row.blocker }),
          width: '100%',
        }}
      >
        Commission
      </button>
      {open && contents && contents.length > 0 && (
        <div
          style={{
            gridColumn: '1 / -1',
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fill, minmax(200px, 1fr))',
            gap: '2px 12px',
            padding: '0 0 4px 12px',
            fontSize: FONT_SMALL,
            color: INK_SOFT,
          }}
        >
          {contents.map((item, j) => (
            <span key={j}>
              {capitalize(item.name)}
              {item.count > 1 ? ` ×${item.count}` : ''}
            </span>
          ))}
        </div>
      )}
    </div>
  );
};

const OrderLine = (props: { order: CommissionOrder }) => {
  return (
    <div style={{ display: 'flex', gap: '8px', padding: '4px 12px' }}>
      <span style={{ color: INK }}>{props.order.name}</span>
      <span
        style={{ marginLeft: 'auto', fontSize: FONT_SMALL, color: INK_SOFT }}
      >
        arrives in <MinutesLeft seconds={props.order.seconds_left} />
      </span>
    </div>
  );
};

export const CommissionsView = (props: { data: Data }) => {
  const { act } = useBackend<Data>();
  const { kits, local, orders } = props.data.commissions;
  const catalog = props.data.commission_catalog;
  const lead_minutes = props.data.commission_lead_minutes;
  const [open, setOpen] = useState<Record<string, boolean>>({});
  const toggle = (ref: string) => setOpen({ ...open, [ref]: !open[ref] });

  return (
    <div>
      <div className="Parchment__Sheet" style={{ marginBottom: '10px' }}>
        <div className="Parchment__Header">Special Commission</div>
        <div style={{ color: INK_SOFT, padding: '6px 12px' }}>
          Orders are delivered from the Royal Armoury {minutes(lead_minutes)}{' '}
          after a commission.
        </div>
        <div className="Parchment__Rows">
          {kits.map((kit) => (
            <CommissionLine
              key={kit.ref}
              row={kit}
              entry={catalog[kit.ref]}
              open={!!open[kit.ref]}
              onToggle={() => toggle(kit.ref)}
              onCommission={() => act('place_commission', { ref: kit.ref })}
            />
          ))}
        </div>
      </div>

      <div className="Parchment__Sheet" style={{ marginBottom: '10px' }}>
        <div className="Parchment__Header">Local Commission</div>
        <div style={{ color: INK_SOFT, padding: '6px 12px' }}>
          Delivered to the warehouse at once.
        </div>
        <div className="Parchment__Rows">
          {(local || []).map((row) => (
            <CommissionLine
              key={row.ref}
              row={row}
              entry={catalog[row.ref]}
              open={false}
              onToggle={() => undefined}
              onCommission={() =>
                act('place_local_commission', { ref: row.ref })
              }
            />
          ))}
        </div>
      </div>

      <div className="Parchment__Sheet">
        <div className="Parchment__Header">On Order</div>
        <div className="Parchment__Rows">
          {orders.length ? (
            orders.map((order, i) => <OrderLine key={i} order={order} />)
          ) : (
            <div
              style={{
                padding: '6px 12px',
                color: INK_SOFT,
                fontStyle: 'italic',
              }}
            >
              Nothing on order.
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
