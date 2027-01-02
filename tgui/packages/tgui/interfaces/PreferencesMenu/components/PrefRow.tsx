import type { Color } from 'pm/data';
import {
  type ComponentProps,
  type PropsWithChildren,
  type ReactNode,
  useRef,
  useState,
} from 'react';
import {
  Box,
  Button,
  Dropdown as CoreDropdown,
  Slider as CoreSlider,
  Input,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { ensureColorHash } from './ColorButton';
import { LabeledListLikeTooltip } from './LabeledListLikeTooltip';
import { SearchPicker } from './SearchPicker';

const SEARCH_THRESHOLD = 10;
const PINNED_OPTION = /^(None|Default)\b/;

type RowProps = {
  label?: string;
  tooltip?: ReactNode;
  tooltipPosition?: ComponentProps<
    typeof LabeledListLikeTooltip
  >['tooltipPosition'];
  extra?: ReactNode;
  className?: string;
};

export const PrefRow = (props: PropsWithChildren<RowProps>) => {
  const { className, label, tooltip, tooltipPosition, extra, children } = props;

  return (
    <Box
      className={classes([
        'PreferencesMenu__Row',
        label === undefined && 'PreferencesMenu__Row--unlabeled',
        className,
      ])}
    >
      {label === undefined ? null : (
        <Box className="PreferencesMenu__Row__Label">
          {tooltip ? (
            <LabeledListLikeTooltip
              tooltip={tooltip}
              tooltipPosition={tooltipPosition}
            >
              {label}
            </LabeledListLikeTooltip>
          ) : (
            label
          )}
        </Box>
      )}
      <Box className="PreferencesMenu__Row__Value">{children}</Box>
      {extra ? (
        <Box className="PreferencesMenu__Row__Extra">{extra}</Box>
      ) : null}
    </Box>
  );
};

type ValueButtonProps = PropsWithChildren<{
  className?: string;
  pressed?: boolean;
  sfx?: string;
  hint?: string | null;
  fullText?: string;
  onClick: () => void;
}>;

const ValueButton = (props: ValueButtonProps) => {
  const { className, pressed, sfx, hint, fullText, onClick, children } = props;

  return (
    <button
      type="button"
      aria-pressed={pressed}
      data-sfx={sfx}
      data-hint={hint || undefined}
      data-hint-clipped={fullText || undefined}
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
          sfx="none"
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
    'options' | 'onSelected' | 'placeholder' | 'displayText'
  > & { selected: string | null };

const Dropdown = (props: DropdownProps) => {
  const { options, selected, onSelected, placeholder, displayText, ...row } =
    props;
  const texts = options.map((option) =>
    typeof option === 'string' ? option : option.displayText,
  );
  const searchable =
    options.length > SEARCH_THRESHOLD &&
    texts.every((text): text is string => typeof text === 'string');

  if (searchable) {
    const current =
      typeof displayText === 'string'
        ? displayText
        : (selected ?? placeholder ?? '');
    return (
      <PrefRow {...row}>
        <SearchPicker
          options={texts}
          pinned={PINNED_OPTION.test(texts[0]) ? texts[0] : undefined}
          selected={current}
          onSelected={(text) => {
            const option = options[texts.indexOf(text)];
            onSelected?.(typeof option === 'string' ? option : option.value);
          }}
        />
      </PrefRow>
    );
  }

  return (
    <PrefRow {...row}>
      <CoreDropdown
        fluid
        noChevron
        options={options}
        selected={selected}
        onSelected={onSelected}
        placeholder={placeholder}
        displayText={displayText ?? selected}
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
  warning?: string | null;
  onStep?: (by: number) => void;
  stepBlocked?: string;
  onClick: () => void;
};

const PickRow = (props: PickProps) => {
  const { value, warning, onStep, stepBlocked, onClick, tooltip, ...row } =
    props;

  return (
    <PrefRow
      {...row}
      tooltip={warning || tooltip}
      className={classes([
        row.className,
        onStep && 'PreferencesMenu__Row--steps',
      ])}
    >
      {onStep ? (
        <>
          <Button
            icon="chevron-left"
            disabled={!!stepBlocked}
            tooltip={stepBlocked ?? 'Previous'}
            onClick={() => onStep(-1)}
          />
          <Button
            icon="chevron-right"
            disabled={!!stepBlocked}
            tooltip={stepBlocked ?? 'Next'}
            onClick={() => onStep(1)}
          />
        </>
      ) : null}
      <ValueButton
        className={classes([
          'PreferencesMenu__Row__Pick',
          warning && 'PreferencesMenu__Row__Pick--warning',
        ])}
        hint={warning}
        fullText={value}
        onClick={onClick}
      >
        <span>
          {value}
          {warning ? ' (!)' : null}
        </span>
      </ValueButton>
    </PrefRow>
  );
};

type EntryProps = Omit<RowProps, 'extra'> & {
  value: string;
  onRemove?: () => void;
};

const Entry = (props: EntryProps) => {
  const { value, tooltip, onRemove, ...row } = props;

  return (
    <PrefRow
      {...row}
      extra={
        onRemove ? (
          <Button icon="times" tooltip="Remove" onClick={onRemove} />
        ) : null
      }
    >
      <div className="PreferencesMenu__Row__Entry">
        {tooltip ? (
          <LabeledListLikeTooltip tooltip={tooltip}>
            {value}
          </LabeledListLikeTooltip>
        ) : (
          value
        )}
      </div>
    </PrefRow>
  );
};

type ColorRowProps = RowProps & {
  color: Color | null;
  onClick: () => void;
};

const ColorRow = (props: ColorRowProps) => {
  const { color, onClick, ...row } = props;

  return (
    <PrefRow {...row}>
      <ValueButton className="PreferencesMenu__Row__Color" onClick={onClick}>
        <ColorSwatch color={color} />
        {color ? ensureColorHash(color) : 'Unset'}
      </ValueButton>
    </PrefRow>
  );
};

export const ColorSwatch = (props: { color: Color | null }) => (
  <span
    className="PreferencesMenu__Row__Swatch"
    style={{
      backgroundColor: props.color ? ensureColorHash(props.color) : undefined,
    }}
  />
);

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
          className="PreferencesMenu__Row__Field"
          fullText={current}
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
PrefRow.Entry = Entry;
PrefRow.Color = ColorRow;
PrefRow.Field = Field;
