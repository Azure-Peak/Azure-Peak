import { useConstantPrefs } from 'pm/constant_data';
import type { AllPagesData } from 'pm/data';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { Box, Icon, Tooltip } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { NavButton, NavConfirm } from './NavButton';

export const InfoBar = () => {
  const { act, data } = useBackendStrict<AllPagesData>();
  const { agevet, hide_pq, pq, triumphs } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Box className="PreferencesMenu__InfoBar">
      {hide_pq ? null : (
        <NavButton
          variant="link"
          width="8em"
          onClick={() => act('playerquality')}
        >
          {/* biome-ignore lint/security/noDangerouslySetInnerHtml: text from code */}
          PQ <span dangerouslySetInnerHTML={{ __html: pq }} />
        </NavButton>
      )}
      <NavButton
        variant="link"
        width="7.8em"
        onClick={() => act('triumphs')}
      >
        Triumphs <b>{triumphs}</b>
      </NavButton>
      <NavButton variant="link" onClick={() => act('agevet')}>
        Verified{' '}
        <Box
          inline
          color={agevet ? 'var(--pm-verified)' : 'var(--pm-unverified)'}
        >
          {agevet ? 'YAE!' : 'NAE?'}
        </Box>
      </NavButton>
      <Box className="PreferencesMenu__Spacer" />
      <NavButton
        variant="link"
        width="5.9em"
        onClick={() => setPopupId('LorePrimer')}
      >
        Lore Primer
      </NavButton>
      <NavButton
        variant="link"
        width="5.3em"
        onClick={() => act('changelog')}
      >
        Changelog
      </NavButton>
      <NavButton
        variant="link"
        width="6.3em"
        onClick={() => setPopupId('VerboseLogs')}
      >
        Creator Logs
      </NavButton>
      <NavConfirm
        variant="link"
        width="6em"
        title="This will create a file on your computer that contains your preferences."
        onClick={() => act('export_save')}
      >
        Export Save
      </NavConfirm>
      <SkinPicker />
      <SoundToggle />
    </Box>
  );
};

const SoundToggle = () => {
  const { act, data } = useBackendStrict<AllPagesData>();
  const { menu_sounds } = data;

  return (
    <Tooltip
      content={menu_sounds ? 'Menu sounds: On' : 'Menu sounds: Off'}
      position="bottom-end"
    >
      <button
        type="button"
        aria-label="Menu sounds"
        aria-pressed={!!menu_sounds}
        data-sfx="none"
        className={classes([
          'PreferencesMenu__SoundToggle',
          !menu_sounds && 'PreferencesMenu__SoundToggle--off',
        ])}
        onClick={() => act('menu_sounds')}
      >
        <Icon name="volume-up" />
      </button>
    </Tooltip>
  );
};

const SkinPicker = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<AllPagesData>();
  const { menu_sound_set, parchment_skin } = data;

  return (
    <Box className="PreferencesMenu__Skins">
      Skin
      {Object.entries(constantData?.parchment_skins ?? {}).map(
        ([value, name]) => (
          <Tooltip key={value} content={name} position="top">
            <button
              type="button"
              aria-label={name}
              data-sfx={menu_sound_set === 'match' ? 'none' : undefined}
              aria-pressed={name === parchment_skin}
              className={classes([
                'PreferencesMenu__Skins__Swatch',
                `PreferencesMenu__Skins__Swatch--${value}`,
                name === parchment_skin &&
                  'PreferencesMenu__Skins__Swatch--selected',
              ])}
              onClick={() => act('parchment_skin', { value })}
            />
          </Tooltip>
        ),
      )}
    </Box>
  );
};
