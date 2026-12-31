import { PreviewPane } from 'pm/shell/PreviewPane';
import { Rail, Subtab } from 'pm/shell/Rail';
import { useSharedState } from 'tgui/backend';
import { Box } from 'tgui-core/components';
import { SubtabAppearance } from './CharacterCreator/subtabs/Appearance';
import { SubtabClass } from './CharacterCreator/subtabs/Class';
import { SubtabDescriptors } from './CharacterCreator/subtabs/Descriptors';
import { SubtabFamiliar } from './CharacterCreator/subtabs/Familiar';
import { SubtabFlavorText } from './CharacterCreator/subtabs/FlavorText';
import { SubtabIdentity } from './CharacterCreator/subtabs/Identity';
import { SubtabLoadout } from './CharacterCreator/subtabs/Loadout';
import { SubtabMarkings } from './CharacterCreator/subtabs/Markings';
import { SubtabPolitics } from './CharacterCreator/subtabs/Politics';
import { SubtabVillain } from './CharacterCreator/subtabs/Villains';
import { SubtabVirtues } from './CharacterCreator/subtabs/Virtues';

const FULL_WIDTH = [
  Subtab.CLASS,
  Subtab.FAMILIAR,
  Subtab.FLAVOR_TEXT,
  Subtab.LOADOUT,
  Subtab.POLITICS,
];

export const CharacterCreator = () => {
  const [subtab, setSubtab] = useSharedState(
    'charactercreatorsubtab',
    Subtab.IDENTITY,
  );

  return (
    <Box className="PreferencesMenu__Body">
      <Rail subtab={subtab} setSubtab={setSubtab} />
      <Box className="PreferencesMenu__Page">
        <CharacterCreatorSubtab subtab={subtab} />
      </Box>
      {!FULL_WIDTH.includes(subtab) ? <PreviewPane /> : null}
    </Box>
  );
};

const CharacterCreatorSubtab = (props: { subtab: Subtab }) => {
  const { subtab } = props;

  switch (subtab) {
    case Subtab.IDENTITY:
      return <SubtabIdentity />;
    case Subtab.VIRTUES:
      return <SubtabVirtues />;
    case Subtab.LOADOUT:
      return <SubtabLoadout />;
    case Subtab.FAMILIAR:
      return <SubtabFamiliar />;
    case Subtab.APPEARANCE:
      return <SubtabAppearance />;
    case Subtab.MARKINGS:
      return <SubtabMarkings />;
    case Subtab.DESCRIPTORS:
      return <SubtabDescriptors />;
    case Subtab.FLAVOR_TEXT:
      return <SubtabFlavorText />;
    case Subtab.CLASS:
      return <SubtabClass />;
    case Subtab.VILLAIN:
      return <SubtabVillain />;
    case Subtab.POLITICS:
      return <SubtabPolitics />;
  }
};
