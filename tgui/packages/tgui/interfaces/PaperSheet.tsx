import { useEffect, useMemo, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { Button } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { FormattingHelp } from './common/FormattingHelp';
import { FONT_SMALL, INK_SOFT } from './common/parchment';

type Data = {
  name: string;
  html: string;
  writing: 0 | 1;
  ink: string;
  ink_font: string;
  used: number;
  max_length: number;
};

const PAPER_HELP: [string, string][] = [
  ['\\', 'Escapes special characters.'],
  [',k(text)', 'Writes the text in the language whose key is k, as in speech.'],
];

const END = 0;

export const PaperSheet = () => {
  const { act, data } = useBackend<Data>();
  const { name, html, writing, ink, ink_font, used, max_length } = data;
  const bodyRef = useRef<HTMLDivElement>(null);
  const [draft, setDraft] = useState('');
  const [target, setTarget] = useState(END);
  const [field, setField] = useState<Element | null>(null);

  const body = useMemo(
    () => (
      <div
        ref={bodyRef}
        className="PaperSheet__Text"
        dangerouslySetInnerHTML={{ __html: html || '' }}
      />
    ),
    [html],
  );

  const getFields = () =>
    Array.from(bodyRef.current?.querySelectorAll('.paper_field') ?? []);

  useEffect(() => {
    setDraft('');
    setTarget(END);
    setField(null);
  }, [html, writing]);

  const pickTarget = (event: React.MouseEvent) => {
    if (!writing) {
      return;
    }
    const clicked = (event.target as Element).closest('.paper_field');
    const index = clicked ? getFields().indexOf(clicked) : -1;
    if (index < 0 || index + 1 === target) {
      return;
    }
    setTarget(index + 1);
    setField(clicked);
  };

  const pen = (
    <textarea
      key={target}
      className="PaperSheet__Pen"
      autoFocus
      rows={1}
      maxLength={max_length}
      placeholder="Write here..."
      style={{ color: ink, fontFamily: ink_font }}
      value={draft}
      onChange={(event) => setDraft(event.target.value)}
    />
  );

  return (
    <Window
      title={name}
      width={500}
      height={writing ? 540 : 500}
      buttons={writing ? <FormattingHelp extraRows={PAPER_HELP} /> : undefined}
    >
      <Window.Content>
        <div className="PaperSheet">
          <div className="Parchment__Paper PaperSheet__Page">
            <div
              className={
                writing
                  ? 'PaperSheet__Scroll PaperSheet__Scroll--writing'
                  : 'PaperSheet__Scroll'
              }
              onClick={pickTarget}
            >
              {body}
              {!!writing &&
                (field ? (
                  <button
                    type="button"
                    className="PaperSheet__End"
                    onClick={() => {
                      setTarget(END);
                      setField(null);
                    }}
                  >
                    Write here...
                  </button>
                ) : (
                  pen
                ))}
              {!!writing && !!field && createPortal(pen, field)}
            </div>
          </div>
          {!!writing && (
            <div className="PaperSheet__Controls">
              <span style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
                {used + draft.length} / {max_length}
              </span>
              <div style={{ flex: 1 }}>
                <Button
                  fluid
                  icon="feather"
                  color="good"
                  lineHeight="24px"
                  disabled={!draft.trim()}
                  onClick={() =>
                    act('write', { field: target || 'end', text: draft })
                  }
                >
                  Write
                </Button>
              </div>
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
