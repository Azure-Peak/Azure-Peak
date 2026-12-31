import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { TextArea } from 'tgui-core/components';
import { isEscape, KEY } from 'tgui-core/keys';
import type { BooleanLike } from 'tgui-core/react';

import { InputButtons } from './common/InputButtons';
import {
  PROMPT_BUTTONS,
  PROMPT_FRAME,
  Prompt,
  PromptMessage,
  promptMessageHeight,
} from './common/Prompt';

type TextInputData = {
  max_length: number;
  message: string;
  multiline: boolean;
  placeholder: string;
  timeout: number;
  title: string;
  spellcheck: BooleanLike;
  bigmodal?: boolean;
  width?: number;
  height?: number;
};

export const sanitizeMultiline = (toSanitize: string) => {
  return toSanitize.replace(/(\n|\r\n){3,}/, '\n\n');
};

export const removeAllSkiplines = (toSanitize: string) => {
  return toSanitize.replace(/[\r\n]+/, '');
};

export const TextInputModal = () => {
  const { act, data } = useBackend<TextInputData>();
  const {
    max_length,
    message = '',
    multiline,
    placeholder = '',
    timeout,
    title,
    spellcheck,
    bigmodal,
    width,
    height,
  } = data;

  const [input, setInput] = useState(placeholder || '');

  const onType = (value: string) => {
    if (value === input) {
      return;
    }
    const sanitizedInput = multiline
      ? sanitizeMultiline(value)
      : removeAllSkiplines(value);
    setInput(sanitizedInput);
  };

  const visualMultiline = multiline || input.length >= 30;
  const windowWidth = width || (bigmodal ? 530 : 325);
  const windowHeight =
    height ||
    (bigmodal
      ? 425
      : PROMPT_FRAME +
        promptMessageHeight(message, windowWidth) +
        (visualMultiline ? 110 : 36) +
        PROMPT_BUTTONS);

  function handleKeyDown(event: React.KeyboardEvent<HTMLDivElement>) {
    if (event.key === KEY.Enter && (!visualMultiline || !event.shiftKey)) {
      act('submit', { entry: input });
    }
    if (isEscape(event.key)) {
      act('cancel');
    }
  }
  return (
    <Prompt
      title={title}
      width={windowWidth}
      height={windowHeight}
      timeout={timeout}
      onKeyDown={handleKeyDown}
    >
      <PromptMessage>{message}</PromptMessage>
      <div className="Prompt__Fill">
        <TextArea
          autoFocus
          autoSelect
          fluid
          userMarkup={{ u: '_', i: '|', b: '+' }}
          height={visualMultiline ? '100%' : '1.8rem'}
          maxLength={max_length}
          onEscape={() => act('cancel')}
          onChange={onType}
          placeholder="Type something..."
          value={input}
        />
      </div>
      <div className="Prompt__Foot">
        <InputButtons input={input} message={`${input.length}`} />
      </div>
    </Prompt>
  );
};
