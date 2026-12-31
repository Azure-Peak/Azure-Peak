import { atom, useAtom } from 'jotai';
import { useConstantPrefs } from 'pm/constant_data';
import { SubtabDescriptorsTextDescriptionsDownstream } from 'pm/downstream/tabs/CharacterCreator/subtabs/Descriptors';
import { NavButton, NavStrip } from 'pm/shell/NavButton';
import { useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Dropdown, Section, Stack } from 'tgui-core/components';
import type { DescriptorData } from '../data';
import { SECRET_TYPES, type SecretType } from './FlavorText/secretTypes';
import {
  isEdited,
  TextEditor,
  type TextEditorProps,
  useDrafts,
} from './FlavorText/TextEditor';

const SHORT_TEXT_LENGTH = 400;
const SECRETS = 'Secrets';

const selectedTextAtom = atom('Flavor Text');

const useTexts = (): TextEditorProps[] => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<DescriptorData>();
  const save = (type: string) => (value: string) =>
    act('save_markdown_text', { type, value });

  return [
    {
      name: 'Flavor Text',
      warning:
        "Flavortext should not include nonphysical nonsensory attributes such as backstory or the character's internal thoughts.",
      sharedStatePreview: 'preview_flavortext',
      maxLength: constantData?.MAX_NOTE_SIZE,
      requiredLength: constantData?.MINIMUM_FLAVOR_TEXT,
      value: data.flavortext || '',
      preview: data.flavortext_cached,
      onSave: save('flavortext'),
    },
    {
      name: 'OOC Notes',
      warning:
        'OOC notes should be used for roleplay hooks and general information about your character.',
      sharedStatePreview: 'preview_ooc_notes',
      maxLength: constantData?.MAX_NOTE_SIZE,
      requiredLength: constantData?.MINIMUM_OOC_NOTES,
      value: data.ooc_notes || '',
      preview: data.ooc_notes_cached,
      onSave: save('ooc_notes'),
    },
    {
      name: 'NSFW Flavor Text',
      warning:
        'NSFW Flavortext can be used for setting things like body descriptions and other physical details that may be conisdered explicit.',
      sharedStatePreview: 'preview_nsfwflavortext',
      maxLength: constantData?.MAX_NOTE_SIZE,
      value: data.nsfwflavortext || '',
      preview: data.nsfwflavortext_cached,
      onSave: save('nsfwflavortext'),
    },
    {
      name: 'ERP Preferences',
      warning:
        "Erotic Roleplay preferences. If you put 'anything goes' or 'no limits' here, do not be surprised if people take you up on it.",
      sharedStatePreview: 'preview_erpprefs',
      maxLength: constantData?.MAX_NOTE_SIZE,
      value: data.erpprefs || '',
      preview: data.erpprefs_cached,
      onSave: save('erpprefs'),
    },
    {
      name: 'Rumours',
      warning:
        `Rumours are things others might know, or think they know about you, they don't necessarily have to be precise, or even true. But remember that they can provide a hint to another player on how to interact with, or even think about your character. Avoid explicit bodily descriptions, though rumors like "sleeps around a lot" are fine.`,
      sharedStatePreview: 'preview_rumour',
      maxLength: SHORT_TEXT_LENGTH,
      value: data.rumour || '',
      preview: data.rumour_cached,
      onSave: save('rumour'),
    },
    {
      name: 'Noble Gossip',
      warning:
        `Gossip is rumours spread around, and known only in Noble circles, only other well-born individuals are aware of it. Gossip, similarly to standard rumours does not need to be precise or true, but remember that it can provide hints and avenues for other Nobles to interact with, and judge your Character. Avoid explicit bodily descriptions, though rumors like "sleeps around a lot" are fine.`,
      sharedStatePreview: 'preview_gossip',
      maxLength: SHORT_TEXT_LENGTH,
      value: data.noble_gossip || '',
      preview: data.noble_gossip_cached,
      onSave: save('noble_gossip'),
    },
  ];
};

