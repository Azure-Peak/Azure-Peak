import { atom, useAtom } from 'jotai';
import { PrefRow } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import type {
  AdminPrefData,
  AllPagesData,
  Antag,
  GameSettingsData,
} from 'pm/data';
import { NavButton } from 'pm/shell/NavButton';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Section, Stack } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

enum SettingsPage {
  INTERFACE = 'Interface',
  SPECIAL_ROLES = 'Special Roles',
  ADMIN = 'Admin',
}

const pageAtom = atom(SettingsPage.INTERFACE);

export const GameSettings = () => {
  const { data } = useBackendStrict<GameSettingsData>();
  const { admin_prefs } = data;
  const [selected, setPage] = useAtom(pageAtom);
  const pages = Object.values(SettingsPage).filter(
    (page) => page !== SettingsPage.ADMIN || !!admin_prefs,
  );
  const current = pages.includes(selected) ? selected : SettingsPage.INTERFACE;

  return (
    <Box className="PreferencesMenu__Body">
      <Box className="PreferencesMenu__Rail">
        {pages.map((page) => (
          <NavButton
            key={page}
            variant="rail"
            selected={page === current}
            onClick={() => setPage(page)}
          >
            {page}
          </NavButton>
        ))}
      </Box>
      <Box className="PreferencesMenu__Page">
        <Section
          fill
          scrollable
          className="PreferencesMenu__Section__NoChildPadding PreferencesMenu__Settings"
        >
          {current === SettingsPage.INTERFACE ? <InterfaceSettings /> : null}
          {current === SettingsPage.SPECIAL_ROLES ? <SpecialRoles /> : null}
          {current === SettingsPage.ADMIN && admin_prefs ? (
            <AdminPreferences prefs={admin_prefs} />
          ) : null}
        </Section>
      </Box>
    </Box>
  );
};

type ToggleRowProps = {
  label: string;
  tooltip?: string;
  action: string;
  value: BooleanLike;
  off?: string;
  on?: string;
};

const ToggleRow = (props: ToggleRowProps) => {
  const { action, value, off = 'Disabled', on = 'Enabled', ...row } = props;
  const { act } = useBackendStrict();

  return (
    <PrefRow.Choice
      {...row}
      options={[off, on]}
      selected={value ? on : off}
      onSelected={() => act(action)}
    />
  );
};

type NamedChoiceRowProps = {
  label: string;
  tooltip: string;
  action: string;
  names: Record<string, string>;
  selected: string;
};

const NamedChoiceRow = (props: NamedChoiceRowProps) => {
  const { action, names, ...row } = props;
  const { act } = useBackendStrict();

  return (
    <PrefRow.Choice
      {...row}
      options={Object.values(names)}
      onSelected={(name) =>
        act(action, {
          value: Object.keys(names).find((key) => names[key] === name),
        })
      }
    />
  );
};

const InterfaceSettings = () => {
  const { act, data } = useBackendStrict<AllPagesData & GameSettingsData>();
  const {
    tgui_theme,
    parchment_skin,
    menu_sounds,
    menu_sound_set,
    statbrowser_theme,
    tgui_lock,
    ambientocclusion,
    windowflashing,
    clientfps,
    auto_fit_viewport,
    schizo_voice,
    verbose_character_creator,
  } = data;
  const [constantData] = useConstantPrefs();

  return (
    <Section title="Game Settings">
      <ToggleRow
        label="Verbose Character Creator"
        tooltip="Controls whether or not the character creator logs everything it does to your chat."
        action="verbose_character_creator"
        value={verbose_character_creator}
        off="Off"
        on="On"
      />
      <PrefRow.Pick
        label="TGUI Theme"
        tooltip="UI Theme to use by default for generic UI windows"
        value={tgui_theme}
        onClick={() => act('tgui_theme')}
      />
      <NamedChoiceRow
        label="Parchment Theme"
        tooltip="UI Theme to use for paper-themed UI windows"
        action="parchment_skin"
        names={constantData?.parchment_skins ?? {}}
        selected={parchment_skin}
      />
      <ToggleRow
        label="Menu Sounds"
        tooltip="Play sounds when you click things in this menu. Follows your master volume."
        action="menu_sounds"
        value={menu_sounds}
        off="Off"
        on="On"
      />
      <NamedChoiceRow
        label="Button Sound"
        tooltip="The sound buttons make. Auto picks one to suit your Parchment Theme."
        action="menu_sound_set"
        names={constantData?.menu_sound_sets ?? {}}
        selected={constantData?.menu_sound_sets?.[menu_sound_set] ?? ''}
      />
      <NamedChoiceRow
        label="Panel Theme"
        tooltip="UI Theme for Side Panel"
        action="statbrowser_theme"
        names={constantData?.statbrowser_themes ?? {}}
        selected={statbrowser_theme}
      />
      <ToggleRow
        label="TGUI Monitors"
        tooltip="Lock TGUI windows to primary monitor or not"
        action="tgui_lock"
        value={tgui_lock}
        off="All"
        on="Primary"
      />
      <ToggleRow
        label="Ambient Occlusion"
        tooltip="Fake ambient occlusion effect"
        action="ambientocclusion"
        value={ambientocclusion}
      />
      <ToggleRow
        label="Flash Taskbar"
        tooltip="Flash the windows taskbar when polls or ghost notifications happen."
        action="windowflashing"
        value={windowflashing}
        off="No"
        on="Yes"
      />
      <PrefRow.Field
        label="FPS"
        tooltip="Target FPS for the client to run on, higher values mean smoother animations. 0 = synced with server tick rate."
        value={`${clientfps}`}
        maxLength={4}
        onCommit={(value) => act('clientfps', { value })}
      />
      <ToggleRow
        label="Fit Viewport"
        tooltip="Automatically resize the right panel to maximize vertical space of the map window"
        action="auto_fit_viewport"
        value={auto_fit_viewport}
        off="No"
        on="Yes"
      />
      <ToggleRow
        label="Be Voice"
        tooltip="Voices receive meditations from players asking about game mechanics."
        action="schizo_voice"
        value={schizo_voice}
        off="No"
        on="Yes"
      />
    </Section>
  );
};

