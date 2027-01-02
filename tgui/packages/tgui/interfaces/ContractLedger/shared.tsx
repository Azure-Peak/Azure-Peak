import type { CSSProperties, ReactNode } from 'react';
import { Button, Icon, Tooltip } from 'tgui-core/components';

import {
  choiceButtonStyle,
  FONT_BODY,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SERIF,
  SEAL_GREEN,
} from '../common/parchment';

export const softStyle: CSSProperties = { color: INK_SOFT };

export const buttonRowStyle: CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'center',
  gap: '4px',
};

export const listRowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '8px',
  padding: '4px 12px',
};

export const emptyStyle: CSSProperties = {
  color: INK_SOFT,
  textAlign: 'center',
  padding: '24px 12px',
};

export const noteStyle: CSSProperties = {
  color: INK_SOFT,
  fontStyle: 'italic',
  lineHeight: 1.35,
  marginTop: '8px',
};

export const Stacked = (props: { items: string[]; active: string }) => (
  <div style={{ display: 'grid' }}>
    {[...new Set(props.items)].map((item) => (
      <div
        key={item}
        aria-hidden={item !== props.active}
        style={{
          gridArea: '1 / 1',
          visibility: item === props.active ? 'visible' : 'hidden',
        }}
      >
        {item}
      </div>
    ))}
  </div>
);

export const HelpIcon = (props: { content: ReactNode }) => (
  <Tooltip position="top" content={props.content}>
    <Icon name="question-circle" ml={0.4} style={softStyle} />
  </Tooltip>
);

export const FormRow = (props: {
  label: ReactNode;
  labelWidth?: number;
  children: ReactNode;
}) => (
  <div className="Parchment__Field" style={{ alignItems: 'center' }}>
    <span
      style={{ flex: `0 0 ${props.labelWidth ?? 150}px`, color: SEAL_AMBER }}
    >
      {props.label}
    </span>
    <div style={{ flex: 1, minWidth: 0 }}>{props.children}</div>
  </div>
);

export const ChoiceButton = (props: {
  active: boolean;
  disabled?: boolean;
  struck?: boolean;
  title?: string;
  onClick: () => void;
  children: ReactNode;
}) => (
  <button
    type="button"
    disabled={props.disabled}
    title={props.title}
    onClick={props.onClick}
    style={{
      ...choiceButtonStyle(props.active),
      marginRight: 0,
      cursor: props.disabled ? 'default' : 'pointer',
      opacity: props.disabled ? 0.6 : 1,
      textDecoration: props.struck ? 'line-through' : undefined,
    }}
  >
    {props.children}
  </button>
);

export const CheckLine = (props: {
  checked: boolean;
  disabled?: boolean;
  struck?: boolean;
  title?: string;
  help?: string;
  onChange: (checked: boolean) => void;
  children: ReactNode;
}) => (
  <div
    title={props.title}
    style={{
      display: 'flex',
      alignItems: 'center',
      gap: '8px',
      opacity: props.disabled ? 0.6 : 1,
    }}
  >
    <Button.Checkbox
      compact
      m={0}
      checked={props.checked}
      disabled={props.disabled}
      onClick={() => props.onChange(!props.checked)}
    />
    <div
      onClick={
        props.disabled ? undefined : () => props.onChange(!props.checked)
      }
      style={{
        cursor: props.disabled ? undefined : 'pointer',
        textDecoration: props.struck ? 'line-through' : undefined,
      }}
    >
      {props.children}
    </div>
    {!!props.help && <HelpIcon content={props.help} />}
  </div>
);

export const SealButton = (props: {
  className?: string;
  disabled: boolean;
  title?: string;
  onClick: () => void;
  children: ReactNode;
}) => (
  <button
    type="button"
    className={props.className}
    disabled={props.disabled}
    title={props.title}
    onClick={props.onClick}
    style={{
      ...inkButtonStyle({ color: SEAL_GREEN, disabled: props.disabled }),
      flex: 1,
      padding: '4px 10px',
    }}
  >
    {props.children}
  </button>
);

export const LedgerDialog = (props: {
  title: string;
  onClose: () => void;
  children: ReactNode;
}) => (
  <div
    style={{
      position: 'fixed',
      inset: 0,
      zIndex: 10,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      background: 'var(--p-groove-dark)',
    }}
  >
    <div
      className="Parchment__Sheet Parchment__Sheet--list"
      style={{
        width: '440px',
        maxHeight: '80%',
        fontFamily: SERIF,
        fontSize: FONT_BODY,
      }}
    >
      <div
        className="Parchment__Header"
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          gap: '8px',
        }}
      >
        {props.title}
        <Button
          compact
          m={0}
          icon="times"
          tooltip="Close"
          tooltipPosition="bottom-start"
          onClick={props.onClose}
        />
      </div>
      <div className="Parchment__Scroll" style={{ padding: '10px 14px' }}>
        {props.children}
      </div>
    </div>
  </div>
);
