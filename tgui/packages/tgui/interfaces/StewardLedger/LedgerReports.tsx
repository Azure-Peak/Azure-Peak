import type { CSSProperties, ReactNode } from 'react';

import { useBackend } from '../../backend';
import {
  denseRowStyle,
  ellipsisCellStyle,
  INK,
  INK_SOFT,
  SEAL_GREEN,
  SEAL_RED,
  subTabStyle,
} from '../common/parchment';
import type {
  AccountLedger,
  BalanceLine,
  BalanceSheet,
  ChartRow,
  Data,
  IncomeLine,
  IncomeStatement,
  ReconRow,
  Subsidiary,
  TrialBalance,
} from './types';

const num = (n: number | null | undefined): string =>
  n === null || n === undefined ? '' : `${Math.round(n * 100) / 100}`;
const money = (n: number): string => `${num(n)}m`;
const blankZero = (n: number): string => (n ? num(n) : '');

const numCell = (
  width: string,
  bold = false,
  color?: string,
): CSSProperties => ({
  flexShrink: 0,
  width,
  textAlign: 'right',
  fontWeight: bold ? 'bold' : 'normal',
  color: color || INK,
  whiteSpace: 'nowrap',
});

const TableRow = (props: {
  cells: ReactNode[];
  widths: (string | null)[];
  bold?: boolean;
  color?: string;
  header?: boolean;
}) => {
  const { cells, widths, bold, color, header } = props;
  return (
    <div
      style={{
        ...denseRowStyle,
        padding: '4px 12px',
        fontWeight: bold ? 'bold' : 'normal',
        color: header ? INK_SOFT : color || INK,
        borderTop: bold ? '1px solid var(--p-button-edge)' : undefined,
      }}
    >
      {cells.map((cell, i) =>
        widths[i] === null ? (
          <div key={i} style={ellipsisCellStyle}>
            {cell}
          </div>
        ) : (
          <div key={i} style={numCell(widths[i] as string)}>
            {cell}
          </div>
        ),
      )}
    </div>
  );
};

const Report = (props: { title: ReactNode; children: ReactNode }) => (
  <div className="Parchment__Sheet" style={{ marginBottom: '10px' }}>
    <div className="Parchment__Header">{props.title}</div>
    {props.children}
  </div>
);

const Rows = (props: { children: ReactNode }) => (
  <div className="Parchment__Rows">{props.children}</div>
);

const Subhead = (props: { children: ReactNode }) => (
  <div style={{ fontWeight: 'bold', color: INK_SOFT, padding: '8px 12px 2px' }}>
    {props.children}
  </div>
);

const Empty = (props: { children: ReactNode }) => (
  <div style={{ color: INK_SOFT, fontStyle: 'italic', padding: '6px 12px' }}>
    {props.children}
  </div>
);

// --- General Ledger (T-account drill-down) ---------------------------------

