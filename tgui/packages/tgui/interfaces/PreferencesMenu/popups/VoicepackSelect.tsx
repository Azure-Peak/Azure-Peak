import { LabeledGridList, PrefPopup, PrefPopupGuard } from 'pm/components';
import {
  type ConstantData,
  type ConstantVoiceLine,
  useConstantPrefs,
} from 'pm/constant_data';
import { VOICE_PACK_DEFAULT } from 'pm/constants';
import { type PopupData, registerPopup, usePopupBackend } from 'pm/popups';
import { useEffect, useRef, useState } from 'react';
import { Box, Button, Section, Stack } from 'tgui-core/components';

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
    <Stack fill vertical p={2}>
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
          <Box className="PreferencesMenu__Grid PreferencesMenu__TwoColumn">
            {categories.map((category) => (
              <Section key={category} title={category}>
                <LabeledGridList>
                  {voice_lines
                    .filter((line) => line.category === category)
                    .map((line) => (
                      <VoiceLineRow
                        key={line.key}
                        line={line}
                        onReplace={() => onReplace(line)}
                      />
                    ))}
                </LabeledGridList>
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
  const { selected_lines, silent_defaults, available_sources } = data;

  const selected = selected_lines[line.key];
  const canReplace =
    getAvailableVariants(line, available_sources).length > 1 ||
    !!selected ||
    silent_defaults.includes(line.key);

  return (
    <LabeledGridList.Item label={line.name}>
      <Stack align="center">
        <Stack.Item grow minWidth={0}>
          {selected || <DefaultSourceName lineKey={line.key} />}
        </Stack.Item>
        <Stack.Item>
          <PlayLineButton
            lineKey={line.key}
            source={selected || VOICE_PACK_DEFAULT}
          />
        </Stack.Item>
        {canReplace && (
          <Stack.Item>
            <Button icon="right-left" onClick={onReplace}>
              Replace
            </Button>
          </Stack.Item>
        )}
      </Stack>
    </LabeledGridList.Item>
  );
};

const DefaultSourceName = (props: { lineKey: string }) => {
  const { lineKey } = props;
  const { data } = usePopupBackend<PopupVoicepackSelectData>();
  const { default_source, silent_defaults } = data;

  let details = default_source;
  if (silent_defaults.includes(lineKey)) {
    details = 'silent';
  }

  return (
    <Box inline color="label">
      {VOICE_PACK_DEFAULT}
      {details && `: ${details}`}
    </Box>
  );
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
  const { selected_lines, available_sources } = data;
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
        <Stack vertical p={2}>
          <Stack.Item>
            <Stack align="center">
              <Stack.Item grow>
                <DefaultSourceName lineKey={line.key} />
              </Stack.Item>
              <Stack.Item>
                <PlayLineButton
                  lineKey={line.key}
                  source={VOICE_PACK_DEFAULT}
                />
              </Stack.Item>
              <Stack.Item>
                <SelectLineButton
                  selected={!selected}
                  onClick={() => act('clear_voice_line', { key: line.key })}
                />
              </Stack.Item>
            </Stack>
          </Stack.Item>
          {variants.map(([source, ...sharedWith]) => (
            <Stack.Item key={source}>
              <Stack align="center">
                <Stack.Item grow minWidth={0}>
                  {source}
                  {sharedWith.length > 0 && (
                    <Box color="label" fontSize={0.9}>
                      Same in: {sharedWith.join(', ')}
                    </Box>
                  )}
                </Stack.Item>
                <Stack.Item>
                  <PlayLineButton lineKey={line.key} source={source} />
                </Stack.Item>
                <Stack.Item>
                  <SelectLineButton
                    selected={
                      selected === source || sharedWith.includes(selected)
                    }
                    onClick={() =>
                      act('set_voice_line', { key: line.key, source })
                    }
                  />
                </Stack.Item>
              </Stack>
            </Stack.Item>
          ))}
        </Stack>
      </div>
    </PrefPopup>
  );
};

const SelectLineButton = (props: {
  selected: boolean;
  onClick: () => void;
}) => {
  const { selected, onClick } = props;

  return (
    <Button
      icon={selected ? 'check' : undefined}
      selected={selected}
      onClick={onClick}
    >
      {selected ? 'Selected' : 'Select'}
    </Button>
  );
};
