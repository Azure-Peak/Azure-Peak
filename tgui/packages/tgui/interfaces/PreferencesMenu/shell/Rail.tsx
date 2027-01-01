import { usePopupId } from 'pm/popups';
import type { AllPagesData } from 'pm/tabs/CharacterCreator/data';
import { useBackendStrict } from 'tgui/backend';
import { Box, Icon } from 'tgui-core/components';
import { NavButton } from './NavButton';

export enum Subtab {
  IDENTITY = 'identity',
  VIRTUES = 'virtues',
  LOADOUT = 'loadout',
  FAMILIAR = 'familiar',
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
  const { data } = useBackendStrict<AllPagesData>();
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
      <button
        type="button"
        data-sfx="none"
        className="PreferencesMenu__Rail__Plate"
        onClick={() => setPopupId('CharacterSelect')}
      >
        {real_name}
        <span>
          Change character <Icon name="angle-right" />
        </span>
      </button>
      <Box className="PreferencesMenu__Rail__Group">Character</Box>
      {page('Sheet', Subtab.IDENTITY)}
      {page('Virtues & Vices', Subtab.VIRTUES)}
      {page('Loadout', Subtab.LOADOUT)}
      {page('Familiar', Subtab.FAMILIAR)}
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
