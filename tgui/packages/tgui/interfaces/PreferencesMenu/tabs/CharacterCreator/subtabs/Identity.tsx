import {
  ColorButton,
  ensureColorHash,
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
import { VOICE_PACK_CUSTOM } from 'pm/constants';
import {
  SubtabIdentityDownstreamPaneLeft,
  SubtabIdentityDownstreamPaneRight,
} from 'pm/downstream/tabs/CharacterCreator/subtabs/Identity';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { LoadingScreen } from 'tgui/interfaces/common/LoadingScreen';
import { Box, Button, Section, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import type { AllPagesData, IdentityData } from '../data';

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
            <SubtabIdentityCardToggles />
          </Stack.Item>
          <SubtabIdentityDownstreamPaneLeft />
        </Stack>
        <Stack vertical>
          <Stack.Item>
            <SubtabIdentityCardBackstory />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardFavorites />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardVoice />
          </Stack.Item>
          <Stack.Item>
            <SubtabIdentityCardBark />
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
    age,
    clothes_pref,
    domhand,
    highlight_color,
    nickname,
    pen_name,
    possible_ages,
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
        label="Race"
        tooltip="SELECT THIS FIRST! Selecting race will reset all visual features and some gameplay options."
        value={[
          species_base_name,
          species_base_name !== species_sub_name &&
            `\u21D2 ${species_sub_name}`,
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
        tooltip="Your Nickname will be highlighted in chat when mentioned"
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
      <Button.Confirm
        confirmIcon="exclamation-triangle"
        confirmContent="This will scramble all characteristics!"
        className="PreferencesMenu__LinkButton"
        icon="dice-d20"
        onClick={() => act('randomize_normal')}
        tooltip="Randomizes most appearance-related characteristics except species. Also randomizes name."
      >
        Randomize Characteristics
      </Button.Confirm>
      <Button.Confirm
        confirmIcon="exclamation-triangle"
        confirmContent="This will scramble EVERYTHING, including text!"
        className="PreferencesMenu__LinkButton"
        icon="dice"
        onClick={() => act('randomize_full')}
        tooltip="Randomizes basically everything, including resetting flavortext and similar."
      >
        Randomize EVERYTHING
      </Button.Confirm>
    </Section>
  );
};

export const SubtabIdentityCardBackstory = () => {
  const { act, data } = useBackendStrict<IdentityData>();
  const {
    free_language,
    free_language_options,
    selected_faith,
    selected_patron,
    virtue_origin,
  } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Backstory">
      <PrefRow.Pick
        className={classes([
          'PreferencesMenu__PatronSelection',
          selected_faith,
        ])}
        label={'\u16C9 Patron \u16E3'}
        value={`${selected_patron} - ${selected_faith}`}
        onClick={() => setPopupId('PatronSelect')}
      />
      <PrefRow.Pick
        label="Origin"
        value={virtue_origin}
        onClick={() => setPopupId('Origin')}
      />
      <PrefRow.Dropdown
        label="Free Language"
        options={free_language_options}
        selected={free_language}
        onSelected={(value) => act('extra_language', { value })}
      />
    </Section>
  );
};

export const SubtabIdentityCardFavorites = () => {
  const { data } = useBackendStrict<IdentityData>();
  const { combat_music } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Favorites">
      <SubtabIdentityCardFavoritesCulinary />
      <PrefRow.Pick
        label="Combat Music"
        value={combat_music}
        onClick={() => setPopupId('CombatMusic')}
      />
    </Section>
  );
};

const SubtabIdentityCardFavoritesCulinary = () => {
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
  const [, setPopup] = usePopupId();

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
          <>
            <Button
              icon="pen"
              tooltip="Choose where each voice line comes from"
              disabled={voice_pack !== VOICE_PACK_CUSTOM}
              onClick={() => setPopup('VoicepackSelect')}
            />
            <Button
              icon="volume-up"
              tooltip="Preview Voice"
              onClick={() => act('voicepack_preview')}
            />
          </>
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
