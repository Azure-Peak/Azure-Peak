import { useState } from 'react';
import { Input } from 'tgui-core/components';

import {
  FONT_BODY,
  INK,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
} from '../common/parchment';
import type { ActFn, CommissionerData } from './types';

const starsIf = (text: string, canRead: boolean) =>
  canRead ? text : text.replace(/[A-Za-z0-9]/g, '*');

const CapStatus = (props: { data: CommissionerData }) => {
  const { data } = props;
  const cap = data.item_cap_per_order;
  const count = data.my_manifest_items;
  const overCap = count > cap;
  return (
    <div
      className="Parchment__Sheet"
      style={{
        padding: '8px 12px',
        marginBottom: '10px',
        fontFamily: SERIF,
        fontSize: FONT_BODY,
        color: INK_SOFT,
      }}
    >
      Your manifest holds{' '}
      <b style={{ color: overCap ? SEAL_RED : INK }}>{count}</b> of {cap}{' '}
      allowed item{cap === 1 ? '' : 's'} per commission.
    </div>
  );
};

export const ManifestTab = (props: {
  data: CommissionerData;
  act: ActFn;
  canRead: boolean;
}) => {
  const { data, act, canRead } = props;
  const lines = data.manifest;
  const total = data.manifest_total;
  const hasAccount = !!data.has_account;
  const balance = data.my_balance;
  const cap = data.item_cap_per_order;
  const itemCount = data.my_manifest_items;
  const hasActive = !!data.has_active_order;
  const overCap = itemCount > cap;
  const canSubmit =
    lines.length > 0 &&
    hasAccount &&
    balance >= total &&
    total > 0 &&
    !overCap &&
    !hasActive;
  const shortfall = total - balance;
  const [note, setNote] = useState('');

  if (lines.length === 0) {
    return (
      <>
        <CapStatus data={data} />
        <div
          className="Parchment__Sheet"
          style={{
            padding: '8px 12px',
            textAlign: 'center',
            color: INK_SOFT,
          }}
        >
          Your manifest is empty. Browse recipes to add work to be commissioned.
        </div>
      </>
    );
  }

  return (
    <>
      <CapStatus data={data} />
      <div
        className="Parchment__Sheet Parchment__Rows"
        style={{ marginBottom: '10px' }}
      >
        {lines.map((line) => (
          <div
            key={line.ref}
            style={{
              display: 'flex',
              alignItems: 'center',
              gap: '8px',
              padding: '6px 12px',
              fontFamily: SERIF,
            }}
          >
            <div style={{ flex: 1, minWidth: 0 }}>
              <div style={{ fontSize: FONT_BODY, color: INK }}>
                {starsIf(line.name, canRead)}
              </div>
              <div
                style={{
                  fontSize: FONT_BODY,
                  color: INK_SOFT,
                }}
              >
                {line.category}
              </div>
            </div>
            <div
              style={{
                flex: '0 0 auto',
                color: SEAL_AMBER,
                fontSize: FONT_BODY,
              }}
            >
              {line.unit_price}m each
            </div>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('manifest_dec', { ref: line.ref, delta: 1 })}
            >
              -
            </button>
            <span
              style={{
                flex: '0 0 32px',
                textAlign: 'center',
                fontSize: FONT_BODY,
                color: INK,
                fontWeight: 'bold',
              }}
            >
              {line.qty}
            </span>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('manifest_inc', { ref: line.ref, delta: 1 })}
            >
              +
            </button>
            <div
              style={{
                flex: '0 0 60px',
                textAlign: 'right',
                fontSize: FONT_BODY,
                color: SEAL_AMBER,
                fontWeight: 'bold',
              }}
            >
              {line.line_total}m
            </div>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('manifest_remove', { ref: line.ref })}
              title="Remove this line"
            >
              x
            </button>
          </div>
        ))}
      </div>

      <div
        className="Parchment__Sheet Parchment__Card"
        style={{ paddingTop: 0 }}
      >
        <div className="Parchment__Field">
          <div
            style={{
              flex: 1,
              fontFamily: SERIF,
              color: SEAL_AMBER,
            }}
          >
            Manifest Total
          </div>
          <div
            style={{
              fontFamily: SERIF,
              fontSize: FONT_BODY,
              color: INK,
              fontWeight: 'bold',
            }}
          >
            {total}m
          </div>
        </div>
        <div className="Parchment__Field">
          <div
            style={{
              flex: 1,
              fontFamily: SERIF,
              color: SEAL_AMBER,
            }}
          >
            Your Balance
          </div>
          <div
            style={{
              fontFamily: SERIF,
              fontSize: FONT_BODY,
              color: hasAccount && balance >= total ? SEAL_GREEN : SEAL_RED,
              fontWeight: 'bold',
            }}
          >
            {hasAccount ? `${balance}m` : '-'}
          </div>
        </div>

        {!hasAccount && (
          <div
            style={{
              marginTop: '8px',
              textAlign: 'center',
              fontSize: FONT_BODY,
              color: SEAL_RED,
            }}
          >
            You have no MEISTER account
          </div>
        )}

        {hasAccount && shortfall > 0 && (
          <div
            style={{
              marginTop: '8px',
              textAlign: 'center',
              fontSize: FONT_BODY,
              color: SEAL_RED,
            }}
          >
            You need {shortfall}m more to post this commission.
          </div>
        )}

        {overCap && (
          <div
            style={{
              marginTop: '8px',
              textAlign: 'center',
              fontSize: FONT_BODY,
              color: SEAL_RED,
            }}
          >
            This commission asks for {itemCount} items; the cap is {cap}. Trim
            the manifest.
          </div>
        )}

        {hasActive && (
          <div
            style={{
              marginTop: '8px',
              textAlign: 'center',
              fontSize: FONT_BODY,
              color: SEAL_RED,
            }}
          >
            You already have an active commission here. Finish or cancel it
            before posting another.
          </div>
        )}

        <div
          style={{
            marginTop: '12px',
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
            fontFamily: SERIF,
          }}
        >
          <span
            style={{
              fontSize: FONT_BODY,
              color: INK_SOFT,
            }}
          >
            Note to the smith (optional):
          </span>
          <Input
            value={note}
            onChange={setNote}
            placeholder="For the militia. Urgent."
            width="100%"
            maxLength={180}
          />
        </div>

        <div
          style={{
            marginTop: '12px',
            display: 'flex',
            gap: '8px',
            justifyContent: 'center',
          }}
        >
          <button
            type="button"
            style={inkButtonStyle({ color: SEAL_GREEN, disabled: !canSubmit })}
            disabled={!canSubmit}
            onClick={() => {
              act('submit_manifest', { note });
              setNote('');
            }}
          >
            Post Commission
          </button>
        </div>

        <div
          style={{
            marginTop: '10px',
            textAlign: 'center',
            fontSize: FONT_BODY,
            color: INK_SOFT,
          }}
        >
          Your deposit are transferred to the machine on the order being
          claimed.
        </div>

        <div
          style={{
            marginTop: '6px',
            textAlign: 'center',
            fontSize: FONT_BODY,
            color: SEAL_RED,
          }}
        >
          Warning: your REAL NAME will be shown on the posted commission.
        </div>
      </div>
    </>
  );
};