export const SubtabFlavorText = () => {
  const { act, data } = useBackendStrict<DescriptorData>();
  const { secrets } = data;
  const texts = useTexts();
  const { getDraft } = useDrafts();
  const [selected, setSelected] = useAtom(selectedTextAtom);
  const current = texts.find((text) => text.name === selected);

  const secretsEdited = SECRET_TYPES.some(({ value }) => {
    const saved = secrets?.[value] || '';
    return isEdited(getDraft(`preview_secrets_${value}`, saved), saved);
  });

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding PreferencesMenu__FlavorText"
    >
      <Box className="PreferencesMenu__FlavorText__Main">
        <NavStrip>
          {texts.map((text) => (
            <NavButton
              key={text.name}
              variant="tab"
              selected={text.name === selected}
              {...getMark(
                getDraft(text.sharedStatePreview, text.value),
                text.value,
                text.requiredLength,
              )}
              onClick={() => setSelected(text.name)}
            >
              {text.name}
            </NavButton>
          ))}
          <NavButton
            variant="tab"
            selected={selected === SECRETS}
            mark={secretsEdited ? '*' : undefined}
            title={secretsEdited ? 'Edited!' : undefined}
            onClick={() => setSelected(SECRETS)}
          >
            {SECRETS}
          </NavButton>
        </NavStrip>
        {current ? (
          <TextEditor key={current.name} {...current} />
        ) : (
          <SecretsEditor />
        )}
        <Box className="PreferencesMenu__FlavorText__Footer">
          <Button icon="question" tooltip={<FormattingHelp />}>
            Formatting Help
          </Button>
          <Button onClick={() => act('rumour_preview')}>
            Preview Rumours, Noble Gossip & Secrets in chat
          </Button>
          <Button onClick={() => act('preview_examine')}>
            Preview Full Examine
          </Button>
        </Box>
      </Box>
      <Stack vertical>
        <SubtabDescriptorsTextDescriptionsDownstream />
      </Stack>
    </Section>
  );
};

const getMark = (draft: string, value: string, requiredLength = 0) => {
  if (isEdited(draft, value)) {
    return { mark: '*', title: 'Edited!' };
  }
  if (draft.length < requiredLength) {
    return { mark: '!', title: 'Too Short!' };
  }
  return {};
};

const SecretsEditor = () => {
  const { act, data } = useBackendStrict<DescriptorData>();
  const { secrets, secrets_cached } = data;
  const [secretType, setSecretType] = useState<SecretType>('assassin');
  const config =
    SECRET_TYPES.find((secret) => secret.value === secretType) ??
    SECRET_TYPES[0];

  return (
    <TextEditor
      key={secretType}
      name={SECRETS}
      warning={`A misdeed, bargain, shame, or surreptitious plan that only an antagonist may know about and use as a reason to judge or seek out your character. Unlike Rumours and Gossip, Secrets are a truth that an antagonist had learned about your character from their own sources such as "I bargained with the fey for the power to remake my family."`}
      controls={
        <>
          <Box color="label">Antagonist:</Box>
          <Dropdown
            width="180px"
            displayText={config.displayText}
            options={SECRET_TYPES.map((secret) => ({
              displayText: secret.displayText,
              value: secret.value,
            }))}
            selected={secretType}
            onSelected={(val) => setSecretType(val as SecretType)}
          />
        </>
      }
      afterWarning={<Box mt={0.5} minHeight="2.7em">{config.helpText}</Box>}
      sharedStatePreview={`preview_secrets_${secretType}`}
      maxLength={SHORT_TEXT_LENGTH}
      value={secrets?.[secretType] || ''}
      preview={secrets_cached?.[secretType] ?? null}
      onSave={(value) =>
        act('save_markdown_text', {
          type: 'save_secret',
          secret_type: secretType,
          value,
        })
      }
    />
  );
};

const FormattingHelp = () => {
  return (
    <Box>
      You can use backslash (\\) to escape special characters.
      <br /># text : Defines a header.
      <br />
      Ctrl-T: |text| : Centers the text.
      <br />
      Ctrl-B: **text** : Makes the text <b>bold</b>.<br />
      Ctrl-I: *text* : Makes the text <i>italic</i>.<br />
      Ctrl-6: ^text^ : Increases the{' '}
      <Box inline fontSize={1.2}>
        size
      </Box>{' '}
      of the text.
      <br />
      ((text)) : Decreases the{' '}
      <Box inline fontSize={0.8}>
        size
      </Box>{' '}
      of the text.
      <br />* item : An unordered list item.
      <br />
      --- : Adds a horizontal rule.
      <br />
      -=FFFFFFtext=- : Adds a specific{' '}
      <Box inline textColor="#FFF">
        colour
      </Box>{' '}
      to text.
    </Box>
  );
};
