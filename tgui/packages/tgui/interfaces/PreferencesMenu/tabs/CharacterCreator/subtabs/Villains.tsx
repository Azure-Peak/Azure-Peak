import { HeadshotButton, PrefRow } from 'pm/components';
import { type FeatureOption, useConstantPrefs } from 'pm/constant_data';
import type { Color } from 'pm/data';
import { SubtabVillainDownstream } from 'pm/downstream/tabs/CharacterCreator/subtabs/Villains';
import type { ReactNode } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, NoticeBox, Section, Stack } from 'tgui-core/components';
import { decodeHtmlEntities } from 'tgui-core/string';
import type { VillainData } from '../data';

export const SubtabVillain = () => {
  const { data } = useBackendStrict<VillainData>();
  const { antag_banned } = data;

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      {antag_banned ? (
        <NoticeBox danger>I am banned from antagonist roles.</NoticeBox>
      ) : null}
      <Stack vertical className="PreferencesMenu__Villain">
        <Stack.Item>
          <Box className="PreferencesMenu__Villain__Columns">
            <LichSettings />
            <VampireSettings />
          </Box>
        </Stack.Item>
        <Stack.Item>
          <Section title="Other Settings">
            <Box className="PreferencesMenu__Villain__Wide">
              <GeneralSettings />
              <BountySettings />
            </Box>
          </Section>
        </Stack.Item>
        <SubtabVillainDownstream />
      </Stack>
    </Section>
  );
};

type VillainHeadshotProps = {
  action: 'lich_headshot' | 'vampire_headshot';
  name: string;
  subtitle: string;
  tooltip: string;
  link: string | null;
  artistCredit: string | null;
  artistLink: string | null;
};

const VillainHeadshot = (props: VillainHeadshotProps) => {
  const { action, name, subtitle, tooltip, link, artistCredit, artistLink } =
    props;
  const { act } = useBackendStrict();

  return (
    <>
      <Box textAlign="center" mb={1}>
        <HeadshotButton
          action={action}
          link={link}
          subtitle={subtitle}
          tooltip={tooltip}
        />
      </Box>
      <PrefRow.Field
        label="Artist"
        tooltip={`Artist credit for your ${name} headshot; generally, a name or username.`}
        value={decodeHtmlEntities(artistCredit || '')}
        onCommit={(value) => act(`${action}_artist_credit`, { value })}
      />
      <PrefRow.Field
        label="Artist link"
        tooltip={`Artist link for your ${name} headshot: website, portfolio, donation page, etc.`}
        value={artistLink}
        onCommit={(value) => act(`${action}_artist_link`, { value })}
      />
    </>
  );
};

const LichSettings = () => {
  const { data } = useBackendStrict<VillainData>();
  const {
    lich_headshot_link,
    lich_headshot_artist_credit,
    lich_headshot_artist_link,
  } = data;

  return (
    <Section title="Lich">
      <VillainHeadshot
        action="lich_headshot"
        name="lich"
        subtitle="Lich Headshot"
        tooltip="Overrides your default headshot when you are a lich."
        link={lich_headshot_link}
        artistCredit={lich_headshot_artist_credit}
        artistLink={lich_headshot_artist_link}
      />
    </Section>
  );
};

const GeneralSettings = () => {
  const { act, data } = useBackendStrict<VillainData>();

  return (
    <>
      <Box className="PreferencesMenu__Villain__Subtitle">General</Box>
      <PrefRow.Choice
        label="Quicksilver Resistant"
        tooltip="You're resistant to the effect of quicksilver, preventing poultice from working to cure lycanthropy or vampirism, or protecting you from being turned in the first place."
        options={['No', 'Yes']}
        selected={data.qsr_pref ? 'Yes' : 'No'}
        onSelected={() => act('qsr_pref')}
      />
    </>
  );
};

const VampireSettings = () => {
  const { act, data } = useBackendStrict<VillainData>();
  const {
    vampire_headshot_link,
    vampire_headshot_artist_credit,
    vampire_headshot_artist_link,
    vampire_skin,
    vampire_eyes,
    vampire_hair,
    vampire_ears,
  } = data;

  const color = (label: string, action: string, value: Color | null) => (
    <PrefRow.Color
      label={label}
      color={value}
      onClick={() => act(action)}
      extra={
        <Button
          icon="times"
          tooltip="Clear"
          disabled={!value}
          onClick={() => act(`${action}_clear`)}
        />
      }
    />
  );

  return (
    <Section title="Vampire">
      <VillainHeadshot
        action="vampire_headshot"
        name="vampire"
        subtitle="Vampire Headshot"
        tooltip="Overrides your default headshot when you are a vampire with your disguise turned off."
        link={vampire_headshot_link}
        artistCredit={vampire_headshot_artist_credit}
        artistLink={vampire_headshot_artist_link}
      />
      {color('Skin Color', 'vampire_skin', vampire_skin)}
      {color('Eye Color', 'vampire_eyes', vampire_eyes)}
      {color('Hair Color', 'vampire_hair', vampire_hair)}
      {color('Ear Color', 'vampire_ears', vampire_ears)}
    </Section>
  );
};

const BountySettings = () => {
  const { act, data } = useBackendStrict<VillainData>();
  const [constantData] = useConstantPrefs();
  const {
    preset_bounty_enabled,
    bounty_posters,
    wretch_severities,
    bandit_severities,
    vagabond_severities,
    preset_bounty_crime,
  } = data;

  const dropdown = (
    label: string,
    action: string,
    options: FeatureOption,
    selected: string | null,
  ): ReactNode => (
    <PrefRow.Dropdown
      label={label}
      options={constantData?.feature_options[options] ?? []}
      selected={selected}
      placeholder="None"
      onSelected={(value) => act(action, { value })}
    />
  );

  return (
    <>
      <Box className="PreferencesMenu__Villain__Subtitle">Bounty</Box>

      <PrefRow.Choice
        label="Use Preset Bounty"
        options={['Disabled', 'Enabled']}
        selected={preset_bounty_enabled ? 'Enabled' : 'Disabled'}
        onSelected={() => act('preset_bounty_toggle')}
      />
      {preset_bounty_enabled ? (
        <>
          {dropdown(
            'Bounty Poster',
            'preset_bounty_poster_key',
            'bounty_poster',
            bounty_posters,
          )}
          {dropdown(
            'Crime Severity',
            'preset_bounty_severity_key',
            'wretch_severity',
            wretch_severities,
          )}
          {dropdown(
            'Crime Severity (Bandit)',
            'preset_bounty_severity_b_key',
            'bandit_severity',
            bandit_severities,
          )}
          {dropdown(
            'Crime Severity (Vagabond)',
            'preset_bounty_severity_v_key',
            'vagabond_severity',
            vagabond_severities,
          )}
          <PrefRow.Field
            label="Crime"
            value={decodeHtmlEntities(preset_bounty_crime || '')}
            maxLength={constantData?.MAX_NOTE_SIZE}
            onCommit={(value) => act('preset_bounty_crime', { value })}
          />
        </>
      ) : null}
    </>
  );
};
