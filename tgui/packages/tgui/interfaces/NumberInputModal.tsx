import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Button, RestrictedInput, Stack } from 'tgui-core/components';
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

type Data = {
  init_value: number;
  max_value: number;
  message: string;
  min_value: number;
  round_value: BooleanLike;
  timeout: number;
  title: string;
};

const WINDOW_WIDTH = 320;

export function NumberInputModal() {
  const { act, data } = useBackend<Data>();
  const {
    init_value,
    max_value = 10000,
    message = '',
    min_value = 0,
    round_value,
    timeout,
    title,
  } = data;

  const [value, setValue] = useState(init_value);
  const [isValid, setIsValid] = useState(true);

  const windowHeight =
    PROMPT_FRAME +
    promptMessageHeight(message, WINDOW_WIDTH) +
    40 +
    PROMPT_BUTTONS;

  function handleKeyDown(event: React.KeyboardEvent<HTMLDivElement>) {
    if (event.key === KEY.Enter && isValid) {
      act('submit', { entry: value });
    }
    if (isEscape(event.key)) {
      act('cancel');
    }
  }

  return (
    <Prompt
      title={title}
      width={WINDOW_WIDTH}
      height={windowHeight}
      timeout={timeout}
      onKeyDown={handleKeyDown}
    >
      <PromptMessage>{message}</PromptMessage>
      <Stack>
        <Stack.Item>
          <Button
            disabled={value === min_value || min_value === -Infinity}
            icon={min_value === -Infinity ? 'infinity' : 'angle-double-left'}
            onClick={() => setValue(min_value ?? 0)}
            tooltip={min_value ? `Min (${min_value})` : 'Min'}
          />
        </Stack.Item>

        <Stack.Item>
          <Button
            icon="angle-down"
            disabled={value <= min_value}
            onClick={() => setValue((value) => value - 1)}
          />
        </Stack.Item>

        <Stack.Item grow>
          <RestrictedInput
            autoFocus
            autoSelect
            fluid
            allowFloats={!round_value}
            minValue={min_value}
            maxValue={max_value}
            onChange={setValue}
            onValidationChange={setIsValid}
            value={value}
          />
        </Stack.Item>

        <Stack.Item>
          <Button
            icon="angle-up"
            disabled={value >= max_value}
            onClick={() => setValue((value) => value + 1)}
          />
        </Stack.Item>

        <Stack.Item>
          <Button
            disabled={value === max_value || max_value === Infinity}
            icon={max_value === Infinity ? 'infinity' : 'angle-double-right'}
            onClick={() => setValue(max_value ?? 10000)}
            tooltip={max_value ? `Max (${max_value})` : 'Max'}
          />
        </Stack.Item>
        <Stack.Item>
          <Button
            disabled={value === init_value}
            icon="redo"
            onClick={() => setValue(init_value ?? 0)}
            tooltip={init_value ? `Reset (${init_value})` : 'Reset'}
          />
        </Stack.Item>
      </Stack>
      <div className="Prompt__Foot">
        <InputButtons input={value} disabled={!isValid} />
      </div>
    </Prompt>
  );
}
