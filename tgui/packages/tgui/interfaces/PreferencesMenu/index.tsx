import { type ReactNode, useEffect } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackendStrict } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { logger } from 'tgui/logging';
import { Box } from 'tgui-core/components';
import { fetchRetry } from 'tgui-core/http';
import { HintLayer } from './components/HintLayer';
import { PopupBoundary } from './components/PopupBoundary';
import { PopupRouteError } from './components/PrefPopup';
import { useConstantPrefs } from './constant_data';
import { TAB_CHARACTER, TAB_GAMESETTINGS, TAB_KEYBIND } from './constants';
import type { AllPagesData } from './data';
import { getActivePopup, usePopupId } from './popups';
import { Header } from './shell/Header';
import { InfoBar } from './shell/InfoBar';
import { useMenuSounds } from './sounds';
import { CharacterCreator } from './tabs/CharacterCreator';
import { GameSettings } from './tabs/GameSettings';
import { KeyBinds } from './tabs/KeyBinds';

export const PreferencesMenu = () => {
  const [, setConstantData] = useConstantPrefs();
  useMenuSounds();
  const [popupId] = usePopupId();

  let popup: ReactNode = null;
  try {
    const Component = getActivePopup();
    popup = Component ? (
      <PopupBoundary key={popupId}>
        <Component />
      </PopupBoundary>
    ) : null;
  } catch (e: any) {
    popup = <PopupRouteError e={e} />;
  }

  useEffect(() => {
    fetchRetry(resolveAsset('preferences.json'))
      .then((response) => response.json())
      .then((data) => {
        setConstantData(data);
      })
      .catch((error) => {
        logger.log('Failed to fetch preferences.json', error);
      });
  }, []);

  const initialHeight =
    screen.availHeight > 900 ? 900 : screen.availHeight - 20;

  useEffect(() => {
    // for really small screens, reduce font size
    if (initialHeight < 800) {
      document.documentElement.style.setProperty('--font-size', '12px');
    }
  }, []);

  return (
    // TODO: use 900 when display allows
    <Window
      className="PreferencesMenu__Window"
      theme="parchment"
      width={1100}
      height={initialHeight}
    >
      {/* used for some default changing */}
      <Window.Content className="PreferencesMenu">
        {popup}
        <PreferencesMenuContent />
        <HintLayer />
      </Window.Content>
    </Window>
  );
};

export const PreferencesMenuContent = () => {
  return (
    <Box className="PreferencesMenu__Shell">
      <InfoBar />
      <Header />
      <Box className="PreferencesMenu__Main">
        <PreferencesMenuTabs />
      </Box>
    </Box>
  );
};

export const PreferencesMenuTabs = () => {
  const { data } = useBackendStrict<AllPagesData>();
  const { current_tab } = data;

  switch (current_tab) {
    case TAB_CHARACTER:
      return <CharacterCreator />;
    case TAB_GAMESETTINGS:
      return <GameSettings />;
    case TAB_KEYBIND:
      return <KeyBinds />;
    default:
      return <Box>Invalid preferences tab, please switch...</Box>;
  }
};
