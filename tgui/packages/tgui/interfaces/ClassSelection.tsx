import { type CSSProperties, useEffect } from 'react';
import { type BooleanLike, classes as classNames } from 'tgui-core/react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { type ClassEntry, ClassPage, type JobEntry } from './ClassPreview';
import {
  FONT_TITLE,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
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

const optionStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  padding: '3px 12px',
});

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
    <ClassPage entry={entry} job={job} title="">
      {subclassCard}
    </ClassPage>
  );
};

export const ClassSelection = () => {
  const { act, data } = useBackend<Data>();
  const { job, groups = [], selected, can_toggle, showing_pilgrims } = data;

  useEffect(() => {
    act('refresh');
  }, []);

  return (
    <Window
      title="Class Selection"
      width={820}
      height={660}
      theme="parchment"
      canClose={false}
    >
      <Window.Content>
        <div
          style={{
            ...pageStyle,
            height: '100%',
            padding: '8px 12px',
            display: 'flex',
            gap: '10px',
            lineHeight: 1.4,
          }}
        >
          <div className="Parchment__Rail">
            <div className="Parchment__Sheet Parchment__Scroll">
              {groups.length === 0 && (
                <div style={{ padding: '8px 12px', color: INK_SOFT }}>
                  No classes available.
                </div>
              )}
              {groups.map((group) => (
                <div key={group.name}>
                  <div className="Parchment__Header">{group.name}</div>
                  {group.classes.map((option, index) => {
                    const active =
                      selected?.id === option.id &&
                      !!selected.special === !!group.special;
                    return (
                      <button
                        key={option.id}
                        type="button"
                        className={classNames([
                          'toc-link',
                          index % 2 === 0 && 'Parchment__Row--odd',
                        ])}
                        style={optionStyle(active)}
                        onClick={() =>
                          act(
                            group.special ? 'select_special' : 'select_class',
                            { id: option.id },
                          )
                        }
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
      </Window.Content>
    </Window>
  );
};
