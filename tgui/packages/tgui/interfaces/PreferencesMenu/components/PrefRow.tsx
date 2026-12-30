import {
  type ComponentProps,
  type PropsWithChildren,
  type ReactNode,
  useRef,
  useState,
} from 'react';
import {
  Box,
  Dropdown as CoreDropdown,
  Icon,
  Slider as CoreSlider,
  Input,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { LabeledListLikeTooltip } from './LabeledListLikeTooltip';

type RowProps = {
  label: string;
  tooltip?: ReactNode;
  extra?: ReactNode;
  className?: string;
};

export const PrefRow = (props: PropsWithChildren<RowProps>) => {
  const { className, label, tooltip, extra, children } = props;

  return (
    <Box className={classes(['PreferencesMenu__Row', className])}>
      <Box className="PreferencesMenu__Row__Label">
        {tooltip ? (
          <LabeledListLikeTooltip tooltip={tooltip}>
            {label}
          </LabeledListLikeTooltip>
        ) : (
          label
        )}
      </Box>
      <Box className="PreferencesMenu__Row__Value">{children}</Box>
      {extra ? <Box className="PreferencesMenu__Row__Extra">{extra}</Box> : null}
    </Box>
  );
};

type ValueButtonProps = PropsWithChildren<{
  className?: string;
  pressed?: boolean;
  title?: string;
  onClick: () => void;
}>;

const ValueButton = (props: ValueButtonProps) => {
  const { className, pressed, title, onClick, children } = props;

  return (
    <button
      type="button"
      aria-pressed={pressed}
      title={title}
      className={classes(['PreferencesMenu__Row__Button', className])}
      onClick={onClick}
    >
      {children}
    </button>
  );
};

type ChoiceProps = RowProps & {
  options: string[];
  selected: string;
  onSelected: (value: string) => void;
};

const Choice = (props: ChoiceProps) => {
  const { options, selected, onSelected, ...row } = props;

  return (
    <PrefRow {...row}>
      {options.map((option) => (
        <ValueButton
          key={option}
          className={classes([
            'PreferencesMenu__Row__Choice',
            option === selected && 'PreferencesMenu__Row__Choice--selected',
          ])}
          pressed={option === selected}
          onClick={() => {
            if (option !== selected) {
              onSelected(option);
            }
          }}
        >
          {option}
        </ValueButton>
      ))}
    </PrefRow>
  );
};

type DropdownProps = RowProps &
  Pick<
    ComponentProps<typeof CoreDropdown>,
    'options' | 'selected' | 'onSelected'
  >;

const Dropdown = (props: DropdownProps) => {
  const { options, selected, onSelected, ...row } = props;

  return (
    <PrefRow {...row}>
      <CoreDropdown
        fluid
        options={options}
        selected={selected}
        onSelected={onSelected}
      />
    </PrefRow>
  );
};

type SliderProps = RowProps &
  Pick<
    ComponentProps<typeof CoreSlider>,
    'minValue' | 'maxValue' | 'value' | 'step' | 'format' | 'onChange'
  >;

const Slider = (props: SliderProps) => {
  const { className, label, tooltip, extra, ...slider } = props;

  return (
    <PrefRow
      className={className}
      label={label}
      tooltip={tooltip}
      extra={extra}
    >
      <CoreSlider {...slider} />
    </PrefRow>
  );
};

type PickProps = RowProps & {
  value: string;
  onClick: () => void;
};

const PickRow = (props: PickProps) => {
  const { value, onClick, ...row } = props;

  return (
    <PrefRow {...row}>
      <ValueButton
        className="PreferencesMenu__Row__Pick"
        title={value}
        onClick={onClick}
      >
        <span>{value}</span>
        <Icon name="angle-right" />
      </ValueButton>
    </PrefRow>
  );
};

type FieldProps = RowProps & {
  value: string | null;
  maxLength?: number;
  placeholder?: string;
  onCommit: (value: string) => void;
};

const Field = (props: FieldProps) => {
  const { value, maxLength, placeholder = 'None', onCommit, ...row } = props;
  const [editing, setEditing] = useState(false);
  const cancelled = useRef(false);
  const current = value ?? '';

  return (
    <PrefRow {...row}>
      {editing ? (
        <Input
          autoFocus
          autoSelect
          fluid
          maxLength={maxLength}
          value={current}
          onEscape={() => {
            cancelled.current = true;
          }}
          onBlur={(entry) => {
            setEditing(false);
            if (!cancelled.current && entry !== current) {
              onCommit(entry);
            }
          }}
        />
      ) : (
        <ValueButton
          className={classes([
            'PreferencesMenu__Row__Field',
            !current && 'PreferencesMenu__Row__Field--empty',
          ])}
          title={current}
          onClick={() => {
            cancelled.current = false;
            setEditing(true);
          }}
        >
          {current || placeholder}
        </ValueButton>
      )}
    </PrefRow>
  );
};

PrefRow.Choice = Choice;
PrefRow.Dropdown = Dropdown;
PrefRow.Slider = Slider;
PrefRow.Pick = PickRow;
PrefRow.Field = Field;
