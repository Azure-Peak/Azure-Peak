import type { CSSProperties } from 'react';
import { Tooltip } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useClickSounds } from './common/menuSounds';
import {
  FONT_BODY,
  INK,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  SEAL_AMBER,
  SEAL_RED,
  TITLE,
  tintedInk,
  tocLinkStyle,
} from './common/parchment';

type JobOption = {
  rank: string;
  name: string;
  filled: number;
  total: number;
  leader: BooleanLike;
  prioritized: BooleanLike;
  has_slots_info: BooleanLike;
  has_incompatibilities: BooleanLike;
};

type Department = { name: string; color: string; jobs: JobOption[] };

type Data = {
  round_duration: string;
  sieges: { rank: string; label: string }[];
  departments: Department[];
};

const COLUMN_COUNT = 4;
const HEADER_ROWS = 1.6;

const markStyle = (color: string): CSSProperties => ({
  flexShrink: 0,
  padding: '3px 3px',
  border: 'none',
  background: 'none',
  color,
  font: 'inherit',
  fontSize: FONT_BODY,
  fontWeight: 'bold',
  cursor: 'pointer',
});

const splitColumns = (departments: Department[]) => {
  const columns: Department[][] = Array.from(
    { length: COLUMN_COUNT },
    () => [],
  );
  const weight = (department: Department) =>
    department.jobs.length + HEADER_ROWS;
  let remaining = departments.reduce((sum, entry) => sum + weight(entry), 0);
  let index = 0;
  let filled = 0;
  let target = remaining / COLUMN_COUNT;
  for (const department of departments) {
    const size = weight(department);
    if (index < COLUMN_COUNT - 1 && filled > 0 && filled + size / 2 > target) {
      remaining -= filled;
      index++;
      filled = 0;
      target = remaining / (COLUMN_COUNT - index);
    }
    columns[index].push(department);
    filled += size;
  }
  return columns;
};

const JobRow = (props: { job: JobOption; odd: boolean }) => {
  const { job, odd } = props;
  const { act } = useBackend<Data>();
  const { rank } = job;

  return (
    <div
      className={classes([odd && 'Parchment__Row--odd'])}
      style={{ display: 'flex', alignItems: 'stretch' }}
    >
      <button
        type="button"
        className="toc-link"
        style={{
          ...tocLinkStyle(false),
          background: 'transparent',
          display: 'flex',
          flex: 1,
          minWidth: 0,
          gap: '8px',
          fontSize: FONT_BODY,
          padding: '3px 4px 3px 12px',
          color: job.prioritized ? SEAL_AMBER : job.leader ? TITLE : INK,
          fontWeight: job.leader || job.prioritized ? 'bold' : 'normal',
        }}
        onClick={() => act('join', { rank })}
      >
        <span style={{ flex: 1, minWidth: 0 }}>{job.name}</span>
        <span>
          {job.filled}/{job.total < 0 ? 'Unlimited' : job.total}
        </span>
      </button>
      <span
        style={{
          display: 'flex',
          flex: '0 0 50px',
          justifyContent: 'flex-end',
          paddingRight: '6px',
        }}
      >
        {!!job.has_incompatibilities && (
          <Tooltip content="Subclass incompatibilities">
            <button
              type="button"
              style={markStyle(SEAL_RED)}
              onClick={() => act('subclass_incompatibilities', { rank })}
            >
              (!!)
            </button>
          </Tooltip>
        )}
        {!!job.has_slots_info && (
          <Tooltip content="Subclass information">
            <button
              type="button"
              style={markStyle(SEAL_AMBER)}
              onClick={() => act('subclass_slots', { rank })}
            >
              (!)
            </button>
          </Tooltip>
        )}
      </span>
    </div>
  );
};

export const LateChoices = () => {
  const { act, data } = useBackend<Data>();
  useClickSounds();
  const { round_duration, sieges = [], departments = [] } = data;

  return (
    <Window title="Choose Class" width={980} height={700}>
      <Window.Content scrollable>
        <div
          style={{
            ...pageStyle,
            minHeight: 0,
            padding: '8px 12px',
            lineHeight: 1.3,
          }}
        >
          <div
            className="Parchment__Note"
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'space-between',
              marginBottom: '10px',
              color: INK_SOFT,
            }}
          >
            <span>Round Duration: {round_duration}</span>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('refresh')}
            >
              Refresh
            </button>
          </div>
          {sieges.length > 0 && (
            <div style={{ display: 'flex', gap: '10px', marginBottom: '10px' }}>
              {sieges.map((siege) => (
                <button
                  key={siege.rank}
                  type="button"
                  style={{
                    ...inkButtonStyle({ color: SEAL_RED }),
                    flex: 1,
                    padding: '6px 10px',
                  }}
                  onClick={() => act('join', { rank: siege.rank })}
                >
                  {siege.label}
                </button>
              ))}
            </div>
          )}
          <div style={{ display: 'flex', gap: '10px', alignItems: 'start' }}>
            {splitColumns(departments).map((column, index) => (
              <div key={index} style={{ flex: '1 1 0', minWidth: 0 }}>
                {column.map((department) => (
                  <div
                    key={department.name}
                    className="Parchment__Sheet"
                    style={{ marginBottom: '10px', overflow: 'hidden' }}
                  >
                    <div
                      className="Parchment__Header"
                      style={{ color: tintedInk(department.color) }}
                    >
                      {department.name}
                    </div>
                    {department.jobs.map((job, row) => (
                      <JobRow key={job.rank} job={job} odd={row % 2 === 0} />
                    ))}
                  </div>
                ))}
              </div>
            ))}
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