export const GeneralLedgerPanel = (props: {
  chart?: ChartRow[];
  account?: AccountLedger | null;
}) => {
  const { act } = useBackend<Data>();
  const { chart = [], account } = props;
  const active = chart.filter((c) => c.active);
  return (
    <Report title="General Ledger">
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          gap: '4px',
          padding: '8px 12px',
        }}
      >
        {active.map((c) => (
          <button
            key={c.id}
            type="button"
            style={subTabStyle(account?.id === c.id)}
            onClick={() => act('ledger_account', { id: c.id })}
          >
            {c.name} ({num(c.balance)})
          </button>
        ))}
      </div>
      {!account ? (
        <Empty>Choose an account.</Empty>
      ) : (
        <div style={{ borderTop: '1px solid var(--p-button-edge)' }}>
          <div
            style={{ padding: '6px 12px 0', fontWeight: 'bold', color: INK }}
          >
            {account.name}{' '}
            <span style={{ color: INK_SOFT, fontWeight: 'normal' }}>
              ({account.class}, normal{' '}
              {account.debit_normal ? 'debit' : 'credit'})
            </span>
          </div>
          <div style={{ color: INK_SOFT, padding: '0 12px 4px' }}>
            Debits {money(account.debits)} &middot; Credits{' '}
            {money(account.credits)} &middot; Balance {money(account.balance)}
          </div>
          <TableRow
            header
            widths={['44px', '40px', null, '64px', '64px', '72px']}
            cells={['No.', 'Day', 'Narration', 'Dr', 'Cr', 'Balance']}
          />
          <div
            className="Parchment__Rows"
            style={{ maxHeight: '440px', overflowY: 'auto' }}
          >
            {account.rows.length === 0 && <Empty>No postings yet.</Empty>}
            {account.rows.map((r, i) => (
              <TableRow
                key={i}
                widths={['44px', '40px', null, '64px', '64px', '72px']}
                cells={[
                  r.no,
                  r.day,
                  `${r.reason}${r.count > 1 ? ` (x${r.count})` : ''}`,
                  blankZero(r.dr),
                  blankZero(r.cr),
                  num(r.balance),
                ]}
              />
            ))}
          </div>
          {account.total_rows > account.rows.length && (
            <div style={{ color: INK_SOFT, padding: '6px 12px' }}>
              Showing the latest {account.rows.length} of {account.total_rows}{' '}
              postings.
            </div>
          )}
        </div>
      )}
    </Report>
  );
};

// --- Trial balance + reconciliation ---------------------------------------

export const TrialBalancePanel = (props: {
  trial?: TrialBalance;
  recon?: ReconRow[];
}) => {
  const { trial, recon = [] } = props;
  if (!trial) return <Empty>Opening the books...</Empty>;
  return (
    <div>
      <Report
        title={
          <>
            Trial Balance &mdash; {trial.book_label}{' '}
            <span style={{ color: trial.balanced ? SEAL_GREEN : SEAL_RED }}>
              {trial.balanced ? '(balanced)' : '(OUT OF BALANCE)'}
            </span>
          </>
        }
      >
        <TableRow
          header
          widths={[null, '90px', '80px', '80px']}
          cells={['Account', 'Class', 'Debit', 'Credit']}
        />
        <Rows>
          {trial.rows.map((r) => (
            <TableRow
              key={r.id}
              widths={[null, '90px', '80px', '80px']}
              cells={[r.name, r.class, blankZero(r.dr), blankZero(r.cr)]}
            />
          ))}
        </Rows>
        <TableRow
          bold
          widths={[null, '90px', '80px', '80px']}
          cells={['Total', '', num(trial.total_dr), num(trial.total_cr)]}
        />
      </Report>

      <Report title="Reconciliation">
        <div style={{ color: INK_SOFT, padding: '6px 12px 2px' }}>
          Book balancing vs. actual numbers. Drift indicates a bookkeeping error
          (i.e. vanished accounts).
        </div>
        <TableRow
          header
          widths={[null, '80px', '80px', '70px']}
          cells={['Check', 'Books', 'Actual', 'Drift']}
        />
        <Rows>
          {recon.map((r, i) => (
            <TableRow
              key={i}
              widths={[null, '80px', '80px', '70px']}
              color={Math.abs(r.drift) >= 0.5 ? SEAL_RED : INK}
              cells={[r.label, num(r.ledger), num(r.actual), num(r.drift)]}
            />
          ))}
        </Rows>
      </Report>
    </div>
  );
};

// --- Income statement ------------------------------------------------------

const IncomeSection = (props: { title: string; lines: IncomeLine[] }) => (
  <>
    <Subhead>{props.title}</Subhead>
    {props.lines.length === 0 && <Empty>Nothing recorded.</Empty>}
    <Rows>
      {props.lines.map((l) => (
        <TableRow
          key={l.id}
          widths={[null, '70px', '70px', '80px']}
          cells={[l.name, num(l.today), num(l.yesterday), num(l.total)]}
        />
      ))}
    </Rows>
  </>
);

