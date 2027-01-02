import type { CSSProperties } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  FONT_HEAD,
  INK_SOFT,
  InkButton,
  ParchmentPage,
  rulerStyle,
  SEAL_GREEN,
  subtitleStyle,
  TITLE_FONT,
  tintedInk,
  titleStyle,
} from './common/parchment';

type Note = {
  name: string;
  desc: string;
};

type Chant = {
  id: string;
  name: string;
  verse: string[];
  abilities: Note[];
  weapons: string;
  button: string;
};

type Data = {
  title: string;
  accent: string;
  outburst: string | null;
  chants: Chant[];
  shared_abilities: string;
  shared_mechanics: Note[];
  preamble: { text: string; loud: boolean }[];
  closing: string;
};

const columnsStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'repeat(3, minmax(0, 1fr))',
  gridTemplateRows: 'repeat(6, auto)',
  columnGap: '12px',
  marginBottom: '12px',
};

const verseStyle: CSSProperties = {
  fontStyle: 'italic',
  lineHeight: 1.7,
  textAlign: 'center',
};

const weaponsStyle: CSSProperties = {
  alignSelf: 'end',
  padding: '10px 0',
  color: INK_SOFT,
  fontStyle: 'italic',
  textAlign: 'center',
};

const Notes = ({ notes }: { notes: Note[] }) =>
  notes.map((note) => (
    <div key={note.name} style={{ margin: '5px 0' }}>
      <b>{note.name}</b> — {note.desc}
    </div>
  ));

export const SpellbladeChant = () => {
  const { act, data } = useBackend<Data>();
  const {
    title,
    accent,
    outburst,
    chants = [],
    shared_abilities,
    shared_mechanics = [],
    preamble = [],
    closing,
  } = data;
  const accentInk = tintedInk(accent);

  return (
    <Window title={title} width={1120} height={880} canClose={false}>
      <Window.Content scrollable>
        <ParchmentPage>
          <div style={{ ...titleStyle, color: accentInk }}>{title}</div>
          <div style={subtitleStyle}>
            You have 5 minutes to make your choice.
          </div>
          <hr style={rulerStyle} />

          <div style={columnsStyle}>
            {chants.map((chant) => (
              <div
                key={chant.id}
                className="Parchment__Sheet Parchment__Card"
                style={{
                  display: 'grid',
                  gridRow: 'span 6',
                  gridTemplateColumns: 'minmax(0, 1fr)',
                  gridTemplateRows: 'subgrid',
                  marginBottom: 0,
                }}
              >
                <div
                  className="Parchment__Header"
                  style={{
                    color: accentInk,
                    fontFamily: TITLE_FONT,
                    fontSize: FONT_HEAD,
                    textAlign: 'center',
                  }}
                >
                  {chant.name}
                </div>
                <div style={verseStyle}>
                  {chant.verse.map((line) => (
                    <div key={line}>{line}</div>
                  ))}
                  {!!outburst && (
                    <div style={{ fontStyle: 'normal', fontWeight: 'bold' }}>
                      {outburst}
                    </div>
                  )}
                </div>
                <div className="Parchment__Header">Abilities</div>
                <div>
                  <Notes notes={chant.abilities} />
                </div>
                <div style={weaponsStyle}>{chant.weapons}</div>
                <InkButton
                  style={{
                    width: '100%',
                    padding: '7px 10px',
                    color: SEAL_GREEN,
                  }}
                  onClick={() => act('choose', { chant: chant.id })}
                >
                  {chant.button}
                </InkButton>
              </div>
            ))}
          </div>

          <div className="Parchment__Sheet Parchment__Card">
            <div className="Parchment__Header">Shared Abilities</div>
            <div style={{ textAlign: 'center' }}>{shared_abilities}</div>
          </div>
          <div className="Parchment__Sheet Parchment__Card">
            <div className="Parchment__Header">Shared Mechanics</div>
            <Notes notes={shared_mechanics} />
          </div>

          <hr style={rulerStyle} />
          <div style={verseStyle}>
            {preamble.map(({ text, loud }) => (
              <div
                key={text}
                style={
                  loud
                    ? {
                        color: accentInk,
                        fontStyle: 'normal',
                        fontWeight: 'bold',
                      }
                    : undefined
                }
              >
                {text}
              </div>
            ))}
            <div style={{ marginTop: '10px' }}>{closing}</div>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
