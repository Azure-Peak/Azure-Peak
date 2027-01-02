import { type CSSProperties, useEffect, useRef, useState } from 'react';
import { KeyListener } from 'tgui-core/components';
import type { KeyEvent } from 'tgui-core/events';
import { type BooleanLike, classes as classNames } from 'tgui-core/react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  type ClassEntry,
  ClassPage,
  type JobEntry,
  slotText,
} from './ClassPreview';
import {
  FONT_SMALL,
  FONT_TITLE,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  pageStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  subtitleStyle,
  tocLinkStyle,
} from './common/parchment';

type ClassOption = { id: string; name: string; plus: number };

type ClassGroup = {
  name: string;
  special: BooleanLike;
  classes: ClassOption[];
};

type Selected = {
  id: string;
  special: BooleanLike;
  entry: ClassEntry;
  subclasses: { name: string; desc: string | null }[];
};

type Data = {
  job: JobEntry | null;
  groups: ClassGroup[];
  selected: Selected | null;
  can_toggle: BooleanLike;
  showing_pilgrims: BooleanLike;
};

const SEARCH_THRESHOLD = 12;

const optionKey = (id: string, special: BooleanLike) =>
  `${special ? 'special' : 'class'}:${id}`;

const optionStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  padding: '3px 12px',
  outline: 'none',
});

const slotColor = (entry: ClassEntry) => {
  if (entry.slots < 0) {
    return SEAL_GREEN;
  }
  return entry.slots_taken >= entry.slots ? SEAL_RED : SEAL_AMBER;
};

const SlotBar = (props: { entry?: ClassEntry }) => {
  const { entry } = props;
  const known = entry?.slots !== undefined;

  return (
    <div
      className="Parchment__Note"
      style={{
        flexShrink: 0,
        marginRight: '15px',
        color: known ? slotColor(entry) : undefined,
        fontSize: FONT_TITLE,
        fontWeight: 'bold',
        textAlign: 'center',
      }}
    >
      {known ? slotText(entry) : '\u00a0'}
    </div>
  );
};

const answerStyle = (color: string, disabled: boolean): CSSProperties => ({
  ...inkButtonStyle({ color: disabled ? INK_FAINT : color, disabled }),
  flex: 1,
  padding: '6px 10px',
  fontSize: FONT_TITLE,
});

const SelectedClass = (props: { selected: Selected; job: JobEntry | null }) => {
  const { selected, job } = props;
  const { entry, subclasses } = selected;

  const subclassCard = subclasses.length > 0 && (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">Subclasses</div>
      {subclasses.map((subclass) => (
        <div key={subclass.name}>
          <b>{subclass.name}</b>
          {!!subclass.desc && (
            <div style={{ color: INK_SOFT }}>{subclass.desc}</div>
          )}
        </div>
      ))}
    </div>
  );

  if (job?.obscured) {
    return (
      <>
        <div className="Parchment__Sheet Parchment__Card">
          <div className="Parchment__Header">{entry.name}</div>
          <i>{decodeHtmlEntities(entry.tutorial || '')}</i>
        </div>
        {subclassCard}
      </>
    );
  }

  return (
    <ClassPage hideSlots entry={entry} job={job} title="">
      {subclassCard}
    </ClassPage>
  );
};

