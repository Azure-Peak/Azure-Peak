import { useEffect, useMemo, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { Button } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { dragStartHandler, resizeStartHandler } from '../drag';
import { suspendStart } from '../events/handlers/suspense';
import { Window } from '../layouts';
import { FormattingHelp } from './common/FormattingHelp';

type Data = {
  large?: 1;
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
const MAX_FIELDS = 15;
const LOW_SPACE = 200;

export const PaperSheet = () => {
  const { act, data } = useBackend<Data>();
  const { large, html, writing, ink, ink_font, used, max_length } = data;
  const bodyRef = useRef<HTMLDivElement>(null);
  const penRef = useRef<HTMLTextAreaElement>(null);
  const submittedRef = useRef(false);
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
    if (submittedRef.current) {
      submittedRef.current = false;
      setDraft('');
    }
    setTarget(END);
    setField(null);
  }, [html]);

  const remaining = max_length - used - draft.length;
  const canWrite = !!draft.trim() && remaining >= 0;

  const write = () => {
    if (!canWrite) {
      return;
    }
    submittedRef.current = true;
    act('write', { field: target, text: draft });
  };

  const pickTarget = (event: React.MouseEvent) => {
    if (!writing) {
      return;
    }
    const clicked = (event.target as Element).closest('.paper_field');
    const index = clicked ? getFields().indexOf(clicked) : -1;
    if (index < 0 || index >= MAX_FIELDS) {
      if (event.target === event.currentTarget) {
        penRef.current?.focus();
      }
      return;
    }
    if (index + 1 === target) {
      return;
    }
    setTarget(index + 1);
    setField(clicked);
  };

  const pen = (
    <textarea
      key={target}
      ref={penRef}
      className="PaperSheet__Pen"
      autoFocus
      rows={1}
      maxLength={max_length}
      placeholder="Write here..."
      style={{ color: ink, fontFamily: ink_font }}
      value={draft}
      onChange={(event) => {
        submittedRef.current = false;
        setDraft(event.target.value);
      }}
      onKeyDown={(event) => {
        if (event.key === 'Enter' && event.ctrlKey) {
          event.preventDefault();
          write();
        }
      }}
    />
  );

  return (
    <Window
      className="PaperSheet__Window"
      width={large ? 750 : 500}
      height={large ? 850 : 500}
      chromeless
    >
      <Window.Content fitted>
        <div className="PaperSheet">
          <div className="Parchment__Paper PaperSheet__Page">
            <div className="PaperSheet__Top" onMouseDown={dragStartHandler}>
              {!!writing && (
                <div
                  className="PaperSheet__Tools"
                  onMouseDown={(event) => event.stopPropagation()}
                >
                  {remaining <= LOW_SPACE && (
                    <span
                      className={classes([
                        'PaperSheet__Space',
                        remaining < 0 && 'PaperSheet__Space--over',
                      ])}
                    >
                      {remaining}
                    </span>
                  )}
                  <Button
                    compact
                    color="transparent"
                    icon="feather"
                    disabled={!canWrite}
                    tooltip="Write (Ctrl+Enter)"
                    tooltipPosition="bottom-end"
                    onClick={write}
                  />
                  <FormattingHelp extraRows={PAPER_HELP} />
                </div>
              )}
              <button
                type="button"
                className="PaperSheet__Close"
                aria-label="Close"
                onMouseDown={(event) => event.stopPropagation()}
                onClick={() => suspendStart()}
              >
                ×
              </button>
            </div>
            <div
              className={classes([
                'PaperSheet__Scroll',
                writing && 'PaperSheet__Scroll--writing',
              ])}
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
        </div>
        <div
          className="Window__resizeHandle__e"
          onMouseDown={resizeStartHandler(1, 0) as any}
        />
        <div
          className="Window__resizeHandle__s"
          onMouseDown={resizeStartHandler(0, 1) as any}
        />
        <div
          className="Window__resizeHandle__se"
          onMouseDown={resizeStartHandler(1, 1) as any}
        />
      </Window.Content>
    </Window>
  );
};
