import { atom, useAtom } from 'jotai';
import { LabeledListLikeTooltip, PrefRow } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import { NavButton, NavStrip } from 'pm/shell/NavButton';
import { useBackendStrict } from 'tgui/backend';
import { LoadingScreen } from 'tgui/interfaces/common/LoadingScreen';
import { Box, Button, Section } from 'tgui-core/components';
import type { FamiliarData, FamiliarState } from '../data';
import {
  isEdited,
  TextEditor,
  type TextEditorProps,
  useDrafts,
} from './FlavorText/TextEditor';

const MAX_LINK_LENGTH = 2048;
const MAX_NAME_LENGTH = 42;

const PLANE_COLORS: Record<string, string> = {
  fae: '#81c784',
  infernal: '#ef5350',
  elemental: '#d4a04a',
  void: '#ab47bc',
};

const selectedTextAtom = atom('Flavortext');

export const SubtabFamiliar = () => {
  const { data } = useBackendStrict<FamiliarData>();
  const [constantData] = useConstantPrefs();
  const { familiar } = data;

  if (!familiar || !constantData) {
    return (
      <Section fill>
        <LoadingScreen />
      </Section>
    );
  }

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding PreferencesMenu__FlavorText"
    >
      <Box className="PreferencesMenu__FlavorText__Main">
        <Box className="PreferencesMenu__Familiar__Planes">
          <PlaneTabs familiar={familiar} />
        </Box>
        <Box className="PreferencesMenu__Familiar__Cards">
          <FamiliarCard key={familiar.plane} familiar={familiar} />
          <ExamineCard key={`examine_${familiar.plane}`} familiar={familiar} />
        </Box>
        <FamiliarTexts familiar={familiar} />
      </Box>
    </Section>
  );
};

type FamiliarProps = { familiar: FamiliarState };

const PlaneTabs = (props: FamiliarProps) => {
  const { plane, named } = props.familiar;
  const { act } = useBackendStrict();
  const [constantData] = useConstantPrefs();

  return (
    <NavStrip>
      {constantData?.familiar_planes.map(({ id, name }) => (
        <NavButton
          key={id}
          variant="tab"
          selected={id === plane}
          accent={PLANE_COLORS[id]}
          mark={named[id] ? undefined : '!'}
          title={named[id] ? undefined : 'No name set'}
          onClick={() => act('familiar_plane', { plane: id })}
        >
          {name}
        </NavButton>
      ))}
    </NavStrip>
  );
};

const FamiliarCard = (props: FamiliarProps) => {
  const { plane, name, pronouns, voice_color, type } = props.familiar;
  const { act } = useBackendStrict();
  const [constantData] = useConstantPrefs();
  const types =
    constantData?.familiar_planes.find(({ id }) => id === plane)?.types ?? [];
  const lore = types.find((entry) => entry.name === type)?.lore;

  return (
    <Section
      title={
        <LabeledListLikeTooltip
          tooltip={
            <>
              <Box>
                You can set preferences for all four familar types here: which
                set is used depends on which type of summons you respond to.
                Setting prefs for some types and not others will prevent you
                from being summoned as the types you did not set prefs for.
              </Box>
              <Box>
                Subtypes of each of the four familiar categories are aesthetic
                only; there is no functional difference.
              </Box>
            </>
          }
        >
          Familiar
        </LabeledListLikeTooltip>
      }
    >
      <PrefRow.Field
        label="Familiar Name"
        value={name}
        maxLength={MAX_NAME_LENGTH}
        onCommit={(value) => act('familiar_name', { plane, value })}
      />
      <PrefRow.Choice
        label="Pronouns"
        options={constantData?.pronouns ?? []}
        selected={pronouns}
        onSelected={(value) => act('familiar_pronouns', { plane, value })}
      />
      <PrefRow.Color
        label="Voice Color"
        color={voice_color}
        onClick={() => act('familiar_voice_color', { plane })}
      />
      <PrefRow.Dropdown
        label="Familiar Type"
        options={types.map((entry) => entry.name)}
        selected={type}
        onSelected={(value) => act('familiar_type', { plane, value })}
      />
      <PrefRow label="Lore inspiration">
        <Box className="PreferencesMenu__Familiar__Lore">{lore}</Box>
      </PrefRow>
    </Section>
  );
};

