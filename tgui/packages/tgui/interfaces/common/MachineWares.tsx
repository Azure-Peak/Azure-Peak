import type { CSSProperties, ReactNode } from 'react';

import { INK, inkButtonStyle, SEAL_AMBER } from './parchment';

const keepsLetter = (letter: string, index: number) =>
  letter === ' ' || (letter.charCodeAt(0) * 7 + index * 13) % 4 === 0;

export const starredText = (text: string) =>
  [...text]
    .map((letter, index) => (keepsLetter(letter, index) ? letter : '*'))
    .join('');

export const readText = (canRead: boolean, text: string) =>
  canRead ? text : starredText(text);

export const MachineButton = (props: {
  children: ReactNode;
  disabled?: boolean;
  onClick: () => void;
  style?: CSSProperties;
}) => {
  const { children, disabled, onClick, style } = props;
  return (
    <button
      type="button"
      disabled={disabled}
      style={{ ...inkButtonStyle({ disabled }), ...style }}
      onClick={onClick}
    >
      {children}
    </button>
  );
};

const LABEL_STYLE: CSSProperties = { width: '170px', textAlign: 'left' };

export const MachineField = (props: {
  label: string;
  value: ReactNode;
  disabled?: boolean;
  onClick?: () => void;
}) => {
  const { label, value, disabled, onClick } = props;
  return (
    <div
      className="Parchment__Field"
      style={{ alignItems: 'center', gap: '12px' }}
    >
      {onClick ? (
        <MachineButton
          disabled={disabled}
          style={LABEL_STYLE}
          onClick={onClick}
        >
          {label}
        </MachineButton>
      ) : (
        <span
          style={{
            ...LABEL_STYLE,
            boxSizing: 'border-box',
            padding: '3px 11px',
            color: SEAL_AMBER,
          }}
        >
          {label}
        </span>
      )}
      <span style={{ color: INK, fontWeight: 'bold' }}>{value}</span>
    </div>
  );
};

export type MachineRow = {
  key: string;
  icon?: ReactNode;
  name: string;
  amount?: string;
  price: string;
  button: string;
  onButton: () => void;
  onName?: () => void;
  onPrice?: () => void;
};

const NAME_STYLE: CSSProperties = {
  maxWidth: '100%',
  overflowWrap: 'anywhere',
  textAlign: 'left',
};

export const MachineRows = (props: {
  rows: MachineRow[];
  priceWidth: string;
}) => (
  <div className="Parchment__Rows">
    {props.rows.map((row) => (
      <div
        key={row.key}
        style={{
          display: 'flex',
          alignItems: 'center',
          gap: '10px',
          minHeight: '40px',
          padding: '3px 12px',
          lineHeight: 1.3,
        }}
      >
        {row.icon}
        <div style={{ flex: 1, minWidth: 0 }}>
          {row.onName ? (
            <MachineButton style={NAME_STYLE} onClick={row.onName}>
              {row.name}
            </MachineButton>
          ) : (
            <span style={{ ...NAME_STYLE, fontWeight: 'bold' }}>
              {row.name}
            </span>
          )}
        </div>
        {row.amount !== undefined && (
          <span style={{ flex: 'none', whiteSpace: 'nowrap' }}>
            {row.amount}
          </span>
        )}
        <div style={{ flex: `0 0 ${props.priceWidth}`, textAlign: 'right' }}>
          {row.onPrice ? (
            <MachineButton onClick={row.onPrice}>{row.price}</MachineButton>
          ) : (
            <span style={{ color: SEAL_AMBER, fontWeight: 'bold' }}>
              {row.price}
            </span>
          )}
        </div>
        <MachineButton
          style={{ flex: 'none', width: '64px' }}
          onClick={row.onButton}
        >
          {row.button}
        </MachineButton>
      </div>
    ))}
  </div>
);
