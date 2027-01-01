import { LoadingScreen } from 'interfaces/common/LoadingScreen';
import { LabeledListLikeTooltip } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import type { KeyBind, KeybindsPageData } from 'pm/data';
import { useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Input, Section } from 'tgui-core/components';

export const KeyBinds = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<KeybindsPageData>();
  const { keybindings } = data;
  const [search, setSearch] = useState('');

  if (!constantData) {
    return (
      <Section fill scrollable>
        <LoadingScreen />
      </Section>
    );
  }

  const query = search.trim().toLowerCase();
  const shown = keybindings.filter((kb) =>
    [kb.full_name, ...(kb.user_binds ?? [])].some((text) =>
      text.toLowerCase().includes(query),
    ),
  );

  return (
    <Box className="PreferencesMenu__Page">
      <Section
        fill
        scrollable
        className="PreferencesMenu__Panel"
        title="Keybinds (Auto-Saves on Change)"
        buttons={
          <>
            <Input
              className="PreferencesMenu__Keybinds__Search"
              width="200px"
              placeholder="Search..."
              value={search}
              onChange={setSearch}
            />
            <Button.Confirm
              color="bad"
              width="9em"
              textAlign="center"
              onClick={() => act('keybindings_reset')}
            >
              Reset to default
            </Button.Confirm>
          </>
        }
      >
        <Box className="PreferencesMenu__Keybinds">
          {shown.map((kb) => (
            <KeybindRow
              key={kb.name}
              kb={kb}
              slots={constantData.MAX_KEYS_PER_KEYBIND}
            />
          ))}
        </Box>
      </Section>
    </Box>
  );
};

const KeybindRow = (props: { kb: KeyBind; slots: number }) => {
  const { kb, slots } = props;
  const { act } = useBackendStrict();
  const binds = kb.user_binds ?? [];
  const defaults = kb.default_keys ?? [];
  const changed =
    binds.length !== defaults.length ||
    binds.some((key) => !defaults.includes(key));

  const capture = (old_key?: string) =>
    act('keybindings_capture', { keybinding: kb.name, old_key });

  return (
    <Box
      className="PreferencesMenu__Keybinds__Row"
      style={{
        gridTemplateColumns: `minmax(0, 1fr) repeat(${slots}, 82px)`,
      }}
    >
      <div
        className="PreferencesMenu__Keybinds__Name"
        data-hint-clipped={changed ? undefined : kb.full_name}
      >
        {changed ? (
          <LabeledListLikeTooltip
            tooltip={`Default: ${defaults.join(', ') || 'Unbound'}`}
          >
            {kb.full_name}
          </LabeledListLikeTooltip>
        ) : (
          kb.full_name
        )}
      </div>
      {Array.from({ length: slots }, (_, i) => {
        if (i < binds.length) {
          return (
            <Button
              key={i}
              fluid
              ellipsis
              tooltip={binds[i]}
              onClick={() => capture(binds[i])}
            >
              {binds[i]}
            </Button>
          );
        }
        if (i === 0) {
          return (
            <Button
              key={i}
              fluid
              color="transparent"
              onClick={() => capture('Unbound')}
            >
              Unbound
            </Button>
          );
        }
        if (i === binds.length) {
          return (
            <Button
              key={i}
              color="transparent"
              icon="plus"
              tooltip="Add Secondary"
              onClick={() => capture()}
            />
          );
        }
        return <span key={i} />;
      })}
    </Box>
  );
};
