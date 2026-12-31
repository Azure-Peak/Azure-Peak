/**
 * @file
 * @copyright 2023 itsmeow
 * @license MIT
 */
import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { type HsvaColor, hexToHsva, hsvaToHex } from 'tgui-core/color';
import { Autofocus } from 'tgui-core/components';
import { InputButtons } from '../common/InputButtons';
import { Prompt, PromptMessage, promptMessageHeight } from '../common/Prompt';
import { ColorSelector } from './ColorSetter';

const WINDOW_WIDTH = 700;

export type ColorPickerData = {
  timeout: number | null;
  autofocus: boolean;
  large_buttons: boolean;
  swapped_buttons: boolean;
  title: string;
  default_color: string;
  message: string;
  named_presets: Record<string, string> | null;
  theme: string | null;
};

export const ColorPickerModal = () => {
  const { data } = useBackend<ColorPickerData>();
  const {
    timeout,
    autofocus,
    title,
    default_color = '#000000',
    message,
    theme,
  } = data;

  const [selectedColor, setSelectedColor] = useState<HsvaColor>(
    hexToHsva(default_color),
  );

  return (
    <Prompt
      title={title || 'Colour Editor'}
      width={WINDOW_WIDTH}
      height={414 + promptMessageHeight(message || '', WINDOW_WIDTH)}
      timeout={timeout}
      theme={theme}
    >
      {!!autofocus && <Autofocus />}
      <PromptMessage>{message}</PromptMessage>
      <div className="Parchment__Sheet Prompt__Fill ColorPicker">
        <ColorSelector
          color={selectedColor}
          setColor={setSelectedColor}
          defaultColor={default_color}
        />
      </div>
      <div className="Prompt__Foot">
        <InputButtons input={hsvaToHex(selectedColor)} />
      </div>
    </Prompt>
  );
};
