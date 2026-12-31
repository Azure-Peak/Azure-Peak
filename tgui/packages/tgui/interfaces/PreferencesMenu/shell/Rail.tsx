import { usePopupId } from 'pm/popups';
import type { AllPagesData } from 'pm/tabs/CharacterCreator/data';
import { useBackendStrict } from 'tgui/backend';
import { Box, Icon } from 'tgui-core/components';
import { NavButton } from './NavButton';

export enum Subtab {
  IDENTITY = 'identity',
  VIRTUES = 'virtues',
  APPEARANCE = 'appearance',
  MARKINGS = 'markings',
  DESCRIPTORS = 'descriptors',
  FLAVOR_TEXT = 'flavortext',
  CLASS = 'class',
  VILLAIN = 'villain',
  POLITICS = 'politics',
}

type RailProps = {
  subtab: Subtab;
  setSubtab: (subtab: Subtab) => void;
};

export const Rail = (props: RailProps) => {
  const { subtab, setSubtab } = props;
  const { act, data } = useBackendStrict<AllPagesData>();
  const { real_name } = data;
  const [, setPopupId] = usePopupId();

  const page = (name: string, target: Subtab) => (
    <NavButton
      selected={subtab === target}
      variant="rail"
      onClick={() => setSubtab(target)}
    >
      {name}
    </NavButton>
  );

  return (
    <Box className="PreferencesMenu__Rail">
      <Box className="PreferencesMenu__Rail__Name">{real_name}</Box>
      <NavButton variant="link" onClick={() => setPopupId('CharacterSelect')}>
        Change character <Icon name="angle-right" />
      </NavButton>
      <Box className="PreferencesMenu__Rail__Group">Character</Box>
      {page('Sheet', Subtab.IDENTITY)}
      {page('Virtues & Vices', Subtab.VIRTUES)}
      <NavButton variant="rail" onClick={() => act('open_loadout')}>
        Loadout <Icon name="angle-right" />
      </NavButton>
      <NavButton variant="rail" onClick={() => act('familiar_prefs')}>
        Familiar <Icon name="angle-right" />
      </NavButton>
      <Box className="PreferencesMenu__Rail__Group">Physical</Box>
      {page('Appearance', Subtab.APPEARANCE)}
      {page('Markings', Subtab.MARKINGS)}
      <Box className="PreferencesMenu__Rail__Group">Profile</Box>
      {page('Descriptors', Subtab.DESCRIPTORS)}
      {page('Flavor Text', Subtab.FLAVOR_TEXT)}
      <Box className="PreferencesMenu__Rail__Group">Round</Box>
      {page('Classes', Subtab.CLASS)}
      {page('Politics', Subtab.POLITICS)}
      {page('Villain', Subtab.VILLAIN)}
    </Box>
  );
};
