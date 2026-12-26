import { INK_SOFT, tintedInk } from '../common/parchment';
import {
  frameInk,
  frameStyle,
  gridStyle,
  rowStyle,
  TabHeading,
} from './shared';
import type { BloodTollSnapshot, CountRow, TollGroup } from './types';

const GOLD = '#e6c060';
const MINOR_FRAME = '#6a6a5a';

const TollCard = (props: { group: TollGroup }) => {
  const { group } = props;
  const color = tintedInk(group.color);
  return (
    <div style={frameStyle(group.color)}>
      <div
        style={{
          borderBottom: `1px solid ${frameInk(group.color)}`,
          color,
          display: 'flex',
          alignItems: 'baseline',
          justifyContent: 'space-between',
          marginBottom: '8px',
          paddingBottom: '6px',
        }}
      >
        <span style={{ letterSpacing: '0.1em' }}>
          {group.label}
        </span>
        <span style={{ fontSize: '1.4em' }}>{group.total}</span>
      </div>
      {group.rows.map((row) => (
        <div key={row.label} style={rowStyle}>
          <span style={{ flex: 1, color: INK_SOFT }}>{row.label}</span>
          <span>{row.value}</span>
        </div>
      ))}
    </div>
  );
};

const MinorCard = (props: { row: CountRow }) => (
  <div style={{ ...frameStyle(MINOR_FRAME), textAlign: 'center' }}>
    <div style={{ color: INK_SOFT }}>{props.row.label}</div>
    <span style={{ color: tintedInk(GOLD), fontSize: '1.4em' }}>
      {props.row.value}
    </span>
  </div>
);

const GradeCard = (props: { toll: BloodTollSnapshot }) => {
  const { grade, grand_total, capita, per_capita } = props.toll;
  const color = tintedInk(grade.color);
  return (
    <div
      style={{
        ...frameStyle(grade.color),
        borderWidth: '2px',
        boxShadow: `0 0 20px color-mix(in srgb, ${grade.color} 30%, transparent)`,
        margin: '0 auto 22px auto',
        padding: '16px',
        textAlign: 'center',
        width: '70%',
      }}
    >
      <div style={{ color, fontSize: '5em', lineHeight: 1 }}>
        {grade.grade}
      </div>
      <div
        style={{
          color,
          fontSize: '1.5em',
          letterSpacing: '0.12em',
          margin: '10px 0',
        }}
      >
        {grade.copy}
      </div>
      <div>
        {grand_total} foes felled across {capita}{' '}
        {capita === 1 ? 'sword' : 'swords'} for hire.
      </div>
      <div style={{ color: tintedInk(GOLD) }}>{per_capita} per capita</div>
    </div>
  );
};

export const BloodTollTab = (props: { toll: BloodTollSnapshot }) => {
  const { toll } = props;
  return (
    <div style={{ width: '90%', margin: '0 auto' }}>
      <TabHeading color={GOLD}>The Blood Toll</TabHeading>
      <GradeCard toll={toll} />
      <div style={gridStyle(2)}>
        {toll.foes.map((group) => (
          <TollCard key={group.label} group={group} />
        ))}
      </div>
      <TabHeading color="#c4c4b4">{toll.wilds.label}</TabHeading>
      <div style={gridStyle(4)}>
        {toll.wilds.rows.map((row) => (
          <MinorCard key={row.label} row={row} />
        ))}
      </div>
      <TabHeading color="#c4c4b4">Notorious</TabHeading>
      <div style={gridStyle(2)}>
        {toll.notorious.map((group) => (
          <TollCard key={group.label} group={group} />
        ))}
        <MinorCard
          row={{ label: 'Unique Players', value: toll.notorious_plays.length }}
        />
        <MinorCard
          row={{ label: 'Average Played Each', value: toll.notorious_average }}
        />
      </div>
      <div style={{ textAlign: 'center', color: INK_SOFT }}>
        {toll.notorious_plays.length > 0 && (
          <div>Played per player: {toll.notorious_plays.join(', ')}</div>
        )}
        <i>Livestock slaughtered: {toll.livestock}</i>
      </div>
    </div>
  );
};
