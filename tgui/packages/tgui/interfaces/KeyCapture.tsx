import { useEffect, useRef } from 'react';
import { globalEvents } from 'tgui-core/events';
import { KEY_ESCAPE } from 'tgui-core/keycodes';

import { useBackend } from '../backend';
import { focusWindow } from '../focus';
import { Window } from '../layouts';
import { INK_SOFT, ParchmentPage } from './common/parchment';

type Data = {
  name: string;
  description: string | null;
};

const NUMPAD_NAMES: Record<number, string> = {
  106: 'Multiply',
  107: 'Add',
  109: 'Subtract',
  110: 'Decimal',
  111: 'Divide',
};

const UNSHIFTED: Record<number, string> = {
  186: ';',
  187: '=',
  188: ',',
  189: '-',
  190: '.',
  191: '/',
  192: '`',
  219: '[',
  220: '\\',
  221: ']',
  222: "'",
};

const readKey = (event: KeyboardEvent) => {
  const { keyCode, shiftKey } = event;
  let key = NUMPAD_NAMES[keyCode] || event.key;
  if (shiftKey && keyCode >= 48 && keyCode <= 90) {
    key = String.fromCharCode(keyCode);
  } else if (shiftKey) {
    key = UNSHIFTED[keyCode] || key;
  }
  return {
    key,
    clear_key: keyCode === KEY_ESCAPE,
    alt: event.altKey,
    ctrl: event.ctrlKey,
    shift: shiftKey,
    numpad: keyCode >= 96 && keyCode <= 105,
  };
};

export const KeyCapture = () => {
  const { act, data } = useBackend<Data>();
  const { name, description } = data;
  const captured = useRef(false);

  useEffect(() => {
    const swallow = (event: KeyboardEvent) => {
      event.preventDefault();
      event.stopImmediatePropagation();
    };
    const capture = (event: KeyboardEvent) => {
      swallow(event);
      if (captured.current) {
        return;
      }
      captured.current = true;
      act('capture', readKey(event));
    };

    window.addEventListener('keydown', swallow, true);
    window.addEventListener('keyup', capture, true);
    globalEvents.on('window-geometry-finished', focusWindow);
    return () => {
      window.removeEventListener('keydown', swallow, true);
      window.removeEventListener('keyup', capture, true);
      globalEvents.off('window-geometry-finished', focusWindow);
    };
  }, []);

  return (
    <Window title="Keybindings" theme="parchment" width={350} height={270}>
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '10px' }}>
          <div
            className="Parchment__Sheet Parchment__Sheet--fill Parchment__Card"
            style={{ display: 'flex', flexDirection: 'column', margin: 0 }}
          >
            <div className="Parchment__Header">Keybinding: {name}</div>
            <div
              style={{
                flex: '1 1 0',
                minHeight: 0,
                overflowY: 'auto',
                color: INK_SOFT,
              }}
            >
              {description}
            </div>
            <b style={{ marginTop: '8px', textAlign: 'center' }}>
              Press any key to change
              <br />
              Press ESC to clear
            </b>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
