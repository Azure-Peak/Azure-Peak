import {
  ColorButton,
  ensureColorHash,
  LabeledGridList,
  LabeledListLikeTooltip,
  PrefRow,
} from 'pm/components';
import {
  type ConstantData,
  CulinaryAxisNames,
  getCulinaryBitflagFromName,
  getCulinaryDataForAxis,
  getCulinaryNameFromBitflag,
  useConstantPrefs,
} from 'pm/constant_data';
import {
  SubtabIdentityDownstreamPaneLeft,
  SubtabIdentityDownstreamPaneRight,
} from 'pm/downstream/tabs/CharacterCreator/subtabs/Identity';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { LoadingScreen } from 'tgui/interfaces/common/LoadingScreen';
import {
  Box,
  Button,
  Section,
  Stack,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import type {
  AllPagesData,
  IdentityData,
  QuirkWithMetadata,
  VirtueWithMetadata,
} from '../data';

export const SubtabIdentity = () => {
  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding "
    >
      <Box className="PreferencesMenu__Grid PreferencesMenu__TwoColumn">
        <Stack vertical>
          <Stack.Item>
            <SubtabIdentityCardInfo />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardVoice />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardBark />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardToggles />
          </Stack.Item>
          <SubtabIdentityDownstreamPaneLeft />
        </Stack>
        <Stack vertical className="PreferencesMenu__SheetRight">
          <Stack.Item>
            <SubtabIdentityCardGameplay />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardVirtues />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardQuirks />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardVices />
          </Stack.Item>
          <SubtabIdentityDownstreamPaneRight />
        </Stack>
      </Box>
    </Section>
  );
};

const capitalizePronouns = (pronouns: string) =>
  pronouns.replace(/\b\w/g, (letter) => letter.toUpperCase());

export const SubtabIdentityCardInfo = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<AllPagesData & IdentityData>();
  const {
    clothes_pref,
    highlight_color,
    nickname,
    pen_name,
    pronouns,
    race_bonus,
    race_bonus_options,
    race_title,
    race_title_options,
    real_name,
    species_base_name,
    species_check,
    species_sub_name,
    titles_pref,
  } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Info">
      <PrefRow.Pick
        className="PreferencesMenu__Row--required"
        label="Race"
        tooltip="SELECT THIS FIRST! Selecting race will reset all visual features and some gameplay options."
        value={[
          species_base_name,
          species_base_name !== species_sub_name && `\u21D2 ${species_sub_name}`,
          !species_check && '(!)',
        ]
          .filter(Boolean)
          .join(' ')}
        onClick={() => setPopupId('Species')}
      />
      {race_title !== null ? (
        <PrefRow.Dropdown
          label="Race Title"
          tooltip="A cosmetic title shown when someone examines you. Your race and its mechanics remain unchanged."
          options={race_title_options}
          selected={race_title}
          onSelected={(value) => act('race_title', { value })}
        />
      ) : null}
      {race_bonus !== null ? (
        <PrefRow.Dropdown
          label="Race Bonus"
          options={race_bonus_options}
          selected={race_bonus || 'None'}
          onSelected={(value) => act('race_bonus_select', { value })}
        />
      ) : null}
      <PrefRow.Field
        label="Name"
        value={real_name}
        onCommit={(value) => act('real_name', { value })}
        extra={
          <Button
            icon="dice"
            tooltip="Randomize Name"
            onClick={() => act('randomize_real_name')}
          />
        }
      />
      <PrefRow.Field
        label="Nickname"
        value={nickname}
        onCommit={(value) => act('nickname', { value })}
        extra={
          <ColorButton
            backgroundColor={highlight_color}
            tooltip={`Highlight Color: ${ensureColorHash(highlight_color)}`}
            onClick={() => act('highlight_color')}
          />
        }
      />
      <PrefRow.Field
        label="Pen Name"
        tooltip="You can select this name for sending letters"
        value={pen_name}
        onCommit={(value) => act('pen_name', { value })}
      />
      <PrefRow.Dropdown
        label="Pronouns"
        options={(constantData?.pronouns ?? [pronouns]).map((value) => ({
          value,
          displayText: capitalizePronouns(value),
        }))}
        selected={capitalizePronouns(pronouns)}
        onSelected={(value) => act('pronouns', { value })}
      />
      <PrefRow.Pick
        label="Titles"
        value={titles_pref}
        onClick={() => act('titles')}
      />
      <PrefRow.Choice
        label="Clothing"
        options={['Masculine', 'Feminine']}
        selected={clothes_pref}
        onSelected={(value) => act('clothespref', { value })}
      />
      <Button.Confirm
        confirmIcon="exclamation-triangle"
        confirmContent="This will scramble all characteristics!"
        fluid
        icon="dice-d20"
        mt={1}
        onClick={() => act('randomize_normal')}
        tooltip="Randomizes most appearance-related characteristics except species. Also randomizes name."
      >
        Randomize Characteristics
      </Button.Confirm>
      <Button.Confirm
        confirmIcon="exclamation-triangle"
        confirmContent="This will scramble EVERYTHING, including text!"
        fluid
        icon="dice"
        onClick={() => act('randomize_full')}
        tooltip="Randomizes basically everything, including resetting flavortext and similar."
      >
        Randomize EVERYTHING
      </Button.Confirm>
    </Section>
  );
};

