import { type KeyboardEvent, useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Autofocus, Button } from 'tgui-core/components';
import { isEscape, KEY } from 'tgui-core/keys';
import { type BooleanLike, classes } from 'tgui-core/react';

import {
  PROMPT_BUTTONS,
  PROMPT_FRAME,
  Prompt,
  PromptMessage,
  promptMessageHeight,
} from './common/Prompt';

type Data = {
  autofocus: BooleanLike;
  buttons: string[];
  large_buttons: BooleanLike;
  message: string;
  swapped_buttons: BooleanLike;
  timeout: number;
  title: string;
};

enum DIRECTION {
  Increment = 1,
  Decrement = -1,
}

function textWidth(text: string) {
  const context = document.createElement('canvas').getContext('2d');
  if (!context) {
    return 0;
  }
  context.font = '15px Lora, serif';
  return context.measureText(text).width;
}

export function AlertModal() {
  const { act, data } = useBackend<Data>();
  const {
    autofocus,
    buttons = [],
    large_buttons,
    message = '',
    timeout,
    title,
  } = data;

  const [selected, setSelected] = useState(0);

  const windowWidth = 345 + (buttons.length > 2 ? 55 : 0);

  const isVerbose = buttons.some(
    (button) =>
      textWidth(large_buttons ? button.toUpperCase() : button) >
      (windowWidth - 24) / buttons.length - 36,
  );

  const windowHeight =
    PROMPT_FRAME +
    Math.max(promptMessageHeight(message, windowWidth), 44) +
    (isVerbose ? 36 * buttons.length + 8 : PROMPT_BUTTONS);

  /** Changes button selection, etc */
  function keyDownHandler(event: KeyboardEvent<HTMLDivElement>) {
    switch (event.key) {
      case KEY.Space:
      case KEY.Enter:
        act('choose', { choice: buttons[selected] });
        return;
      case KEY.Left:
        event.preventDefault();
        onKey(DIRECTION.Decrement);
        return;
      case KEY.Tab:
      case KEY.Right:
        event.preventDefault();
        onKey(DIRECTION.Increment);
        return;

      default:
        if (isEscape(event.key)) {
          act('cancel');
          return;
        }
    }
  }

  /** Manages iterating through the buttons */
  function onKey(direction: DIRECTION) {
    const newIndex = (selected + direction + buttons.length) % buttons.length;
    setSelected(newIndex);
  }

  return (
    <Prompt
      title={title}
      width={windowWidth}
      height={windowHeight}
      timeout={timeout}
      onKeyDown={keyDownHandler}
    >
      <PromptMessage>{message}</PromptMessage>
      {!!autofocus && <Autofocus />}
      <Choices selected={selected} column={isVerbose} />
    </Prompt>
  );
}

type ChoicesProps = {
  selected: number;
  column: boolean;
};

/**
 * Displays a list of buttons ordered by user prefs.
 */
function Choices(props: ChoicesProps) {
  const { act, data } = useBackend<Data>();
  const { buttons = [], large_buttons, swapped_buttons } = data;
  const { selected, column } = props;
  const choices = buttons.map((button, index) => (
    <Button
      key={index}
      fluid={column || !!large_buttons}
      minWidth={7}
      onClick={() => act('choose', { choice: button })}
      px={2}
      py={large_buttons ? 0.25 : 0}
      selected={selected === index}
      textAlign="center"
    >
      {!large_buttons ? button : button.toUpperCase()}
    </Button>
  ));

  return (
    <div
      className={classes([
        'Prompt__Choices',
        column && 'Prompt__Choices--column',
      ])}
    >
      {swapped_buttons ? choices : choices.reverse()}
    </div>
  );
}
