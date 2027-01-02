import {
  useEditorEffect,
  useEditorEventCallback,
  useEditorEventListener,
} from '@handlewithcare/react-prosemirror';
import { useCallback, useRef, useState } from 'react';
import { type HsvaColor, hexToHsva, hsvaToHex } from 'tgui-core/color';
import { Button, Stack } from 'tgui-core/components';
import { colorSelection, wrapSelection } from './commands';

export const SelectionWidget = () => {
  const ref = useRef<HTMLDivElement>(null);

  const bold = useEditorEventCallback((view) => {
    if (!view) return;
    wrapSelection('**')(view.state, view.dispatch);
    view.focus();
  });

  const italic = useEditorEventCallback((view) => {
    if (!view) return;
    wrapSelection('*')(view.state, view.dispatch);
    view.focus();
  });

  const center = useEditorEventCallback((view) => {
    if (!view) return;
    wrapSelection('|')(view.state, view.dispatch);
    view.focus();
  });

  const smol = useEditorEventCallback((view) => {
    if (!view) return;
    wrapSelection('((', '))')(view.state, view.dispatch);
    view.focus();
  });

  const big = useEditorEventCallback((view) => {
    if (!view) return;
    wrapSelection('^')(view.state, view.dispatch);
    view.focus();
  });

  const colorize = useEditorEventCallback((view, color: string) => {
    if (!view) return;
    colorSelection(color)(view.state, view.dispatch);
    view.focus();
  });

  useEditorEventListener('blur', (view, ev) => {
    if (!view || !ref.current) return;

    // Allow US to be focused, nothing else
    if (
      ev.relatedTarget instanceof Node &&
      ref.current.contains(ev.relatedTarget)
    ) {
      return;
    }

    ref.current.style.display = 'none';
    setShowColorPicker(false);
  });

  useEditorEffect((view) => {
    if (!view || !ref.current) return;

    if (view.state.selection.empty) {
      ref.current.style.display = 'none';
      setShowColorPicker(false);
      return;
    }

    const viewClientRect = view.dom.getBoundingClientRect();
    const coords = view.coordsAtPos(view.state.selection.anchor);

    ref.current.style.display = '';
    ref.current.style.top = `${coords.top - viewClientRect.top - 26}px`;
    ref.current.style.left = `${coords.left - viewClientRect.left - 4}px`;
  });

  // Color picking
  const [showColorPicker, setShowColorPicker] = useState(false);
  const [color, setColor] = useState(hexToHsva('000000'));

  return (
    <div ref={ref} className="APMRT__Tooltip">
      {showColorPicker ? (
        <div
          style={{
            position: 'absolute',
            bottom: '0rem',
          }}
        >
          <MinimalColorPicker
            color={color}
            setColor={setColor}
            defaultColor="#ffffff"
            onConfirm={() => colorize(hsvaToHex(color))}
          />
        </div>
      ) : null}
      <Stack>
        <Stack.Item>
          <Button onClick={() => bold()}>B</Button>
        </Stack.Item>
        <Stack.Item>
          <Button onClick={() => italic()}>I</Button>
        </Stack.Item>
        <Stack.Item>
          <Button onClick={() => center()}>C</Button>
        </Stack.Item>
        <Stack.Item>
          <Button onClick={() => smol()}>
            <span style={{ fontSize: '0.8rem' }}>s</span>
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Button onClick={() => big()}>
            <span style={{ fontSize: '1.2rem' }}>H</span>
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Button
            icon="eyedropper"
            onClick={() => setShowColorPicker((v) => !v)}
          />
        </Stack.Item>
      </Stack>
    </div>
  );
};

import { Hue, SaturationValue } from 'tgui/interfaces/ColorPickerModal/Color';

type MinimalColorPickerProps = {
  color: HsvaColor;
  setColor: React.Dispatch<React.SetStateAction<HsvaColor>>;
  defaultColor: string;
  onConfirm: () => void;
};

const MinimalColorPicker = (props: MinimalColorPickerProps) => {
  const { color, setColor, defaultColor, onConfirm } = props;

  const handleChange = useCallback(
    (params: Partial<HsvaColor>) => {
      setColor((current) => ({ ...current, ...params }));
    },
    [setColor],
  );

  const hexColor = hsvaToHex(color);

  return (
    <div className="react-colorful" style={{ marginBottom: '2rem' }}>
      <SaturationValue hsva={color} onChange={handleChange} />
      <Hue
        hue={color.h}
        onChange={handleChange}
        className="react-colorful__last-control"
      />
      <div style={{ position: 'absolute', left: '100%', bottom: '0' }}>
        <Button onClick={onConfirm} icon="check" />
      </div>
    </div>
  );
};