export const SubtabIdentityCardGameplay = () => {
  const { act, data } = useBackendStrict<IdentityData>();
  const {
    age,
    combat_music,
    domhand,
    free_language,
    free_language_options,
    loadout_cost,
    loadout_tri_cost,
    possible_ages,
    selected_faith,
    selected_patron,
    statpack_name,
    virtue_origin,
  } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Gameplay">
      <PrefRow.Pick
        className={classes(['PreferencesMenu__PatronSelection', selected_faith])}
        label={'\u16C9 Patron \u16E3'}
        value={`${selected_patron} - ${selected_faith}`}
        onClick={() => setPopupId('PatronSelect')}
      />
      <PrefRow.Pick
        label="Origin"
        value={virtue_origin}
        onClick={() => setPopupId('Origin')}
      />
      <PrefRow.Pick
        label="Statpack"
        value={statpack_name}
        onClick={() => setPopupId('Statpack')}
      />
      <PrefRow.Pick
        label="Combat Music"
        value={combat_music}
        onClick={() => setPopupId('CombatMusic')}
      />
      <PrefRow.Dropdown
        label="Age"
        options={possible_ages}
        selected={age}
        onSelected={(value) => act('age', { value })}
      />
      <PrefRow.Choice
        label="Dominance"
        options={['Left', 'Right']}
        selected={domhand === 2 ? 'Right' : 'Left'}
        onSelected={(side) =>
          act('domhand', { value: side === 'Right' ? 2 : 1 })
        }
      />
      <PrefRow.Dropdown
        label="Free Language"
        options={free_language_options}
        selected={free_language}
        onSelected={(value) => act('extra_language', { value })}
      />
      <SubtabIdentityCardGameplayCardCulinary />
      <Button fluid icon="paw" mt={1} onClick={() => act('familiar_prefs')}>
        Familiar Preferences
      </Button>
      <Button
        fluid
        icon="wand-sparkles"
        onClick={() => act('open_loadout')}
      >
        Change Loadout ({loadout_cost || 0} points, {loadout_tri_cost || 0} TRI)
      </Button>
    </Section>
  );
};

