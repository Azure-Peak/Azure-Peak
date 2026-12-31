import { type ComponentRef, useRef, useState } from 'react';
import { Box, Floating, Icon, Input } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

const UNGROUPED = 'Other';

type SearchPickerProps = {
  options: string[];
  groups?: Record<string, string | null>;
  pinned?: string;
  selected: string;
  onSelected: (value: string) => void;
};

const byName = (a: string, b: string) => a.localeCompare(b);

const groupOptions = (
  options: string[],
  groups: Record<string, string | null>,
) => {
  const grouped = new Map<string, string[]>();
  for (const option of [...options].sort(byName)) {
    const group = groups[option] || UNGROUPED;
    grouped.set(group, [...(grouped.get(group) ?? []), option]);
  }
  return [...grouped].sort(
    ([a], [b]) =>
      Number(a === UNGROUPED) - Number(b === UNGROUPED) || byName(a, b),
  );
};

export const SearchPicker = (props: SearchPickerProps) => {
  const { options, groups = {}, pinned, selected, onSelected } = props;
  const [open, setOpen] = useState(false);
  const [query, setQuery] = useState('');
  const floating = useRef<ComponentRef<typeof Floating>>(null);

  const search = query.trim().toLowerCase();
  const grouped = groupOptions(
    options.filter(
      (option) =>
        (option !== pinned || search) &&
        (option.toLowerCase().includes(search) ||
          groups[option]?.toLowerCase().includes(search)),
    ),
    groups,
  );
  const showGroups = options.some((option) => groups[option]);

  const pick = (value: string) => {
    floating.current?.close();
    if (value !== selected) {
      onSelected(value);
    }
  };

  const entry = (value: string) => (
    <button
      key={value}
      type="button"
      aria-pressed={value === selected}
      className={classes([
        'PreferencesMenu__SearchPicker__Option',
        value === selected && 'PreferencesMenu__SearchPicker__Option--selected',
      ])}
      onClick={() => pick(value)}
    >
      {value}
    </button>
  );

  return (
    <Floating
      ref={floating}
      contentAutoWidth
      contentClasses="Dropdown__menu--wrapper"
      contentOffset={2}
      contentStyles={{ minWidth: '240px' }}
      placement="bottom-start"
      onOpenChange={(isOpen) => {
        setOpen(isOpen);
        setQuery('');
      }}
      content={
        <div
          className="PreferencesMenu__SearchPicker__Panel"
          onKeyDown={(event) => {
            if (event.key === 'Escape') {
              event.stopPropagation();
              floating.current?.close();
            }
          }}
        >
          <Input
            autoFocus
            fluid
            placeholder="Search..."
            value={query}
            onChange={setQuery}
            onEnter={() => {
              if (search && grouped.length) {
                pick(grouped[0][1][0]);
              }
            }}
          />
          <Box className="PreferencesMenu__SearchPicker__List">
            {pinned && !search ? entry(pinned) : null}
            <Box className="PreferencesMenu__SearchPicker__Groups">
              {grouped.map(([group, entries]) => (
                <Box
                  key={group}
                  className={classes([
                    'PreferencesMenu__SearchPicker__Group',
                    showGroups &&
                      'PreferencesMenu__SearchPicker__Group--titled',
                  ])}
                >
                  {showGroups ? (
                    <Box className="PreferencesMenu__SearchPicker__Title">
                      {group}
                    </Box>
                  ) : null}
                  {entries.map(entry)}
                </Box>
              ))}
            </Box>
            {search && !grouped.length ? (
              <Box className="PreferencesMenu__SearchPicker__Title">
                No matches
              </Box>
            ) : null}
          </Box>
        </div>
      }
    >
      <button
        type="button"
        aria-expanded={open}
        className="PreferencesMenu__SearchPicker"
      >
        <span>{selected}</span>
        <Icon name="magnifying-glass" />
      </button>
    </Floating>
  );
};
