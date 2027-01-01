import { PrefRow } from 'pm/components';
import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import type { BooleanLike } from 'tgui-core/react';
import { FeatureDropdown, useCustomizerAct } from '../FeatureRows';

export interface PenisCustomizer extends CustomizerChoice {
  penis_size: string;
  penis_functional: BooleanLike;
  sheath_type: string;
}

export const FeatureChoicePenis = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const { penis_size, penis_functional, sheath_type } =
    customizer.choices as PenisCustomizer;

  return (
    <>
      <FeatureDropdown
        customizer={customizer}
        label="Penis Size"
        task="penis_size"
        options="penis_size"
        selected={penis_size}
      />
      <PrefRow.Choice
        label="Functional"
        options={['No', 'Yes']}
        selected={penis_functional ? 'Yes' : 'No'}
        onSelected={() => customizerAct('functional')}
      />
      <FeatureDropdown
        customizer={customizer}
        label="Sheath"
        task="sheath_type"
        options="sheath_type"
        selected={sheath_type}
      />
    </>
  );
};
