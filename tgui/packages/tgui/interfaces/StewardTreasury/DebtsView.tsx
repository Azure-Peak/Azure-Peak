import { useBackend } from '../../backend';
import { formatMammon } from '../common/format';
import {
  compactButtonStyle,
  INK,
  INK_SOFT,
  SEAL_AMBER,
  SEAL_RED,
} from '../common/parchment';
import { StatusTags } from './StatusTags';
import {
  bodyCell,
  buttonCell,
  emptyStyle,
  rowClass,
  rowStyle,
  tableStyle,
} from './table';
import type { Data } from './types';

const COLUMNS = 'minmax(0, 1fr) auto auto';

export const DebtsView = (props: { data: Data }) => {
  const { act } = useBackend<Data>();
  const { loans, debts, can_fiscal } = props.data;

  return (
    <div>
      <div className="Parchment__Sheet" style={{ marginBottom: '10px' }}>
        <div className="Parchment__Header">Crown loans</div>
        {loans.length ? (
          loans.map((loan, i) => (
            <div
              key={i}
              className={rowClass(i)}
              style={{
                padding: '4px 12px',
                color: loan.defaulted ? SEAL_RED : SEAL_AMBER,
              }}
            >
              {loan.text}
            </div>
          ))
        ) : (
          <div style={emptyStyle}>No active loans.</div>
        )}
      </div>

      <div className="Parchment__Sheet">
        <div className="Parchment__Header">Debtors and arrears</div>
        {debts.length ? (
          <div style={tableStyle(COLUMNS)}>
            {debts.map((row, i) => {
              return (
                <div key={row.ref} className={rowClass(i)} style={rowStyle}>
                  <div style={bodyCell()}>
                    <span style={{ color: INK, overflowWrap: 'anywhere' }}>
                      {row.name}
                    </span>
                    <StatusTags row={row} />
                  </div>
                  <span style={{ ...bodyCell('right'), color: INK_SOFT }}>
                    {formatMammon(row.balance)}m
                  </span>
                  <div style={buttonCell}>
                    {!!can_fiscal && !!row.debtor && (
                      <button
                        type="button"
                        title="Forgives their Crown loan and poll levy arrears and removes the defaulter mark."
                        style={compactButtonStyle({ color: SEAL_RED })}
                        onClick={() => act('clear_defaulter', { ref: row.ref })}
                      >
                        Clear defaulter
                      </button>
                    )}
                    {!!can_fiscal && !!row.arrears && (
                      <button
                        type="button"
                        title="Wipes their poll levy arrears."
                        style={compactButtonStyle()}
                        onClick={() => act('clear_poll_levy', { ref: row.ref })}
                      >
                        Clear poll levy
                      </button>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        ) : (
          <div style={emptyStyle}>No debtors or arrears.</div>
        )}
      </div>
    </div>
  );
};
