import { type CSSProperties, Fragment } from 'react';

import { useBackend } from '../../backend';
import { CommitNumberInput } from '../common/CommitNumberInput';
import { formatMammon } from '../common/format';
import {
  compactButtonStyle,
  FONT_SMALL,
  INK,
  INK_SOFT,
  SEAL_AMBER,
  SEAL_RED,
} from '../common/parchment';
import {
  bodyCell,
  buttonCell,
  emptyStyle,
  headCell,
  headerStyle,
  rowClass,
  rowStyle,
  tableStyle,
} from './table';
import { type Data, employedFor, type PayrollRow } from './types';

const COLUMNS = 'minmax(0, 1fr) auto auto auto auto';

const factionHeadingStyle: CSSProperties = {
  gridColumn: '1 / -1',
  padding: '6px 12px 3px 12px',
  borderTop: '1px solid var(--p-button-edge)',
  fontSize: FONT_SMALL,
  fontWeight: 'bold',
  color: SEAL_AMBER,
};

const WageInput = (props: { row: PayrollRow }) => {
  const { act } = useBackend<Data>();
  const { job, wage, floor } = props.row;

  return (
    <div style={{ display: 'flex', alignItems: 'baseline', gap: '4px' }}>
      <CommitNumberInput
        value={wage}
        min={floor}
        max={999}
        onCommit={(amount) => act('set_daily_pay', { job, amount })}
      />
      {floor > 0 && (
        <span
          title="Charter minimum"
          style={{
            fontSize: FONT_SMALL,
            color: SEAL_AMBER,
            whiteSpace: 'nowrap',
          }}
        >
          min {formatMammon(floor)}m
        </span>
      )}
    </div>
  );
};

export const PayrollView = (props: { data: Data }) => {
  const { act } = useBackend<Data>();
  const { data } = props;
  const { payroll } = data;

  return (
    <div className="Parchment__Sheet">
      <div className="Parchment__Header" style={headerStyle}>
        <span>Payroll</span>
        <div style={{ display: 'flex', gap: '4px', flexWrap: 'wrap' }}>
          <button
            type="button"
            style={compactButtonStyle()}
            onClick={() => act('add_daily_pay')}
          >
            Add job payment
          </button>
          <button
            type="button"
            style={compactButtonStyle()}
            onClick={() => act('add_group_daily_pay')}
          >
            Add job payment (Faction)
          </button>
        </div>
      </div>
      {payroll.length ? (
        <div style={tableStyle(COLUMNS)}>
          <div style={rowStyle}>
            <span style={headCell()}>Job</span>
            <span style={headCell()}>Wage/dae</span>
            <span style={headCell('right')}>Employed</span>
            <span style={headCell('right')}>Total</span>
            <span style={headCell()} />
          </div>
          {payroll.map((row, i) => {
            const first = i === 0 || payroll[i - 1].faction !== row.faction;
            const employed = employedFor(data, row.job);
            return (
              <Fragment key={row.job}>
                {first && (
                  <div style={factionHeadingStyle}>
                    {row.faction ?? 'Other'}
                  </div>
                )}
                <div className={rowClass(i)} style={rowStyle}>
                  <span style={{ ...bodyCell(), color: INK }}>
                    <span style={{ overflowWrap: 'anywhere' }}>{row.job}</span>
                  </span>
                  <div style={bodyCell()}>
                    <WageInput row={row} />
                  </div>
                  <span style={{ ...bodyCell('right'), color: INK_SOFT }}>
                    {employed}
                  </span>
                  <span style={{ ...bodyCell('right'), color: INK }}>
                    {formatMammon(row.wage * employed)}m
                  </span>
                  <div style={buttonCell}>
                    <button
                      type="button"
                      style={compactButtonStyle({ color: SEAL_RED })}
                      onClick={() => act('remove_daily_pay', { job: row.job })}
                    >
                      Remove
                    </button>
                  </div>
                </div>
              </Fragment>
            );
          })}
        </div>
      ) : (
        <div style={emptyStyle}>No daily payments set.</div>
      )}
    </div>
  );
};