export const IncomeStatementPanel = (props: { stmt?: IncomeStatement }) => {
  const { stmt } = props;
  if (!stmt) return <Empty>Opening the books...</Empty>;
  const widths = [null, '70px', '70px', '80px'];
  return (
    <Report title={<>Income Statement &mdash; {stmt.book_label}</>}>
      <TableRow
        header
        widths={widths}
        cells={['', 'Open day', 'Last day', 'To date']}
      />
      <IncomeSection title="Revenue" lines={stmt.revenue} />
      <TableRow
        bold
        widths={widths}
        cells={[
          'Total revenue',
          num(stmt.revenue_today),
          num(stmt.revenue_yesterday),
          num(stmt.revenue_total),
        ]}
      />
      <IncomeSection title="Expenses" lines={stmt.expenses} />
      <TableRow
        bold
        widths={widths}
        cells={[
          'Total expenses',
          num(stmt.expense_today),
          num(stmt.expense_yesterday),
          num(stmt.expense_total),
        ]}
      />
      <TableRow
        bold
        color={stmt.net_total >= 0 ? SEAL_GREEN : SEAL_RED}
        widths={widths}
        cells={[
          stmt.net_total >= 0 ? 'Net surplus' : 'Net deficit',
          num(stmt.net_today),
          num(stmt.net_yesterday),
          num(stmt.net_total),
        ]}
      />
      <div style={{ color: INK_SOFT, padding: '6px 12px' }}>
        &ldquo;Open day&rdquo; is everything since the last close
        {stmt.closed_day >= 0 ? ` (day ${stmt.closed_day})` : ''}.
      </div>
    </Report>
  );
};

// --- Balance sheet ---------------------------------------------------------

const BalanceSection = (props: { title: string; lines: BalanceLine[] }) => (
  <>
    <Subhead>{props.title}</Subhead>
    {props.lines.length === 0 && <Empty>None.</Empty>}
    <Rows>
      {props.lines.map((l) => (
        <TableRow
          key={l.id}
          widths={[null, '90px']}
          cells={[l.name, num(l.balance)]}
        />
      ))}
    </Rows>
  </>
);

export const BalanceSheetPanel = (props: { sheet?: BalanceSheet }) => {
  const { sheet } = props;
  if (!sheet) return <Empty>Opening the books...</Empty>;
  return (
    <div>
      <Report
        title={
          <>
            Balance Sheet &mdash; {sheet.book_label}{' '}
            <span style={{ color: sheet.balanced ? SEAL_GREEN : SEAL_RED }}>
              {sheet.balanced ? '(balanced)' : '(OUT OF BALANCE)'}
            </span>
          </>
        }
      >
        <BalanceSection title="Assets" lines={sheet.assets} />
        <TableRow
          bold
          widths={[null, '90px']}
          cells={['Total assets', num(sheet.total_assets)]}
        />
        <BalanceSection title="Liabilities" lines={sheet.liabilities} />
        <TableRow
          bold
          widths={[null, '90px']}
          cells={['Total liabilities', num(sheet.total_liabilities)]}
        />
        <BalanceSection title="Equity" lines={sheet.equity} />
        <TableRow
          widths={[null, '90px']}
          cells={[
            'Surplus to date (revenue less expenses)',
            num(sheet.surplus),
          ]}
        />
        {!!sheet.unclassified && (
          <TableRow
            widths={[null, '90px']}
            cells={['Unclassified (net)', num(sheet.unclassified)]}
          />
        )}
        <TableRow
          bold
          widths={[null, '90px']}
          cells={['Total liabilities and equity', num(sheet.total_equity_side)]}
        />
      </Report>
    </div>
  );
};

// --- Subsidiary ledgers ----------------------------------------------------

