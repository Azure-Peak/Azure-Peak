import { Fragment, memo, useMemo } from 'react';
import { runVerb } from '../focus';
import { setStat, useStat } from '../store';
import { compareNames, subCategoryOf, tabOfCategory } from '../tabs';
import type { VerbEntry } from '../types';

type VerbGroups = {
  base: string[];
  subs: [name: string, commands: string[]][];
};

export function groupVerbs(
  verbs: VerbEntry[],
  tab: string,
  split: boolean,
): VerbGroups {
  const base: string[] = [];
  const subs = new Map<string, string[]>();
  for (const [category, command] of verbs) {
    if (tabOfCategory(category, split) !== tab) {
      continue;
    }
    const sub = subCategoryOf(category, split);
    if (sub === null) {
      base.push(command);
      continue;
    }
    const list = subs.get(sub);
    if (list) {
      list.push(command);
    } else {
      subs.set(sub, [command]);
    }
  }
  base.sort(compareNames);
  for (const list of subs.values()) {
    list.sort(compareNames);
  }
  return {
    base,
    subs: Array.from(subs.entries()).sort((a, b) => compareNames(a[0], b[0])),
  };
}

type VerbItemProps = { command: string; hidden: boolean };

const VerbItem = memo(function VerbItem(props: VerbItemProps) {
  const { command, hidden } = props;
  return (
    <a
      href="#"
      className="grid-item"
      data-label={command}
      style={hidden ? { display: 'none' } : undefined}
      onClick={(event) => {
        event.preventDefault();
        runVerb(command.replace(/\s/g, '-'));
      }}
    >
      <span className="grid-item-text">{command}</span>
    </a>
  );
});

type VerbGridProps = { commands: string[]; query: string };

function VerbGrid(props: VerbGridProps) {
  const { commands, query } = props;
  return (
    <div className="grid-container">
      {commands.map((command) => (
        <VerbItem
          key={command}
          command={command}
          hidden={!!query && command.toLowerCase().indexOf(query) === -1}
        />
      ))}
    </div>
  );
}

export function VerbsTab(props: { tab: string }) {
  const { tab } = props;
  const verbs = useStat('verbs');
  const split = useStat('splitAdminTabs');
  const search = useStat('verbSearch');
  const groups = useMemo(
    () => groupVerbs(verbs, tab, split),
    [verbs, tab, split],
  );
  const query = search.toLowerCase();
  return (
    <>
      <input
        type="text"
        className="verb-search"
        placeholder="Search verbs..."
        value={search}
        onChange={(event) => setStat('verbSearch', event.target.value)}
      />
      <VerbGrid commands={groups.base} query={query} />
      {groups.subs.map(([name, commands]) => (
        <Fragment key={name}>
          <h3>{name}</h3>
          <VerbGrid commands={commands} query={query} />
        </Fragment>
      ))}
    </>
  );
}