const SpecialRoles = () => {
  const { data } = useBackendStrict<GameSettingsData>();
  const { antags, no_storyteller_events } = data;

  return (
    <Section title="Special Roles">
      {antags.map((antag) => (
        <AntagRow key={antag.key} antag={antag} />
      ))}
      <ToggleRow
        label="Storyteller Events"
        tooltip="Opt out of being picked for God's Chosen and similar events."
        action="no_storyteller_events"
        value={!no_storyteller_events}
      />
    </Section>
  );
};

const AntagRow = (props: { antag: Antag }) => {
  const { antag } = props;
  const { act } = useBackendStrict();

  if (antag.banned) {
    return (
      <PrefRow label={antag.key}>
        <Box
          className="PreferencesMenu__Class__Locked"
          textColor="var(--pm-class-banned)"
        >
          BANNED
          <Button
            color="bad"
            onClick={() => act('bancheck', { bancheck: antag.key })}
          >
            Why?
          </Button>
        </Box>
      </PrefRow>
    );
  }

  if (antag.days_remaining) {
    return (
      <PrefRow label={antag.key}>
        <Box textColor="var(--pm-class-locked)">
          [IN {antag.days_remaining} DAYS]
        </Box>
      </PrefRow>
    );
  }

  return (
    <PrefRow.Choice
      label={antag.key}
      options={['Disabled', 'Enabled']}
      selected={antag.enabled ? 'Enabled' : 'Disabled'}
      onSelected={() => act('be_special', { be_special_type: antag.key })}
    />
  );
};

const AdminPreferences = (props: { prefs: AdminPrefData }) => {
  const { act } = useBackendStrict();
  const {
    sound_adminhelp,
    sound_prayers,
    announce_login,
    combohud_lighting,
    show_dsay,
    show_prayer,
    allow_asaycolor,
    asaycolor,
    auto_deadmin_players,
    deadmin_player,
    auto_deadmin_antagonists,
    deadmin_antagonist,
    auto_deadmin_heads,
    deadmin_head,
    vv_dark_mode,
  } = props.prefs;

  return (
    <Stack vertical>
      <Stack.Item>
        <Section title="Admin">
          <ToggleRow
            label="Adminhelp Sounds"
            action="hear_adminhelps"
            value={sound_adminhelp}
          />
          <ToggleRow
            label="Prayer Sounds"
            action="hear_prayers"
            value={sound_prayers}
          />
          <ToggleRow
            label="Announce Login"
            action="announce_login"
            value={announce_login}
          />
          <ToggleRow
            label="Combo HUD Lighting"
            action="combohud_lighting"
            value={combohud_lighting}
            off="No Change"
            on="Full-Bright"
          />
          <ToggleRow
            label="Dead Chat"
            action="toggle_dead_chat"
            value={show_dsay}
            off="Hidden"
            on="Shown"
          />
          <ToggleRow
            label="Prayers"
            action="toggle_prayers"
            value={show_prayer}
            off="Hidden"
            on="Shown"
          />
          <ToggleRow
            label="View Variables Theme"
            action="vv_dark_mode"
            value={vv_dark_mode}
            off="Light"
            on="Dark"
          />
          {allow_asaycolor ? (
            <PrefRow.Color
              label="ASAY Color"
              color={asaycolor}
              onClick={() => act('asaycolor')}
            />
          ) : null}
        </Section>
      </Stack.Item>
      <Stack.Item>
        <Section title="Deadmin While Playing Settings">
          <DeadminRow
            label="Always Deadmin"
            action="toggle_deadmin_always"
            value={deadmin_player}
            forced={auto_deadmin_players}
          />
          {auto_deadmin_players ? null : (
            <>
              <DeadminRow
                label="As Antag"
                action="toggle_deadmin_antag"
                value={deadmin_antagonist}
                forced={auto_deadmin_antagonists}
              />
              <DeadminRow
                label="As Command"
                action="toggle_deadmin_head"
                value={deadmin_head}
                forced={auto_deadmin_heads}
              />
            </>
          )}
        </Section>
      </Stack.Item>
    </Stack>
  );
};

const DeadminRow = (props: ToggleRowProps & { forced: BooleanLike }) => {
  const { forced, ...row } = props;

  return forced ? (
    <PrefRow label={row.label}>FORCED</PrefRow>
  ) : (
    <ToggleRow {...row} />
  );
};
