import { SaveUndo } from 'pm/components';
import { TAB_CHARACTER, TAB_GAMESETTINGS, TAB_KEYBIND } from 'pm/constants';
import type { AllPagesData } from 'pm/data';
import { useBackendStrict } from 'tgui/backend';
import { Box } from 'tgui-core/components';
import { NavButton } from './NavButton';

const TABS = [
  { name: 'Character', tab: TAB_CHARACTER },
  { name: 'Settings', tab: TAB_GAMESETTINGS },
  { name: 'Keybinds', tab: TAB_KEYBIND },
];

export const Header = () => {
  const { act, data } = useBackendStrict<AllPagesData>();
  const { current_tab } = data;

  return (
    <Box className="PreferencesMenu__Header">
      {TABS.map(({ name, tab }) => (
        <NavButton
          key={tab}
          selected={current_tab === tab}
          variant="tab"
          onClick={() => act('change_tab', { tab })}
        >
          {name}
        </NavButton>
      ))}
      <Box className="PreferencesMenu__Spacer" />
      {current_tab === TAB_KEYBIND ? null : <SaveUndo />}
    </Box>
  );
};
