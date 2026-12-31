import type { CSSProperties, ReactNode } from 'react';
import { NumberInput } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  compactButtonStyle,
  FONT_SMALL,
  INK,
  INK_FAINT,
  ParchmentProgressBar,
  pageStyle,
  SEAL_AMBER,
  SEAL_BLUE,
  SEAL_GREEN,
  SEAL_RED,
} from './common/parchment';

type Bodypart = {
  ref: string;
  name: string;
  prosthetic: BooleanLike;
  brute: number;
  burn: number;
  bleed: number;
};

type Wound = {
  ref: string;
  limb: string | null;
  name: string;
  whp: number | null;
  bleed: number;
  severity: number;
  pain: number;
  sewn: BooleanLike;
};

type Data = {
  name: string;
  is_human: BooleanLike;
  dead: BooleanLike;
  health: number;
  max_health: number;
  brute: number;
  burn: number;
  toxin: number;
  oxy: number;
  wounds: Wound[];
  blood_volume?: number;
  bleed_rate?: number;
  bodyparts?: Bodypart[];
  blood_normal: number;
  blood_okay: number;
  blood_bad: number;
  blood_survive: number;
  blood_max: number;
};

const SEVERITY_LABELS = [
  'Superficial',
  'Light',
  'Moderate',
  'Severe',
  'Critical',
  'Fatal',
  'Biohazard',
];

const SEVERITY_COLORS = [
  INK_FAINT,
  SEAL_GREEN,
  SEAL_GREEN,
  SEAL_AMBER,
  SEAL_RED,
  SEAL_RED,
  SEAL_BLUE,
];

const BLOOD_STEPS = [-100, -50, 50, 100];

const compactPageStyle: CSSProperties = {
  ...pageStyle,
  padding: '10px',
};

const headerStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  justifyContent: 'space-between',
};

const sheetStyle: CSSProperties = {
  marginBottom: '10px',
};

const stripStyle: CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'center',
  columnGap: '16px',
  rowGap: '2px',
  padding: '5px 12px',
};

const statLabelStyle: CSSProperties = {
  color: SEAL_AMBER,
  marginRight: '5px',
};

const inlineBarStyle: CSSProperties = {
  display: 'inline-block',
  width: '80px',
  verticalAlign: 'middle',
  marginLeft: '6px',
};

const cellStyle: CSSProperties = {
  padding: '3px 12px',
  verticalAlign: 'middle',
};

const actionCellStyle: CSSProperties = {
  ...cellStyle,
  whiteSpace: 'nowrap',
  textAlign: 'right',
};

const deadStyle: CSSProperties = {
  color: SEAL_RED,
  marginLeft: '12px',
};

const noteStyle: CSSProperties = {
  color: INK_FAINT,
  fontStyle: 'italic',
  marginLeft: '5px',
};

type InkButtonProps = {
  color?: string;
  onClick: () => void;
  children: ReactNode;
};

const InkButton = (props: InkButtonProps) => (
  <button
    type="button"
    style={{
      ...compactButtonStyle({ color: props.color }),
      padding: '0 5px',
      fontSize: FONT_SMALL,
      marginLeft: '3px',
    }}
    onClick={props.onClick}
  >
    {props.children}
  </button>
);

type DamageInputProps = {
  value: number;
  onCommit: (value: number) => void;
};

const DamageInput = (props: DamageInputProps) => (
  <NumberInput
    value={props.value}
    minValue={0}
    maxValue={1000}
    step={1}
    width="48px"
    onChange={props.onCommit}
  />
);

const Stat = (props: { label: string; children: ReactNode }) => (
  <span style={{ whiteSpace: 'nowrap' }}>
    <span style={statLabelStyle}>{props.label}</span>
    {props.children}
  </span>
);

const InlineBar = (props: { value: number; max: number; color: string }) => (
  <span style={inlineBarStyle}>
    <ParchmentProgressBar
      value={Math.max(props.value, 0)}
      max={props.max}
      color={props.color}
    />
  </span>
);

const bleedColor = (bleed: number) => (bleed > 0 ? SEAL_RED : INK_FAINT);

export const HealPanel = () => {
  const { act, data } = useBackend<Data>();
  const { name, is_human, dead } = data;

  return (
    <Window title={`Heal: ${name}`} width={680} height={560} theme="parchment">
      <Window.Content scrollable>
        <div className="Parchment" style={compactPageStyle}>
          <div className="Parchment__Sheet" style={sheetStyle}>
            <div className="Parchment__Header" style={headerStyle}>
              <div>Vitals{!!dead && <span style={deadStyle}>Dead</span>}</div>
              <div>
                <InkButton color={SEAL_GREEN} onClick={() => act('full_heal')}>
                  Full Heal
                </InkButton>
                <InkButton onClick={() => act('revive')}>Revive</InkButton>
                {!!is_human && (
                  <InkButton onClick={() => act('modify_organs')}>
                    Organs
                  </InkButton>
                )}
              </div>
            </div>
            <div className="Parchment__Rows">
              <Vitals />
              {!!is_human && <Blood />}
            </div>
          </div>
          {!!is_human && <Limbs />}
          <Wounds />
        </div>
      </Window.Content>
    </Window>
  );
};

