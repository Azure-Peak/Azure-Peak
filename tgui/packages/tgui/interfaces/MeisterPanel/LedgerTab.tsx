import { formatMammon } from '../common/format';
import {
  fieldLabelStyle,
  fieldValueStyle,
  INK_FAINT,
  INK_SOFT,
  SEAL_RED,
} from '../common/parchment';
import { PaginatedLog } from './PaginatedLog';
import type { TabProps } from './types';

export const LedgerTab = ({ data }: TabProps) => {
  const personal = data.active_loan;
  const institutional = data.institutional_loans;

  return (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">My Debts</div>
      {!personal && <div style={{ color: INK_SOFT }}>You owe no debts.</div>}
      {!!personal && (
        <div className="Parchment__Field">
          <div style={fieldLabelStyle}>{personal.creditor}</div>
          <div style={fieldValueStyle}>
            {formatMammon(personal.remaining)}m of {personal.principal}m at{' '}
            {personal.interest_pct}%/day
            {personal.defaulted ? (
              <span
                style={{
                  marginLeft: 8,
                  color: SEAL_RED,
                  fontWeight: 'bold',
                }}
              >
                DEFAULTED
              </span>
            ) : (
              <span style={{ marginLeft: 8, color: INK_FAINT }}>
                (due day {personal.due_on_day})
              </span>
            )}
          </div>
        </div>
      )}

      <div className="Parchment__Header">Institutional Ledger</div>
      {!institutional.length && (
        <div style={{ color: INK_SOFT }}>
          No active loans on the institutions you hold authority over.
        </div>
      )}
      {institutional.map((loan, i) => (
        <div key={i} className="Parchment__Field">
          <div style={fieldLabelStyle}>{loan.creditor_label}</div>
          <div style={fieldValueStyle}>
            {loan.is_institutional ? (
              <>
                Indenture to <b>{loan.target_label}</b>:{' '}
              </>
            ) : (
              <>
                Loan to <b>{loan.debtor || 'unknown'}</b>:{' '}
              </>
            )}
            {formatMammon(loan.remaining)}m of {loan.principal}m at{' '}
            {loan.interest_pct}%/day
            {loan.defaulted ? (
              <span
                style={{
                  marginLeft: 8,
                  color: SEAL_RED,
                  fontWeight: 'bold',
                }}
              >
                DEFAULTED
              </span>
            ) : (
              <span style={{ marginLeft: 8, color: INK_FAINT }}>
                (due day {loan.due_on_day})
              </span>
            )}
          </div>
        </div>
      ))}

      <div className="Parchment__Header">Tally</div>
      <PaginatedLog entries={data.personal_log} />
    </div>
  );
};
