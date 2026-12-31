import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import { FeatureDropdown } from '../FeatureRows';

export interface BreastsCustomizer extends CustomizerChoice {
  breast_size: string;
}

export const FeatureChoiceBreasts = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const { breast_size } = customizer.choices as BreastsCustomizer;

  return (
    <FeatureDropdown
      customizer={customizer}
      label="Breast Size"
      task="breast_size"
      options="breast_size"
      selected={breast_size}
    />
  );
};