const ExamineCard = (props: FamiliarProps) => {
  const { plane, headshot_link, ooc_extra_link } = props.familiar;
  const { act } = useBackendStrict();

  return (
    <Section title="Examine Settings">
      <Box className="PreferencesMenu__Familiar__Examine">
        <Box className="PreferencesMenu__Familiar__Headshot">
          {headshot_link ? <img src={headshot_link} /> : '?'}
        </Box>
        <Box className="PreferencesMenu__Familiar__Links">
          <LabeledListLikeTooltip
            tooltip={
              <>
                <Box>
                  Please use a relatively SFW image of the head and shoulder
                  area to maintain immersion level.{' '}
                  <b>Do not use a real life photo or unserious images.</b>
                </Box>
                <Box>
                  Ensure it's a direct image link. The photo will be resized to
                  325x325 pixels.
                </Box>
                <Box>Hosts: gyazo, lensdump, imgbox, catbox, file garden.</Box>
                <Box>Leave blank to clear.</Box>
              </>
            }
          >
            Familiar Headshot
          </LabeledListLikeTooltip>
          <PrefRow.Field
            value={headshot_link}
            placeholder="Unset"
            maxLength={MAX_LINK_LENGTH}
            onCommit={(value) => act('familiar_headshot', { plane, value })}
          />
          <LabeledListLikeTooltip
            tooltip={
              <>
                <Box>
                  Add a link to an mp3, mp4, or jpg/png (catbox, file garden,
                  etc).
                </Box>
                <Box>Videos are resized to ~300x300. Abuse = ban.</Box>
                <Box>Leave blank to clear.</Box>
              </>
            }
          >
            Familiar OOC Extra
          </LabeledListLikeTooltip>
          <PrefRow.Field
            value={ooc_extra_link}
            placeholder="Unset"
            maxLength={MAX_LINK_LENGTH}
            onCommit={(value) => act('familiar_ooc_extra', { plane, value })}
          />
        </Box>
      </Box>
    </Section>
  );
};

const FamiliarTexts = (props: FamiliarProps) => {
  const { plane, flavortext, ooc_notes, flavortext_cached, ooc_notes_cached } =
    props.familiar;
  const { act } = useBackendStrict();
  const [constantData] = useConstantPrefs();
  const { getDraft } = useDrafts();
  const [selected, setSelected] = useAtom(selectedTextAtom);

  const save = (type: string) => (value: string) =>
    act('familiar_text', { plane, type, value });
  const texts: TextEditorProps[] = [
    {
      name: 'Flavortext',
      warning:
        'Flavortext should not include nonphysical nonsensory attributes such as backstory or internal thoughts.',
      sharedStatePreview: `preview_familiar_flavortext_${plane}`,
      maxLength: constantData?.MAX_NOTE_SIZE,
      value: flavortext || '',
      preview: flavortext_cached,
      onSave: save('flavortext'),
    },
    {
      name: 'OOC Notes',
      warning: 'Input your OOC preferences:',
      sharedStatePreview: `preview_familiar_ooc_notes_${plane}`,
      maxLength: constantData?.MAX_NOTE_SIZE,
      value: ooc_notes || '',
      preview: ooc_notes_cached,
      onSave: save('ooc_notes'),
    },
  ];
  const current = texts.find((text) => text.name === selected) ?? texts[0];

  return (
    <>
      <NavStrip>
        {texts.map((text) => {
          const edited = isEdited(
            getDraft(text.sharedStatePreview, text.value),
            text.value,
          );
          return (
            <NavButton
              key={text.name}
              variant="tab"
              selected={text === current}
              mark={edited ? '*' : undefined}
              title={edited ? 'Edited!' : undefined}
              onClick={() => setSelected(text.name)}
            >
              {text.name}
            </NavButton>
          );
        })}
      </NavStrip>
      <TextEditor key={current.sharedStatePreview} {...current} />
      <Box className="PreferencesMenu__FlavorText__Footer">
        <Button icon="question" onClick={() => act('formatting_help')}>
          Formatting Help
        </Button>
        <Button
          tooltip="Press this button to send a hint to all arcyne users that you are available and wish to be summoned"
          onClick={() => act('familiar_pulse')}
        >
          Pulse
        </Button>
      </Box>
    </>
  );
};
