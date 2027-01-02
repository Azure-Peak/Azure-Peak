import { PaginatedLog } from '../PaginatedLog';
import type { FundEntry, TabProps } from '../types';

export const FundActivity = ({
  fund,
  data,
}: {
  fund: FundEntry;
  data: TabProps['data'];
}) => {
  const log = data.institutional_logs[fund.id] ?? [];
  return (
    <>
      <div className="Parchment__Header">Tally</div>
      <PaginatedLog entries={log} />
    </>
  );
};