const Vitals = () => {
  const { act, data } = useBackend<Data>();
  const { is_human, health, max_health, brute, burn, toxin, oxy } = data;
  const setDamage = (damage_type: string) => (value: number) =>
    act('set_damage', { damage_type, value });
  const healthColor =
    health > max_health * 0.75
      ? SEAL_GREEN
      : health > max_health * 0.25
        ? SEAL_AMBER
        : SEAL_RED;

  return (
    <div style={stripStyle}>
      <Stat label="Health">
        {health} / {max_health}
        <InlineBar value={health} max={max_health} color={healthColor} />
      </Stat>
      <Stat label="Brute">
        {is_human ? (
          brute
        ) : (
          <DamageInput value={brute} onCommit={setDamage('brute')} />
        )}
      </Stat>
      <Stat label="Burn">
        {is_human ? (
          burn
        ) : (
          <DamageInput value={burn} onCommit={setDamage('burn')} />
        )}
      </Stat>
      <Stat label="Toxin">
        <DamageInput value={toxin} onCommit={setDamage('toxin')} />
      </Stat>
      <Stat label="Oxygen">
        <DamageInput value={oxy} onCommit={setDamage('oxy')} />
      </Stat>
    </div>
  );
};

const Blood = () => {
  const { act, data } = useBackend<Data>();
  const {
    blood_volume = 0,
    bleed_rate = 0,
    blood_normal,
    blood_okay,
    blood_bad,
    blood_max,
  } = data;
  const volumeColor =
    blood_volume >= blood_okay
      ? SEAL_GREEN
      : blood_volume >= blood_bad
        ? SEAL_AMBER
        : SEAL_RED;

  return (
    <div style={stripStyle}>
      <Stat label="Blood">
        {blood_volume} / {blood_normal}
        <InlineBar
          value={blood_volume}
          max={blood_normal}
          color={volumeColor}
        />
      </Stat>
      <Stat label="Bleeding">
        <span style={{ color: bleedColor(bleed_rate) }}>
          {bleed_rate} per tick
        </span>
      </Stat>
      <span style={{ whiteSpace: 'nowrap' }}>
        {BLOOD_STEPS.map((amount) => (
          <InkButton
            key={amount}
            color={amount > 0 ? INK : SEAL_RED}
            onClick={() => act('adjust_blood', { amount })}
          >
            {amount > 0 ? `+${amount}` : amount}
          </InkButton>
        ))}
        <span style={{ marginLeft: '4px' }}>
          <NumberInput
            value={blood_volume}
            minValue={0}
            maxValue={blood_max}
            step={10}
            width="56px"
            onChange={(value) => act('set_blood', { value })}
          />
        </span>
      </span>
    </div>
  );
};

const Limbs = () => {
  const { act, data } = useBackend<Data>();
  const { bodyparts = [] } = data;

  return (
    <div className="Parchment__Sheet" style={sheetStyle}>
      <div className="Parchment__Header">Limbs</div>
      <table className="Parchment__Table">
        <thead>
          <tr>
            <th>Limb</th>
            <th>Brute</th>
            <th>Burn</th>
            <th>Bleed</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {bodyparts.map((part) => (
            <tr key={part.ref}>
              <td style={cellStyle}>
                {part.name}
                {!!part.prosthetic && <span style={noteStyle}>prosthetic</span>}
              </td>
              <td style={cellStyle}>
                <DamageInput
                  value={part.brute}
                  onCommit={(value) =>
                    act('set_limb_damage', {
                      bodypart: part.ref,
                      damage_type: 'brute',
                      value,
                    })
                  }
                />
              </td>
              <td style={cellStyle}>
                <DamageInput
                  value={part.burn}
                  onCommit={(value) =>
                    act('set_limb_damage', {
                      bodypart: part.ref,
                      damage_type: 'burn',
                      value,
                    })
                  }
                />
              </td>
              <td style={{ ...cellStyle, color: bleedColor(part.bleed) }}>
                {part.bleed}
              </td>
              <td style={actionCellStyle}>
                <InkButton
                  color={SEAL_GREEN}
                  onClick={() => act('heal_limb', { bodypart: part.ref })}
                >
                  Heal
                </InkButton>
                <InkButton
                  onClick={() => act('add_wound', { bodypart: part.ref })}
                >
                  Wound
                </InkButton>
                <InkButton
                  color={SEAL_RED}
                  onClick={() => act('remove_limb', { bodypart: part.ref })}
                >
                  Sever
                </InkButton>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

const Wounds = () => {
  const { act, data } = useBackend<Data>();
  const { wounds } = data;

  return (
    <div className="Parchment__Sheet">
      <div className="Parchment__Header">Wounds</div>
      {wounds.length === 0 ? (
        <div
          style={{ color: INK_FAINT, fontStyle: 'italic', padding: '6px 12px' }}
        >
          No wounds.
        </div>
      ) : (
        <table className="Parchment__Table">
          <thead>
            <tr>
              <th>Limb</th>
              <th>Wound</th>
              <th>WHP</th>
              <th>Bleed</th>
              <th>Severity</th>
              <th>Pain</th>
              <th />
            </tr>
          </thead>
          <tbody>
            {wounds.map((wound) => (
              <tr key={wound.ref}>
                <td style={cellStyle}>{wound.limb ?? 'body'}</td>
                <td style={cellStyle}>
                  {wound.name}
                  {!!wound.sewn && <span style={noteStyle}>sewn</span>}
                </td>
                <td style={cellStyle}>{wound.whp ?? 'permanent'}</td>
                <td style={{ ...cellStyle, color: bleedColor(wound.bleed) }}>
                  {wound.bleed}
                </td>
                <td
                  style={{
                    ...cellStyle,
                    color: SEVERITY_COLORS[wound.severity] ?? INK,
                  }}
                >
                  {SEVERITY_LABELS[wound.severity] ?? wound.severity}
                </td>
                <td style={cellStyle}>{wound.pain}</td>
                <td style={actionCellStyle}>
                  {!!wound.limb && (
                    <InkButton
                      color={SEAL_RED}
                      onClick={() => act('remove_wound', { wound: wound.ref })}
                    >
                      Remove
                    </InkButton>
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
