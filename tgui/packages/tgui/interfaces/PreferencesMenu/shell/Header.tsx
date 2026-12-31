import { SaveUndo } from 'pm/components';
import { TAB_CHARACTER, TAB_GAMESETTINGS, TAB_KEYBIND } from 'pm/constants';
import type { AllPagesData } from 'pm/data';
import { useBackendStrict } from 'tgui/backend';
import { Box } from 'tgui-core/components';
import { NavButton, NavStrip } from './NavButton';

const TABS = [
  { name: 'Character', tab: TAB_CHARACTER, width: '4.9em' },
  { name: 'Settings', tab: TAB_GAMESETTINGS, width: '4.1em' },
  { name: 'Keybinds', tab: TAB_KEYBIND, width: '4.6em' },
];

export const Header = () => {
  const { act, data } = useBackendStrict<AllPagesData>();
  const { current_tab } = data;

  return (
    <Box className="PreferencesMenu__Header">
      <NavStrip>
        {TABS.map(({ name, tab, width }) => (
          <NavButton
            key={tab}
            selected={current_tab === tab}
            variant="tab"
            width={width}
            onClick={() => act('change_tab', { tab })}
          >
            {name}
          </NavButton>
        ))}
      </NavStrip>
      <Box className="PreferencesMenu__Spacer" />
      {current_tab === TAB_KEYBIND ? null : <SaveUndo />}
    </Box>
  );
};
