import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  fieldLabelStyle,
  fieldRowStyle,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  subTabBarStyle,
  subTabStyle,
  subtitleStyle,
  titleStyle,
} from './common/parchment';

type Question = {
  name: string;
  options: string[];
  requires: Record<string, string> | null;
};

type Data = {
  title: string;
  message: string;
  questions: Question[];
  answers: Record<string, string>;
};

export const ChoicesInputModal = () => {
  const { act, data } = useBackend<Data>();
  const { title, message, questions = [], answers = {} } = data;

  const isShown = (question: Question) =>
    Object.entries(question.requires || {}).every(
      ([other, needed]) => answers[other] === needed,
    );

  return (
    <Window
      title={title}
      width={560}
      height={200 + questions.length * 60}
      theme="parchment"
    >
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>{title}</div>
          {!!message && (
            <div style={subtitleStyle}>{decodeHtmlEntities(message)}</div>
          )}
          <hr style={rulerStyle} />
          {questions.filter(isShown).map((question) => (
            <div
              key={question.name}
              style={{ ...fieldRowStyle, alignItems: 'center' }}
            >
              <div style={fieldLabelStyle}>{question.name}</div>
              <div style={{ ...subTabBarStyle, flex: 1, margin: 0 }}>
                {question.options.map((option) => (
                  <div
                    key={option}
                    style={subTabStyle(answers[question.name] === option)}
                    onClick={() =>
                      act('select', { question: question.name, option })
                    }
                  >
                    {option}
                  </div>
                ))}
              </div>
            </div>
          ))}
          <div style={{ textAlign: 'center', marginTop: '14px' }}>
            <button
              type="button"
              style={inkButtonStyle({})}
              onClick={() => act('submit')}
            >
              Confirm
            </button>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
