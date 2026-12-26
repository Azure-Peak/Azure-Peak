import type { ReactNode } from 'react';

import { INK_SOFT, tintedInk } from '../common/parchment';
import { frameStyle, gridStyle, TabHeading } from './shared';
import type { GodInfluence, InfluenceRow, InfluencesSnapshot } from './types';

const GOD_COLORS: Record<string, { background: string; title: string }> = {
  Astrata: { background: '#e7a962', title: '#642705' },
  Dendor: { background: '#412938', title: '#8d9c83' },
  Ravox: { background: '#2c232d', title: '#ea6060' },
  Eora: { background: '#a95063', title: '#f7ebf3' },
  Necra: { background: '#2a2459', title: '#6798ba' },
  Noc: { background: '#4e72a1', title: '#f6f5f9' },
  Abyssor: { background: '#50090f', title: '#bbace0' },
  Malum: { background: '#3d4139', title: '#caa1a1' },
  Xylix: { background: '#7e632c', title: '#f6feff' },
  Pestra: { background: '#517b27', title: '#f0f5f5' },
  Matthios: { background: '#20202e', title: '#99b2b1' },
  Baotha: { background: '#46254a', title: '#e2abee' },
  Graggar: { background: '#3b5e51', title: '#bad1d9' },
  Zizo: { background: '#661239', title: '#ed9da3' },
};

const FALLBACK_COLORS = { background: '#3a3a3a', title: '#ffffff' };

const POSITIVE = tintedInk('#00ff00');
const NEGATIVE = tintedInk('#ff0000');
const NEUTRAL = tintedInk('#ffff00');

const PSYDON_LEFT_ROWS = 7;

const influenceColor = (value: number) => {
  if (value > 0) {
    return POSITIVE;
  }
  return value < 0 ? NEGATIVE : NEUTRAL;
};

const Influence = (props: { value: number }) => (
  <span style={{ color: influenceColor(props.value), whiteSpace: 'nowrap' }}>
    {props.value >= 0 && '+'}
    {props.value}
  </span>
);

const InfluenceRows = (props: { rows: InfluenceRow[] }) => (
  <div>
    {props.rows.map((row) => (
      <div
        key={row.label}
        style={{ alignItems: 'baseline', display: 'flex', gap: '6px' }}
      >
        <span style={{ flex: 1 }}>{row.label}</span>
        <span>{row.count}</span>
        <span style={{ minWidth: '44px', textAlign: 'right' }}>
          <Influence value={row.influence} />
        </span>
      </div>
    ))}
  </div>
);

const Banner = (props: {
  title: string;
  background: string;
  titleColor: string;
  wide?: boolean;
  children: ReactNode;
}) => (
  <div
    style={{
      border: `4px solid ${props.background}`,
      borderRadius: '6px',
      boxSizing: 'border-box',
      display: 'flex',
      flexDirection: 'column',
      margin: props.wide ? '0 auto 22px auto' : undefined,
      width: props.wide ? '78%' : undefined,
    }}
  >
    <div
      style={{
        background: props.background,
        color: props.titleColor,
        fontSize: '1.2em',
        padding: '5px 8px 7px 8px',
        textAlign: props.wide ? 'center' : undefined,
      }}
    >
      {props.title}
    </div>
    <div
      style={{
        background: 'var(--p-card-bg)',
        display: 'flex',
        flex: 1,
        flexDirection: 'column',
        gap: '8px',
        padding: '8px',
      }}
    >
      {props.children}
    </div>
  </div>
);

const TotalInfluence = (props: { value: number; children?: ReactNode }) => (
  <div
    style={{
      borderTop: '1px solid rgba(128, 128, 128, 0.5)',
      marginTop: 'auto',
      paddingTop: '6px',
    }}
  >
    Total Influence: <Influence value={props.value} />
    {props.children}
  </div>
);

const GodGrid = (props: { gods: GodInfluence[]; columns: number }) => (
  <div style={gridStyle(props.columns, '14px')}>
    {props.gods.map((god) => {
      const colors = GOD_COLORS[god.name] ?? FALLBACK_COLORS;
      return (
        <Banner
          key={god.name}
          title={god.name}
          background={colors.background}
          titleColor={colors.title}
        >
          <InfluenceRows rows={god.rows} />
          <TotalInfluence value={god.total}>
            <div style={{ color: INK_SOFT }}>
              (<Influence value={god.bonus} />{' '}
              {god.bonus >= 0
                ? 'from wanting to rule'
                : 'from long reign exhaustion'}
              )
            </div>
          </TotalInfluence>
        </Banner>
      );
    })}
  </div>
);

export const InfluencesTab = (props: {
  influences: InfluencesSnapshot;
  psydonLives: boolean;
}) => {
  const { influences, psydonLives } = props;
  const psydonRows: InfluenceRow[] = [
    ...influences.psydon,
    {
      label: "God's status:",
      count: psydonLives ? 'ALIVE' : 'DEAD',
      influence: psydonLives ? 10000 : -10000,
    },
  ];
  const psydonTotal = psydonRows.reduce((sum, row) => sum + row.influence, 0);
  return (
    <>
      <Banner
        title={`Dominant Faith: ${influences.dominant_faith}`}
        background={influences.dominant_color}
        titleColor="#ffffff"
        wide
      >
        <div style={{ ...gridStyle(3, '10px'), marginBottom: 0 }}>
          {influences.faiths.map((faith) => (
            <div
              key={faith.name}
              style={{ ...frameStyle(faith.color), padding: '6px 8px' }}
            >
              <div style={{ color: tintedInk(faith.color) }}>
                {faith.name}: {faith.total}
              </div>
              <InfluenceRows rows={faith.rows} />
            </div>
          ))}
        </div>
      </Banner>
      <Banner title="Psydon" background="#47636d" titleColor="#ffffff" wide>
        <div style={{ ...gridStyle(2, '40px'), marginBottom: 0 }}>
          <InfluenceRows rows={psydonRows.slice(0, PSYDON_LEFT_ROWS)} />
          <InfluenceRows rows={psydonRows.slice(PSYDON_LEFT_ROWS)} />
        </div>
        <div style={{ textAlign: 'center' }}>
          <TotalInfluence value={psydonTotal} />
        </div>
      </Banner>
      <TabHeading color="#c0a828">The Ten</TabHeading>
      <GodGrid gods={influences.ten} columns={5} />
      <TabHeading color="#aa0000">Inhumen Gods</TabHeading>
      <GodGrid gods={influences.inhumen} columns={4} />
    </>
  );
};