export const ClassSelection = () => {
  const { act, data } = useBackend<Data>();
  const { job, groups = [], selected, can_toggle, showing_pilgrims } = data;

  const [search, setSearch] = useState('');
  const buttons = useRef<Record<string, HTMLButtonElement | null>>({});
  const current = useRef<string | null>(null);

  const classCount = groups.reduce(
    (sum, group) => sum + group.classes.length,
    0,
  );
  const searchable = classCount > SEARCH_THRESHOLD;
  const query = searchable ? search.trim().toLowerCase() : '';
  const shownGroups = groups
    .map((group) => ({
      ...group,
      classes: group.classes.filter((option) =>
        option.name.toLowerCase().includes(query),
      ),
    }))
    .filter((group) => group.classes.length > 0);

  const selectedKey = selected
    ? optionKey(selected.id, selected.special)
    : null;

  useEffect(() => {
    act('refresh');
  }, []);

  useEffect(() => {
    current.current = selectedKey;
  }, [selectedKey]);

  const pick = (id: string, special: BooleanLike) => {
    current.current = optionKey(id, special);
    act(special ? 'select_special' : 'select_class', { id });
  };

  const onKeyDown = (key: KeyEvent) => {
    const letter = key.event.key.toLowerCase();
    if (letter.length !== 1 || letter === ' ' || key.ctrl || key.alt) {
      return;
    }
    key.event.preventDefault();
    const options = shownGroups.flatMap((group) =>
      group.classes.map((option) => ({
        id: option.id,
        name: option.name,
        special: group.special,
        key: optionKey(option.id, group.special),
      })),
    );
    const start = options.findIndex((option) => option.key === current.current);
    const next = [
      ...options.slice(start + 1),
      ...options.slice(0, start + 1),
    ].find((option) => option.name.toLowerCase().startsWith(letter));
    if (!next) {
      return;
    }
    buttons.current[next.key]?.focus();
    buttons.current[next.key]?.scrollIntoView({ block: 'nearest' });
    if (next.key !== current.current) {
      pick(next.id, next.special);
    }
  };

  return (
    <Window title="Class Selection" width={820} height={660} canClose={false}>
      <KeyListener onKeyDown={onKeyDown} />
      <Window.Content>
        <div
          style={{
            ...pageStyle,
            height: '100%',
            padding: '8px 12px',
            display: 'flex',
            flexDirection: 'column',
            gap: '8px',
            lineHeight: 1.4,
          }}
        >
          <div style={{ display: 'flex', flex: 1, minHeight: 0, gap: '10px' }}>
            <div className="Parchment__Rail">
              {searchable && (
                <input
                  type="text"
                  placeholder="Search to find a class"
                  value={search}
                  style={{
                    ...inkInputStyle,
                    boxSizing: 'border-box',
                    flexShrink: 0,
                    width: '100%',
                    marginBottom: '8px',
                  }}
                  onChange={(event) => setSearch(event.target.value)}
                />
              )}
              <div className="Parchment__Sheet Parchment__Scroll">
                {groups.length === 0 && (
                  <div style={{ padding: '8px 12px', color: INK_SOFT }}>
                    No classes available.
                  </div>
                )}
                {groups.length > 0 && shownGroups.length === 0 && (
                  <div style={{ padding: '8px 12px', color: INK_SOFT }}>
                    No classes found.
                  </div>
                )}
                {shownGroups.map((group) => (
                  <div key={group.name}>
                    <div className="Parchment__Header">{group.name}</div>
                    {group.classes.map((option, index) => {
                      const key = optionKey(option.id, group.special);
                      return (
                        <button
                          key={option.id}
                          ref={(element) => {
                            buttons.current[key] = element;
                          }}
                          type="button"
                          className={classNames([
                            'toc-link',
                            index % 2 === 0 && 'Parchment__Row--odd',
                          ])}
                          style={optionStyle(selectedKey === key)}
                          onClick={() => pick(option.id, group.special)}
                        >
                          {option.name}
                          {option.plus > 0 && (
                            <span style={{ color: SEAL_GREEN }}>
                              {' '}
                              {'+'.repeat(option.plus)}
                            </span>
                          )}
                        </button>
                      );
                    })}
                  </div>
                ))}
              </div>
              <div className="Parchment__Figure Parchment__Figure--archer" />
              {!!can_toggle && (
                <button
                  type="button"
                  style={{
                    ...inkButtonStyle(),
                    flexShrink: 0,
                    marginTop: '8px',
                  }}
                  onClick={() => act('toggle_combat_classes')}
                >
                  {showing_pilgrims
                    ? 'Show Combat Classes'
                    : 'Show Pilgrim Classes'}
                </button>
              )}
            </div>
            <div
              style={{
                flex: 1,
                minWidth: 0,
                display: 'flex',
                flexDirection: 'column',
                gap: '8px',
              }}
            >
              <div
                key={selected?.id}
                style={{
                  flex: 1,
                  minHeight: 0,
                  overflowY: 'auto',
                  scrollbarGutter: 'stable',
                }}
              >
                {selected ? (
                  <SelectedClass selected={selected} job={job} />
                ) : (
                  <div className="Parchment__Sheet Parchment__Card">
                    <div style={{ ...subtitleStyle, margin: 0 }}>
                      The fates giveth...
                    </div>
                  </div>
                )}
              </div>
              <SlotBar entry={selected?.entry} />
              <div
                style={{
                  display: 'flex',
                  gap: '10px',
                  flexShrink: 0,
                  marginRight: '15px',
                }}
              >
                <button
                  type="button"
                  disabled={!selected}
                  style={answerStyle(SEAL_RED, !selected)}
                  onClick={() => act('reject_class')}
                >
                  I reject this background
                </button>
                <button
                  type="button"
                  disabled={!selected}
                  style={answerStyle(SEAL_GREEN, !selected)}
                  onClick={() => act('confirm_class', { id: selected?.id })}
                >
                  This is my background
                </button>
              </div>
            </div>
          </div>
          <div
            className="Parchment__Note"
            style={{
              flexShrink: 0,
              color: INK_SOFT,
              fontSize: FONT_SMALL,
              textAlign: 'center',
            }}
          >
            By tapping a key on your keyboard, you may select the next class
            whose name starts with that letter.
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
