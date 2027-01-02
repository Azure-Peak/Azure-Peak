import { memo } from 'react';
import { restoreFocus } from '../focus';
import { useStat } from '../store';

const STAT_HELP = ['STR', 'PER', 'INT', 'CON', 'WIL', 'SPD', 'FOR'];

const StatsRow = memo(function StatsRow(props: { text: string }) {
  const { text } = props;
  const colon = text.indexOf(':');
  if (colon === -1) {
    return <div>{text}</div>;
  }
  const label = text.substring(0, colon);
  const stat = label.trim();
  const hasHelp = STAT_HELP.includes(stat);
  let className = `stat-label stat-label-${stat.toLowerCase()}`;
  if (hasHelp) {
    className += ' stat-help';
  }
  return (
    <div>
      <span
        className={className}
        onClick={
          hasHelp
            ? () => {
                Byond.sendMessage('Stat-Help', { stat });
                restoreFocus();
              }
            : undefined
        }
      >
        {label}:
      </span>
      {text.substring(colon + 1)}
    </div>
  );
});

export function StatsTab() {
  const parts = useStat('stats');
  return (
    <div className="stat-rows">
      {parts.map((text, index) => (
        <StatsRow key={index} text={String(text)} />
      ))}
    </div>
  );
}