const SubtabIdentityCardGameplayCardCulinary = () => {
  const [constantData] = useConstantPrefs();
  const { data } = useBackendStrict<IdentityData>();
  const { favorite_cuisine, favorite_dish, favorite_drink } = data;

  if (!constantData) {
    return null;
  }

  return (
    <>
      <CulinaryPrefItem
        favorite={favorite_cuisine}
        label="Favorite Cuisine"
        axis={CulinaryAxisNames.Cuisine}
        constantData={constantData}
      />
      <CulinaryPrefItem
        favorite={favorite_dish}
        label="Favorite Dish"
        axis={CulinaryAxisNames.Dish}
        constantData={constantData}
      />
      <CulinaryPrefItem
        favorite={favorite_drink}
        label="Favorite Drink"
        axis={CulinaryAxisNames.Drink}
        constantData={constantData}
      />
    </>
  );
};

type CulinaryPrefItemProps = {
  favorite: number;
  label: string;
  axis: CulinaryAxisNames;
  constantData: ConstantData;
};

const CulinaryPrefItem = (props: CulinaryPrefItemProps) => {
  const { favorite, label, axis, constantData } = props;
  const { act } = useBackendStrict();

  return (
    <PrefRow.Dropdown
      label={label}
      options={['None'].concat(
        Object.keys(getCulinaryDataForAxis(constantData, axis)),
      )}
      selected={
        getCulinaryNameFromBitflag(constantData, axis, favorite) || 'None'
      }
      onSelected={(name) =>
        act('set_culinary_axis', {
          axis: axis,
          flag: getCulinaryBitflagFromName(constantData, axis, name) || 0,
        })
      }
    />
  );
};

const SubtabIdentityCardVoice = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<IdentityData>();
  const { voice_type, voice_color, voice_pack, voice_pitch } = data;

  if (!constantData) {
    return <LoadingScreen label="Loading Voice Data..." />;
  }

  const { MIN_VOICE_PITCH, MAX_VOICE_PITCH, voice_types, voicepacks } =
    constantData;

  return (
    <Section
      fill
      // This just makes for perfect alignment
      style={{ marginTop: 0 }}
      title={
        <LabeledListLikeTooltip
          tooltip="These options are used to determine how your audible emotes sound!"
          tooltipPosition="bottom-start"
        >
          Voice
        </LabeledListLikeTooltip>
      }
    >
      <PrefRow.Dropdown
        label="Type"
        options={voice_types}
        selected={voice_type}
        onSelected={(value) => act('voicetype', { value })}
        extra={
          <ColorButton
            backgroundColor={voice_color}
            tooltip={`Voice Color: ${ensureColorHash(voice_color)}`}
            onClick={() => act('voice_color')}
          />
        }
      />
      <PrefRow.Dropdown
        label="Pack"
        options={voicepacks}
        selected={voice_pack}
        onSelected={(voicepack) => act('set_voicepack', { voicepack })}
        extra={
          <Button
            icon="volume-up"
            tooltip="Preview Voice"
            onClick={() => act('voicepack_preview')}
          />
        }
      />
      <PrefRow.Slider
        label="Pitch"
        minValue={MIN_VOICE_PITCH}
        maxValue={MAX_VOICE_PITCH}
        value={voice_pitch}
        format={(v) => v.toFixed(1)}
        step={0.1}
        onChange={(e, pitch) => act('set_voice_pitch', { pitch })}
        extra={
          <Button
            icon="face-laugh"
            tooltip="Preview Emote"
            onClick={() => act('voicepack_preview_emote')}
          />
        }
      />
    </Section>
  );
};

