import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Button, Input, Section } from 'tgui-core/components';
import { createSearch, decodeHtmlEntities } from 'tgui-core/string';

import { InputButtons } from './common/InputButtons';
import { Prompt, PromptMessage, promptMessageHeight } from './common/Prompt';

const WINDOW_WIDTH = 425;

type Data = {
  items: string[];
  message: string;
  title: string;
  timeout: number;
  min_checked: number;
  max_checked: number;
};

/** Renders a list of checkboxes per items for input. */
export const CheckboxInput = () => {
  const { data } = useBackend<Data>();
  const {
    items = [],
    min_checked,
    max_checked,
    message,
    timeout,
    title,
  } = data;

  const [selections, setSelections] = useState<string[]>([]);

  const [searchQuery, setSearchQuery] = useState('');
  const search = createSearch(searchQuery, (item: string) => item);
  const toDisplay = items.filter(search);

  const selectItem = (name: string) => {
    const newSelections = selections.includes(name)
      ? selections.filter((item) => item !== name)
      : [...selections, name];

    setSelections(newSelections);
  };

  return (
    <Prompt
      title={title}
      width={WINDOW_WIDTH}
      height={280 + promptMessageHeight(message, WINDOW_WIDTH)}
      timeout={timeout}
    >
      <PromptMessage>
        {decodeHtmlEntities(message)}
        {min_checked > 0 && ` (Min: ${min_checked})`}
        {max_checked < 50 && ` (Max: ${max_checked})`}
      </PromptMessage>
      <div className="Prompt__Fill Prompt__List">
        <Section fill scrollable>
          <div className="Parchment__Pick">
            {toDisplay.map((item, index) => {
              const checked = selections.includes(item);
              return (
                <Button.Checkbox
                  key={index}
                  color="default"
                  checked={checked}
                  selected={checked}
                  disabled={selections.length >= max_checked && !checked}
                  fluid
                  onClick={() => selectItem(item)}
                >
                  {item}
                </Button.Checkbox>
              );
            })}
          </div>
        </Section>
      </div>
      <div className="Prompt__Search">
        <Input
          fluid
          placeholder="Search..."
          value={searchQuery}
          onChange={setSearchQuery}
        />
      </div>
      <div className="Prompt__Foot">
        <InputButtons input={selections} />
      </div>
    </Prompt>
  );
};