export const SubsidiaryPanel = (props: { sub?: Subsidiary }) => {
  const { sub } = props;
  if (!sub) return <Empty>Opening the books...</Empty>;
  return (
    <div>
      <Report title="Loans Receivable">
        <TableRow
          header
          widths={[null, null, '56px', '48px', '56px', '60px', '70px']}
          cells={[
            'Debtor',
            'Lender',
            'Principal',
            'Rate',
            'Due day',
            'Repaid',
            'Owed',
          ]}
        />
        {sub.loans.length === 0 && <Empty>No loans outstanding.</Empty>}
        <Rows>
          {sub.loans.map((l, i) => (
            <TableRow
              key={i}
              color={l.defaulted ? SEAL_RED : INK}
              widths={[null, null, '56px', '48px', '56px', '60px', '70px']}
              cells={[
                `${l.debtor}${l.defaulted ? ' (defaulted)' : ''}`,
                l.lender,
                num(l.principal),
                `${l.rate_pct}%`,
                l.due_day,
                num(l.repaid),
                num(l.remaining_due),
              ]}
            />
          ))}
        </Rows>
      </Report>

      <Report title="Poll Levy Receivable">
        <TableRow
          header
          widths={[null, null, '70px']}
          cells={['Subject', 'Station', 'Owed']}
        />
        {sub.poll_arrears.length === 0 && <Empty>No arrears.</Empty>}
        <Rows>
          {sub.poll_arrears.map((a, i) => (
            <TableRow
              key={i}
              widths={[null, null, '70px']}
              cells={[a.name, a.job, num(a.owed)]}
            />
          ))}
        </Rows>
      </Report>

      <Report title="Receivables">
        <Rows>
          {sub.receivables.map((r, i) => (
            <TableRow
              key={i}
              widths={[null, '90px']}
              cells={[r.name, num(r.balance)]}
            />
          ))}
        </Rows>
      </Report>

      <Report title="Payables">
        <Rows>
          {sub.payables.map((p, i) => (
            <TableRow
              key={i}
              widths={[null, '90px']}
              cells={[p.name, num(p.balance)]}
            />
          ))}
        </Rows>
      </Report>

      <Report title="Stockpile Inventory">
        <TableRow
          header
          widths={[null, '64px', '64px', '80px']}
          cells={['Goods', 'Units', 'Price', 'Value']}
        />
        {sub.inventory.length === 0 && <Empty>The stockpile is empty.</Empty>}
        <Rows>
          {sub.inventory.map((g, i) => (
            <TableRow
              key={i}
              widths={[null, '64px', '64px', '80px']}
              cells={[g.name, g.units, num(g.unit_price), num(g.value)]}
            />
          ))}
        </Rows>
        <TableRow
          bold
          widths={[null, '90px', '90px']}
          cells={[
            'On hand / on the books',
            money(sub.inventory_live),
            money(sub.inventory_booked),
          ]}
        />
      </Report>

      <Report title="Payroll Register">
        <TableRow
          header
          widths={[null, '56px', '56px', '72px', '80px']}
          cells={['Station', 'Wage', 'Heads', 'Suspended', 'Daily cost']}
        />
        <Rows>
          {sub.payroll.map((p, i) => (
            <TableRow
              key={i}
              widths={[null, '56px', '56px', '72px', '80px']}
              cells={[
                p.job,
                num(p.wage),
                p.heads,
                p.suspended || '',
                num(p.daily_cost),
              ]}
            />
          ))}
        </Rows>
        <TableRow
          bold
          widths={[null, '80px']}
          cells={['Daily payroll', money(sub.payroll_total)]}
        />
      </Report>

      <Report title="Tax Ledger">
        <TableRow
          header
          widths={[null, '56px', '90px', '90px']}
          cells={['Levy', 'Rate', 'Collected', 'Exempted']}
        />
        <Rows>
          {sub.taxes.map((t, i) => (
            <TableRow
              key={i}
              widths={[null, '56px', '90px', '90px']}
              cells={[
                t.name,
                t.rate_pct === null ? '' : `${t.rate_pct}%`,
                num(t.collected),
                num(t.exempted),
              ]}
            />
          ))}
        </Rows>
      </Report>
    </div>
  );
};