const SubtabIdentityCardBark = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<IdentityData>();
  const {
    bark_name,
    bark_pitch,
    min_bark_pitch,
    max_bark_pitch,
    bark_speed,
    min_bark_speed,
    max_bark_speed,
    bark_variance,
    min_bark_variance,
    max_bark_variance,
  } = data;

  return (
    <Section
      fill
      mt={1}
      title={
        <LabeledListLikeTooltip
          tooltip="This sound will be repeated an appropriate amount of times to represent your character talking."
          tooltipPosition="bottom-start"
        >
          Vocal Bark
        </LabeledListLikeTooltip>
      }
    >
      {constantData ? (
        <PrefRow.Dropdown
          label="Type"
          options={[...constantData.barksounds].sort()}
          selected={bark_name}
          onSelected={(barksound) => act('set_barksound', { barksound })}
          extra={
            <Button
              icon="volume-down"
              tooltip="Preview Bark (Single)"
              onClick={() => act('barkpreview')}
            />
          }
        />
      ) : (
        <PrefRow label="Type">Loading Bark Sounds...</PrefRow>
      )}
      <PrefRow.Slider
        label="Speed"
        tooltip="Higher is slower, lower is faster."
        minValue={min_bark_speed}
        maxValue={max_bark_speed}
        value={bark_speed}
        format={(v) => v.toFixed(1)}
        step={0.1}
        onChange={(e, speed) => act('set_bark_speed', { speed })}
        extra={
          <Button
            icon="volume-up"
            tooltip="Preview Bark (Long)"
            onClick={() => act('barkpreview_long')}
          />
        }
      />
      <PrefRow.Slider
        label="Pitch"
        tooltip="Lower is deeper."
        minValue={min_bark_pitch}
        maxValue={max_bark_pitch}
        value={bark_pitch}
        format={(v) => v.toFixed(1)}
        step={0.1}
        onChange={(e, pitch) => act('set_bark_pitch', { pitch })}
      />
      <PrefRow.Slider
        label="Vary"
        tooltip="Lower varies the bark frequency by a smaller amount."
        minValue={min_bark_variance}
        maxValue={max_bark_variance}
        value={bark_variance}
        format={(v) => v.toFixed(1)}
        step={0.1}
        onChange={(e, variance) => act('set_bark_variance', { variance })}
      />
    </Section>
  );
};

const SubtabIdentityCardToggles = () => {
  const { act, data } = useBackendStrict<IdentityData>();
  const { char_toggles } = data;

  return (
    <Section
      fill
      mt={1}
      title={
        <LabeledListLikeTooltip
          tooltip="Per-character settings applied when this character spawns."
          tooltipPosition="bottom-start"
        >
          Toggles
        </LabeledListLikeTooltip>
      }
    >
      {char_toggles.map((toggle) => (
        <PrefRow.Choice
          key={toggle.flag}
          label={toggle.name}
          tooltip={toggle.desc}
          options={[toggle.off, toggle.on]}
          selected={toggle.enabled ? toggle.on : toggle.off}
          onSelected={() => act('char_toggle', { flag: toggle.flag })}
        />
      ))}
    </Section>
  );
};

export const SubtabIdentityCardVirtues = () => {
  const { data } = useBackendStrict<IdentityData>();
  const { virtues } = data;

  return (
    <Section title="Virtues" className="PreferencesMenu__Section__Virtues">
      <Stack vertical>
        {virtues.map((virtue) => (
          <Stack.Item key={virtue.id}>
            <VirtueEntry entry={virtue} />
          </Stack.Item>
        ))}
      </Stack>
    </Section>
  );
};

