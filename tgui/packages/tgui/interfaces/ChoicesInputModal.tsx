import { type CSSProperties, useState } from 'react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  FONT_SMALL,
  fieldLabelStyle,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  pageStyle,
  rulerStyle,
  SEAL_RED,
  subTabBarStyle,
  subTabStyle,
  subtitleStyle,
} from './common/parchment';

type Question = {
  name: string;
  options: string[] | null;
  max_length: number | null;
  requires: Record<string, string | string[]> | null;
  desc: string | null;
  option_descs: Record<string, string> | null;
};

type Data = {
  title: string;
  message: string;
  questions: Question[];
  answers: Record<string, string>;
  errors: Record<string, string>;
};

const noteStyle: CSSProperties = {
  color: INK_SOFT,
  fontSize: FONT_SMALL,
  fontStyle: 'italic',
  marginTop: '3px',
};

const WINDOW_WIDTH = 680;
const MAX_WINDOW_HEIGHT = 820;
const OPTION_CHARS_PER_LINE = 46;
const LONG_OPTION_CHARS = 45;
const ROW_CHARS_PER_LINE = 64;
const NOTE_CHARS_PER_LINE = 72;

const hasLongOptions = (question: Question) =>
  !!question.options?.some((option) => option.length > LONG_OPTION_CHARS);

const optionStyle = (active: boolean, long: boolean): CSSProperties => ({
  ...subTabStyle(active),
  whiteSpace: 'normal',
  ...(long && { width: '100%', boxSizing: 'border-box' }),
});

const estimateOptions = (question: Question) => {
  if (hasLongOptions(question)) {
    return (question.options || []).reduce(
      (sum, option) =>
        sum + 12 + Math.ceil(option.length / ROW_CHARS_PER_LINE) * 20,
      0,
    );
  }
  const chars = (question.options || []).reduce(
    (sum, option) => sum + option.length + 4,
    0,
  );
  return Math.max(1, Math.ceil(chars / OPTION_CHARS_PER_LINE)) * 38;
};

const estimateHeight = (question: Question) => {
  const noteLines = Math.max(
    0,
    ...Object.values(question.option_descs || {}).map((desc) =>
      Math.ceil(desc.length / NOTE_CHARS_PER_LINE),
    ),
  );
  return (
    16 +
    estimateOptions(question) +
    (question.desc ? 20 : 0) +
    (noteLines ? noteLines * 18 + 4 : 0)
  );
};

export const ChoicesInputModal = () => {
  const { act, data } = useBackend<Data>();
  const { title, message, questions = [], answers = {}, errors = {} } = data;

  const [texts, setTexts] = useState<Record<string, string>>(() =>
    Object.fromEntries(
      questions
        .filter((question) => !question.options)
        .map((question) => [
          question.name,
          decodeHtmlEntities(answers[question.name] || ''),
        ]),
    ),
  );

  const isShown = (question: Question) =>
    Object.entries(question.requires || {}).every(([other, needed]) =>
      Array.isArray(needed)
        ? needed.includes(answers[other])
        : answers[other] === needed,
    );

  const submit = () => act('submit', { texts });

  return (
    <Window
      title={title}
      width={WINDOW_WIDTH}
      height={Math.min(
        MAX_WINDOW_HEIGHT,
        questions.reduce(
          (sum, question) => sum + estimateHeight(question),
          message ? 186 : 136,
        ),
      )}
      theme="parchment"
    >
      <Window.Content scrollable>
        <div style={{ ...pageStyle, minHeight: 0 }}>
          {!!message && (
            <>
              <div style={subtitleStyle}>{decodeHtmlEntities(message)}</div>
              <hr style={rulerStyle} />
            </>
          )}
          <div className="Parchment__Sheet Parchment__Card">
            {questions.filter(isShown).map((question) => (
              <div
                key={question.name}
                className="Parchment__Field"
                style={{ alignItems: 'flex-start' }}
              >
                <div style={{ ...fieldLabelStyle, paddingTop: '3px' }}>
                  {question.name}
                </div>
                <div style={{ flex: 1, minWidth: 0 }}>
                  {!!question.desc && (
                    <div
                      style={{
                        ...noteStyle,
                        marginTop: 0,
                        marginBottom: '3px',
                      }}
                    >
                      {question.desc}
                    </div>
                  )}
                  {question.options ? (
                    <div style={{ ...subTabBarStyle, margin: 0 }}>
                      {question.options.map((option) => (
                        <div
                          key={option}
                          style={optionStyle(
                            answers[question.name] === option,
                            hasLongOptions(question),
                          )}
                          onClick={() =>
                            act('select', { question: question.name, option })
                          }
                        >
                          {option}
                        </div>
                      ))}
                    </div>
                  ) : (
                    <input
                      type="text"
                      autoFocus
                      value={texts[question.name] || ''}
                      maxLength={question.max_length || undefined}
                      style={{
                        ...inkInputStyle,
                        width: '100%',
                        boxSizing: 'border-box',
                      }}
                      onChange={(e) =>
                        setTexts({ ...texts, [question.name]: e.target.value })
                      }
                      onKeyDown={(e) => {
                        if (e.key === 'Enter') {
                          submit();
                        }
                      }}
                    />
                  )}
                  {!!question.option_descs && (
                    <div style={{ display: 'grid' }}>
                      {Object.entries(question.option_descs).map(
                        ([option, desc]) => (
                          <div
                            key={option}
                            style={{
                              ...noteStyle,
                              gridArea: '1 / 1',
                              visibility:
                                answers[question.name] === option
                                  ? 'visible'
                                  : 'hidden',
                            }}
                          >
                            {desc}
                          </div>
                        ),
                      )}
                    </div>
                  )}
                  {!!errors[question.name] && (
                    <div
                      style={{
                        color: SEAL_RED,
                        fontSize: FONT_SMALL,
                        marginTop: '3px',
                      }}
                    >
                      {errors[question.name]}
                    </div>
                  )}
                </div>
              </div>
            ))}
          </div>
          <div style={{ textAlign: 'center', marginTop: '14px' }}>
            <button type="button" style={inkButtonStyle({})} onClick={submit}>
              Confirm
            </button>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
