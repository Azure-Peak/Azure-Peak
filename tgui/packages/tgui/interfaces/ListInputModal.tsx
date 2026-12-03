import { useEffect, useRef, useState } from 'react';
import { useBackend } from 'tgui/backend';
import { focusWindow } from 'tgui/focus';
import { Window } from 'tgui/layouts';
import {
  Autofocus,
  Button,
  Input,
  Section,
  Stack,
} from 'tgui-core/components';
import { globalEvents } from 'tgui-core/events';
import { KEY } from 'tgui-core/keys';

import { InputButtons } from './common/InputButtons';
import { Loader } from './common/Loader';

type ListInputData = {
  init_value: string;
  items: string[];
  descriptions?: Record<string, string>;
  large_buttons: boolean;
  message: string;
  required: boolean;
  timeout: number;
  title: string;
};

const TYPEAHEAD_RESET_MS = 1000;

export const ListInputModal = () => {
  const { act, data } = useBackend<ListInputData>();
  const {
    items = [],
    descriptions,
    message = '',
    required,
    init_value,
    large_buttons,
    timeout,
    title,
  } = data;
  const [selected, setSelected] = useState(items.indexOf(init_value));
  const [searchQuery, setSearchQuery] = useState('');
  const typeahead = useRef({ buffer: '', time: 0 });
  const searchInput = useRef<HTMLInputElement>(null);

  useEffect(() => {
    globalEvents.on('window-geometry-finished', focusWindow);
    return () => globalEvents.off('window-geometry-finished', focusWindow);
  }, []);

  useEffect(() => {
    const timer = setTimeout(() => {
      if (document.activeElement instanceof HTMLInputElement) {
        return;
      }
      document.getElementById(selected.toString())?.focus();
    }, 1);
    return () => clearTimeout(timer);
  }, [selected]);
  // User presses up or down on keyboard
  // Simulates clicking an item

  const onArrowKey = (key: KEY) => {
    const len = filteredItems.length - 1;
    if (key === KEY.Down) {
      if (selected === null || selected === len) {
        setSelected(0);
        document!.getElementById('0')?.scrollIntoView();
      } else {
        setSelected(selected + 1);
        document!.getElementById((selected + 1).toString())?.scrollIntoView();
      }
    } else if (key === KEY.Up) {
      if (selected === null || selected === 0) {
        setSelected(len);
        document!.getElementById(len.toString())?.scrollIntoView();
      } else {
        setSelected(selected - 1);
        document!.getElementById((selected - 1).toString())?.scrollIntoView();
      }
    }
  };
  // User selects an item with mouse
  const onClick = (index: number) => {
    if (index === selected) {
      return;
    }
    setSelected(index);
  };

  const typeaheadActive = () =>
    Date.now() - typeahead.current.time <= TYPEAHEAD_RESET_MS;

  const onLetterSearch = (key: string) => {
    const char = key.toLowerCase();
    const state = typeahead.current;
    state.buffer = typeaheadActive() ? state.buffer + char : char;
    state.time = Date.now();
    const cycling = [...state.buffer].every((c) => c === char);
    if (cycling || !jumpToPrefix(state.buffer, Math.max(selected, 0))) {
      state.buffer = char;
      jumpToPrefix(char, selected + 1);
    }
  };

  const jumpToPrefix = (prefix: string, start: number) => {
    const len = filteredItems.length;
    for (let offset = 0; offset < len; offset++) {
      const index = (start + offset) % len;
      if (filteredItems[index]?.toLowerCase().startsWith(prefix)) {
        setSelected(index);
        document!.getElementById(index.toString())?.scrollIntoView();
        return true;
      }
    }
    return false;
  };
  // User types into search bar
  const onSearch = (query: string) => {
    if (query === searchQuery) {
      return;
    }
    setSearchQuery(query);
    setSelected(0);
    document!.getElementById('0')?.scrollIntoView();
  };
  const filteredItems = items.filter((item) =>
    item?.toLowerCase().includes(searchQuery.toLowerCase()),
  );
  // Dynamically changes the window height based on the message.
  const windowHeight =
    340 + Math.ceil(message.length / 3) + (large_buttons ? 5 : 0);

  function handleKeyDown<T>(event: React.KeyboardEvent<T>) {
    const key = event.key;
    if (event.ctrlKey && key.toLowerCase() === 'f') {
      event.preventDefault();
      searchInput.current?.focus();
      searchInput.current?.select();
      return;
    }
    if (key === KEY.Down || key === KEY.Up) {
      event.preventDefault();
      onArrowKey(key);
    }
    if (key === KEY.Enter) {
      event.preventDefault();
      act('submit', { entry: filteredItems[selected] });
    }
    const printable =
      key.length === 1 && !event.ctrlKey && !event.altKey && !event.metaKey;
    if (
      !(event.target instanceof HTMLInputElement) &&
      printable &&
      (key !== KEY.Space || typeaheadActive())
    ) {
      event.preventDefault();
      onLetterSearch(key);
    }
    if (key === KEY.Escape && !required) {
      event.preventDefault();
      act('cancel');
    }
  }

  return (
    <Window
      title={title}
      width={400}
      height={windowHeight}
      canClose={!required}
    >
      {timeout && <Loader value={timeout} />}
      <Window.Content
        onKeyDown={(event) => {
          handleKeyDown(event);
        }}
      >
        <Section
          buttons={
            <Button
              compact
              color="transparent"
              icon="question-circle"
              tooltip="Type to jump to an item. Repeat a letter to cycle. Press Ctrl+F or click the search bar to filter."
              tooltipPosition="left"
            />
          }
          className="ListInput__Section"
          fill
          title={message}
        >
          <Stack fill vertical>
            <Stack.Item grow>
              <ListDisplay
                descriptions={descriptions}
                filteredItems={filteredItems}
                onClick={onClick}
                selected={selected}
              />
            </Stack.Item>
            <Input
              fluid
              expensive
              onEnter={() => {
                act('submit', { entry: filteredItems[selected] });
              }}
              onChange={onSearch}
              placeholder="Search... (Ctrl+F)"
              ref={searchInput}
              value={searchQuery}
            />
            <Stack.Item>
              <InputButtons
                input={filteredItems[selected]}
                hide_cancel={required}
              />
            </Stack.Item>
          </Stack>
        </Section>
      </Window.Content>
    </Window>
  );
};

type ListDisplayProps = Pick<ListInputData, 'descriptions'> & {
  filteredItems: string[];
  onClick: (idx: number) => void;
  selected: number;
};
/**
 * Displays the list of selectable items.
 * If a search query is provided, filters the items.
 */
const ListDisplay = (props: ListDisplayProps) => {
  const { act } = useBackend<ListInputData>();
  const { descriptions, filteredItems, onClick, selected } = props;

  return (
    <Section fill scrollable>
      <Autofocus />
      {filteredItems.map((item, index) => {
        const tooltip = descriptions?.[item] || null;
        return (
          <Button
            className="candystripe"
            color="transparent"
            fluid
            id={`${index}`}
            key={index}
            onClick={() => onClick(index)}
            onDoubleClick={(event) => {
              event.preventDefault();
              act('submit', { entry: filteredItems[selected] });
            }}
            selected={index === selected}
            style={{
              animation: 'none',
              transition: 'none',
            }}
            tooltip={tooltip}
            tooltipPosition="bottom"
          >
            {item.replace(/^\w/, (c) => c.toUpperCase())}
          </Button>
        );
      })}
    </Section>
  );
};
