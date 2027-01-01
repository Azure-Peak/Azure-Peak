import type { KeyboardEvent, ReactNode } from 'react';
import { Window } from 'tgui/layouts';
import { Button } from 'tgui-core/components';

import { Loader } from './Loader';

const LINE_HEIGHT = 20;
const MAX_LINES = 20;

export const PROMPT_FRAME = 52;
export const PROMPT_BUTTONS = 42;

export const promptMessageHeight = (message: string, width: number) => {
  if (!message) {
    return 0;
  }
  const perLine = Math.floor((width - 48) / 7);
  const lines = message
    .split('\n')
    .reduce(
      (sum, line) => sum + Math.max(1, Math.ceil(line.length / perLine)),
      0,
    );
  return Math.min(lines, MAX_LINES) * LINE_HEIGHT + 24;
};

type PromptProps = {
  title: string;
  width: number;
  height: number;
  timeout?: number | null;
  theme?: string | null;
  onKeyDown?: (event: KeyboardEvent<HTMLDivElement>) => void;
  children: ReactNode;
};

export const Prompt = (props: PromptProps) => {
  const { title, width, height, timeout, theme, onKeyDown, children } = props;

  return (
    <Window
      className="Prompt__Window"
      title={title}
      width={width}
      height={height}
      theme={theme || 'parchment'}
    >
      {!!timeout && <Loader value={timeout} />}
      <Window.Content onKeyDown={onKeyDown}>
        <div className="Prompt">{children}</div>
      </Window.Content>
    </Window>
  );
};

type PromptMessageProps = {
  children: ReactNode;
  help?: string;
};

export const PromptMessage = (props: PromptMessageProps) => {
  const { children, help } = props;

  if (!children && !help) {
    return null;
  }

  return (
    <div className="Parchment__Sheet Prompt__Message">
      <div>{children}</div>
      {!!help && (
        <Button
          compact
          color="transparent"
          icon="question-circle"
          tooltip={help}
          tooltipPosition="left"
        />
      )}
    </div>
  );
};
