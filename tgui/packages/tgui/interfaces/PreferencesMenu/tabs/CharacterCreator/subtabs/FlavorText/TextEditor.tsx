import { atomWithTguiStorage } from 'common/storage';
import { atom, useAtom, useAtomValue } from 'jotai';
import { unwrap } from 'jotai/utils';
import { LabeledListLikeTooltip } from 'pm/components';
import type { AllPagesData } from 'pm/tabs/CharacterCreator/data';
import { type ReactNode, useEffect, useState } from 'react';
import { useBackendStrict, useSharedState } from 'tgui/backend';
import { APMarkdownRichTextInput } from 'tgui/components';
import { gameDataAtom } from 'tgui/events/store';
import { Box, Button } from 'tgui-core/components';

type Drafts = Record<string, string>;

const persistedEditsAtom = atomWithTguiStorage<Drafts>(
  'pm-persisted-edits',
  {},
);
const unwrappedPersistedEditsAtom = unwrap(persistedEditsAtom);
const draftsAtom = atom<Drafts>({});

export const useDrafts = () => {
  const { data } = useBackendStrict<AllPagesData>();
  const { loaded_slot } = data;
  const [persisted, setPersisted] = useAtom(unwrappedPersistedEditsAtom);
  const [drafts, setDrafts] = useAtom(draftsAtom);

  const getDraft = (id: string, value: string) => {
    const key = `${id}-${loaded_slot}`;
    return drafts[key] ?? persisted?.[key] ?? value;
  };

  const setDraft = (id: string, draft: string) => {
    const key = `${id}-${loaded_slot}`;
    setDrafts((current) => ({ ...current, [key]: draft }));
    setPersisted(async (current) => ({ ...(await current), [key]: draft }));
  };

  return { getDraft, setDraft, loaded_slot };
};

export const isEdited = (draft: string, value: string) =>
  draft.trim() !== value.trim();

export type TextEditorProps = {
  name: string;
  explicit?: boolean;
  warning: string;
  sharedStatePreview: string;
  onSave: (val: string) => void;
  maxLength?: number;
  requiredLength?: number;
  value: string;
  preview: TrustedHTML | null;
  controls?: ReactNode;
};

export const TextEditor = (props: TextEditorProps) => {
  const {
    name,
    warning,
    sharedStatePreview,
    maxLength,
    requiredLength,
    value,
    preview,
    controls,
  } = props;

  const [showPreview, setShowPreview] = useSharedState(
    sharedStatePreview,
    false,
  );
  const { getDraft, setDraft, loaded_slot } = useDrafts();
  const draft = getDraft(sharedStatePreview, value);
  const unsaved = isEdited(draft, value);
  const tooShort = !!requiredLength && draft.length < requiredLength;

  const gameData = useAtomValue(gameDataAtom);
  const [reloading, setReloading] = useState(false);

  useEffect(() => {
    setReloading(false);
  }, [gameData]);

  const onSave = () => {
    if (reloading) {
      return;
    }
    setReloading(true);
    props.onSave(draft);
  };

  return (
    <Box className="PreferencesMenu__TextEditor">
      <Box className="PreferencesMenu__TextEditor__Header">
        <Box className="PreferencesMenu__TextEditor__Title">
          <LabeledListLikeTooltip
            tooltip={<Box style={{ whiteSpace: 'pre-line' }}>{warning}</Box>}
          >
            {name}
          </LabeledListLikeTooltip>{' '}
          {unsaved ? (
            <Box inline color="bad">
              (Edited!)
            </Box>
          ) : null}{' '}
          {tooShort ? (
            <Box inline color="bad">
              (Too Short! {draft.length}/{requiredLength})
            </Box>
          ) : null}
        </Box>
        {controls}
        <Button.Checkbox
          checked={showPreview}
          selected={showPreview}
          tooltip="Note: Previews only update on submit as BYOND must parse your text."
          onClick={() => setShowPreview(!showPreview)}
        >
          Preview
        </Button.Checkbox>
        <Button.Confirm
          confirmIcon="triangle-exclamation"
          confirmContent="Discard?"
          disabled={!unsaved}
          icon="rotate-left"
          tooltip="Reload editors from current game state."
          onClick={() => setDraft(sharedStatePreview, value)}
        >
          Undo
        </Button.Confirm>
        <Button
          disabled={!unsaved || reloading}
          icon={reloading ? 'rotate' : 'check'}
          iconSpin={reloading}
          onClick={onSave}
        >
          Submit
        </Button>
      </Box>
      <APMarkdownRichTextInput
        key={`${sharedStatePreview}-${loaded_slot}`}
        maxLength={maxLength}
        placeholder={warning}
        value={draft}
        className={unsaved ? 'PreferencesMenu__TextEditor__Unsaved' : undefined}
        onChange={(val) => setDraft(sharedStatePreview, val)}
      />
      {showPreview ? (
        <Box
          preserveWhitespace
          className="PreferencesMenu__TextEditor__Preview"
        >
          {preview ? (
            <div
              // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
              dangerouslySetInnerHTML={{
                __html: `<span className='Chat'>${preview}</span>`,
              }}
            />
          ) : (
            <Box italic color="label">
              Nothing to preview
            </Box>
          )}
        </Box>
      ) : null}
    </Box>
  );
};
