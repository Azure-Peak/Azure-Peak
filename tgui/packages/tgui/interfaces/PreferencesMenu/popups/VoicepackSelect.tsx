import { PrefPopup, PrefPopupGuard, PrefRow } from 'pm/components';
import {
  type ConstantData,
  type ConstantVoiceLine,
  useConstantPrefs,
} from 'pm/constant_data';
import { VOICE_PACK_DEFAULT } from 'pm/constants';
import { type PopupData, registerPopup, usePopupBackend } from 'pm/popups';
import { useEffect, useRef, useState } from 'react';
import { Box, Button, Icon, Section, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

export type PopupVoicepackSelectData = {
  selected_lines: Record<string, string>;
  default_source: string | null;
  silent_defaults: string[];
  available_sources: string[];
} & PopupData;

const PopupVoicepackSelect = () => {
  const [constantData] = useConstantPrefs();
  const { data } = usePopupBackend<PopupVoicepackSelectData>();
  const { popup_data_ready } = data;
  const [replacedLine, setReplacedLine] = useState<ConstantVoiceLine | null>(
    null,
  );

  return (
    <>
      <PrefPopupGuard
        title="Voicepack Select"
        disableScroll
        loadingScreenText="Voice Lines Loading..."
        width="90vw"
        height="80vh"
        dependencies={[popup_data_ready, constantData]}
      >
        <PopupVoicepackSelectInner
          constantData={constantData!}
          onReplace={setReplacedLine}
        />
      </PrefPopupGuard>
      {!!popup_data_ready && replacedLine && (
        <VoiceLinePicker
          line={replacedLine}
          onClose={() => setReplacedLine(null)}
        />
      )}
    </>
  );
};

declare module 'pm/popups' {
  interface PopupRegistry {
    VoicepackSelect: 'voicepack_select';
  }
}
registerPopup('VoicepackSelect', 'voicepack_select', PopupVoicepackSelect);

const getAvailableVariants = (
  line: ConstantVoiceLine,
  availableSources: string[],
) =>
  line.variants
    .map((sources) =>
      sources.filter((source) => availableSources.includes(source)),
    )
    .filter((sources) => sources.length > 0);

const PopupVoicepackSelectInner = (props: {
  constantData: ConstantData;
  onReplace: (line: ConstantVoiceLine) => void;
}) => {
  const { constantData, onReplace } = props;
  const { voice_lines } = constantData;
  const { act } = usePopupBackend<PopupVoicepackSelectData>();
  const categories = [...new Set(voice_lines.map((line) => line.category))];

  return (
    <Stack fill vertical p={1}>
      <Stack.Item>
        <Stack align="center">
          <Stack.Item grow>
            Lines set to {VOICE_PACK_DEFAULT} follow your voice type, race and
            class.
          </Stack.Item>
          <Stack.Item>
            <Button
              icon="floppy-disk"
              tooltip="Saves your whole character, same as the Save button outside of this menu."
              onClick={() => act('save')}
            >
              Save
            </Button>
          </Stack.Item>
          <Stack.Item>
            <Button.Confirm
              width="160px"
              textAlign="center"
              icon="rotate-left"
              confirmIcon="exclamation-triangle"
              confirmContent="Reset all lines?"
              onClick={() => act('reset_voice_lines')}
            >
              Reset to Default
            </Button.Confirm>
          </Stack.Item>
        </Stack>
      </Stack.Item>
      <Stack.Item grow minHeight={0}>
        <Section fill scrollable>
          <Box className="PreferencesMenu__VoiceLines">
            {categories.map((category) => (
              <Section key={category} title={category}>
                {voice_lines
                  .filter((line) => line.category === category)
                  .map((line) => (
                    <VoiceLineRow
                      key={line.key}
                      line={line}
                      onReplace={() => onReplace(line)}
                    />
                  ))}
              </Section>
            ))}
          </Box>
        </Section>
      </Stack.Item>
    </Stack>
  );
};

const VoiceLineRow = (props: {
  line: ConstantVoiceLine;
  onReplace: () => void;
}) => {
  const { line, onReplace } = props;
  const { data } = usePopupBackend<PopupVoicepackSelectData>();
  const { selected_lines, default_source, silent_defaults, available_sources } =
    data;

  const selected = selected_lines[line.key];
  const canReplace =
    getAvailableVariants(line, available_sources).length > 1 ||
    !!selected ||
    silent_defaults.includes(line.key);

  const value =
    selected || getDefaultName(line.key, default_source, silent_defaults);
  const play = (
    <PlayLineButton
      lineKey={line.key}
      source={selected || VOICE_PACK_DEFAULT}
    />
  );

  return canReplace ? (
    <PrefRow.Pick
      label={line.name}
      value={value}
      onClick={onReplace}
      extra={play}
    />
  ) : (
    <PrefRow label={line.name} extra={play}>
      <span className="PreferencesMenu__VoiceLines__Fixed">{value}</span>
    </PrefRow>
  );
};

const getDefaultName = (
  lineKey: string,
  defaultSource: string | null,
  silentDefaults: string[],
) => {
  const details = silentDefaults.includes(lineKey) ? 'silent' : defaultSource;
  return details ? `${VOICE_PACK_DEFAULT}: ${details}` : VOICE_PACK_DEFAULT;
};

const PlayLineButton = (props: { lineKey: string; source: string }) => {
  const { lineKey, source } = props;
  const { act, data } = usePopupBackend<PopupVoicepackSelectData>();
  const { silent_defaults } = data;

  return (
    <Button
      icon="volume-up"
      tooltip="Play"
      disabled={
        source === VOICE_PACK_DEFAULT && silent_defaults.includes(lineKey)
      }
      onClick={() => act('preview_voice_line', { key: lineKey, source })}
    />
  );
};

const VoiceLinePicker = (props: {
  line: ConstantVoiceLine;
  onClose: () => void;
}) => {
  const { line, onClose } = props;
  const { act, data } = usePopupBackend<PopupVoicepackSelectData>();
  const { selected_lines, default_source, silent_defaults, available_sources } =
    data;
  const selected = selected_lines[line.key];
  const variants = getAvailableVariants(line, available_sources);
  const focusRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    focusRef.current?.focus();
  }, []);

  return (
    <PrefPopup
      title={`Replacing: ${line.name}`}
      width="60vw"
      height="60vh"
      onClose={onClose}
    >
      <div ref={focusRef} tabIndex={-1} style={{ outline: 'none' }}>
        <Box p={1} className="PreferencesMenu__Bonus__List">
          <VoiceLineOption
            lineKey={line.key}
            source={VOICE_PACK_DEFAULT}
            name={getDefaultName(line.key, default_source, silent_defaults)}
            selected={!selected}
            onSelect={() => act('clear_voice_line', { key: line.key })}
          />
          {variants.map(([source, ...sharedWith]) => (
            <VoiceLineOption
              key={source}
              lineKey={line.key}
              source={source}
              name={source}
              sharedWith={sharedWith}
              selected={selected === source || sharedWith.includes(selected)}
              onSelect={() => act('set_voice_line', { key: line.key, source })}
            />
          ))}
        </Box>
      </div>
    </PrefPopup>
  );
};

const VoiceLineOption = (props: {
  lineKey: string;
  source: string;
  name: string;
  sharedWith?: string[];
  selected: boolean;
  onSelect: () => void;
}) => {
  const { lineKey, source, name, sharedWith, selected, onSelect } = props;

  return (
    <Box className="PreferencesMenu__VoiceLines__Option">
      <button
        type="button"
        aria-pressed={selected}
        className={classes([
          'PreferencesMenu__Bonus__Option',
          selected && 'PreferencesMenu__Bonus__Option--picked',
        ])}
        onClick={onSelect}
      >
        <Icon name={selected ? 'check-square' : 'square-o'} />
        <span>{name}</span>
        {sharedWith?.length ? (
          <span>Same in: {sharedWith.join(', ')}</span>
        ) : null}
      </button>
      <PlayLineButton lineKey={lineKey} source={source} />
    </Box>
  );
};
