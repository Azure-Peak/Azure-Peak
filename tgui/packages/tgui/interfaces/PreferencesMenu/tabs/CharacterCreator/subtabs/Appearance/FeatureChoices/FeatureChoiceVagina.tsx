import { PrefRow } from 'pm/components';
import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import type { BooleanLike } from 'tgui-core/react';
import { useCustomizerAct } from '../FeatureRows';

export interface VaginaCustomizer extends CustomizerChoice {
  fertility: BooleanLike;
}

export const FeatureChoiceVagina = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const { fertility } = customizer.choices as VaginaCustomizer;

  return (
    <PrefRow.Choice
      label="Fertility"
      options={['Sterile', 'Fertile']}
      selected={fertility ? 'Fertile' : 'Sterile'}
      onSelected={() => customizerAct('fertile')}
    />
  );
};
