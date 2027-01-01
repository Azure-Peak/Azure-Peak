import type { BooleanLike } from 'tgui-core/react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { INK_SOFT, ParchmentPage, SEAL_RED } from './common/parchment';

type Entry = {
  name: string;
  slots?: string;
  full?: BooleanLike;
  restrictions?: string[];
};

type Data = {
  entries: Entry[];
  message: string | null;
};

export const SubclassNotes = () => {
  const { data } = useBackend<Data>();
  const { entries, message } = data;

  return (
    <Window
      theme="parchment"
      width={message ? 425 : 310}
      height={message ? 200 : 320}
    >
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '10px' }}>
          {message ? (
            <div
              className="Parchment__Sheet Parchment__Card"
              style={{ margin: 0, overflowY: 'auto' }}
            >
              {message}
            </div>
          ) : (
            <div className="Parchment__Sheet Parchment__Sheet--list">
              <div className="Parchment__Scroll Parchment__Rows">
                {entries.map((entry) => (
                  <EntryRow key={entry.name} entry={entry} />
                ))}
              </div>
            </div>
          )}
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};

const EntryRow = (props: { entry: Entry }) => {
  const { name, slots, full, restrictions } = props.entry;

  return (
    <div style={{ padding: '4px 12px' }}>
      <div
        style={{
          display: 'flex',
          justifyContent: 'space-between',
          gap: '12px',
          fontWeight: restrictions ? 'bold' : undefined,
        }}
      >
        <span>{decodeHtmlEntities(name)}</span>
        {!!slots && (
          <b style={{ color: full ? SEAL_RED : undefined, flexShrink: 0 }}>
            {slots}
          </b>
        )}
      </div>
      {restrictions?.map((restriction) => (
        <div key={restriction} style={{ paddingLeft: '12px', color: INK_SOFT }}>
          {decodeHtmlEntities(restriction)}
        </div>
      ))}
    </div>
  );
};