export const VirtueEntry = (props: { entry: VirtueWithMetadata }) => {
  const { entry } = props;
  const { act } = useBackendStrict();
  const { id, slot_name, virtue, spawn_error } = entry;
  const [, setPopupId] = usePopupId();

  return (
    <Box>
      <Stack align="center">
        <Stack.Item>
          {slot_name}{' '}
          {virtue.tricost > 0 ? (
            <Box inline textColor="var(--pm-cost)">
              ({virtue.tricost} TRI)
            </Box>
          ) : null}
          :
        </Stack.Item>
        <Stack.Item grow>
          <Button
            fluid
            icon="bars"
            className={spawn_error ? 'Virtue__SpawnError' : undefined}
            tooltip={
              spawn_error
                ? `This virtue will not be applied on spawn: ${spawn_error}`
                : null
            }
            onClick={() => setPopupId('Virtue', { id })}
          >
            {virtue.name}
            {spawn_error ? ' (!)' : null}
          </Button>
        </Stack.Item>
      </Stack>
      {virtue.picked_choices.map((choice) => (
        <Button
          key={choice.choice}
          fluid
          ml={2}
          mt={1}
          tooltip={
            choice.tooltip ? (
              // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
              <Box dangerouslySetInnerHTML={{ __html: choice.tooltip }} />
            ) : null
          }
          onClick={() =>
            act('subvirtue', {
              id,
              task: 'remove',
              index: choice.index,
            })
          }
        >
          {choice.choice}
        </Button>
      ))}
      {virtue.picked_choices.length < virtue.max_choices ? (
        <Button
          fluid
          ml={2}
          mt={1}
          onClick={() => act('subvirtue', { id, task: 'add' })}
        >
          Pick Bonus {virtue.next_cost > 0 ? `(${virtue.next_cost} TRI)` : null}
        </Button>
      ) : null}
    </Box>
  );
};

export const SubtabIdentityCardQuirks = () => {
  const { data } = useBackendStrict<IdentityData>();
  const { quirks } = data;

  return (
    <Section title="Quirks" className="PreferencesMenu__Section__Quirks">
      <Stack vertical>
        {quirks.map((quirk) => (
          <Stack.Item key={quirk.id}>
            <QuirkEntry entry={quirk} />
          </Stack.Item>
        ))}
      </Stack>
    </Section>
  );
};

export const QuirkEntry = (props: { entry: QuirkWithMetadata }) => {
  const { entry } = props;
  const { id, slot_name, quirk, spawn_error } = entry;
  const [, setPopupId] = usePopupId();

  return (
    <Box>
      <Stack align="center">
        <Stack.Item>{slot_name}:</Stack.Item>
        <Stack.Item grow>
          <Button
            fluid
            icon="bars"
            className={spawn_error ? 'Quirk__SpawnError' : undefined}
            tooltip={
              spawn_error
                ? `This quirk will not be applied on spawn: ${spawn_error}`
                : null
            }
            onClick={() => setPopupId('Quirk', { id })}
          >
            {quirk.name}
            {spawn_error ? ' (!)' : null}
          </Button>
        </Stack.Item>
      </Stack>
    </Box>
  );
};

export const SubtabIdentityCardVices = () => {
  const { act, data } = useBackendStrict<IdentityData>();
  const { charflaws, has_averse, averse_chosen_faction } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Vices" className="PreferencesMenu__Section__Vices">
      {charflaws.map((flaw) => (
        <Box key={flaw.type}>
          <Button
            fluid
            onClick={() => act('toggle_charflaw', { flaw: flaw.type })}
          >
            {flaw.name}
            {flaw.warning ? ' (Requires Extra Vice!)' : null}
          </Button>
          {flaw.picked_choices.map((choice) => (
            <Button
              key={choice.choice}
              fluid
              ml={2}
              mt={1}
              onClick={() =>
                act('charflaw_subchoice', {
                  flaw: flaw.type,
                  task: 'remove',
                  index: choice.index,
                })
              }
            >
              {choice.choice}
            </Button>
          ))}
          {flaw.picked_choices.length < flaw.max_choices ? (
            <Button
              fluid
              ml={2}
              mt={1}
              onClick={() =>
                act('charflaw_subchoice', { flaw: flaw.type, task: 'add' })
              }
            >
              Pick Option
            </Button>
          ) : null}
        </Box>
      ))}
      <Button fluid icon="bars" ml={4} onClick={() => setPopupId('CharFlaw')}>
        Open Menu
      </Button>
      {has_averse ? (
        <LabeledGridList>
          <LabeledGridList.Item label="Loathed Group">
            <Button fluid mt={2} onClick={() => act('charflaw_averse_choice')}>
              {averse_chosen_faction}
            </Button>
          </LabeledGridList.Item>
        </LabeledGridList>
      ) : null}
    </Section>
  );
};
