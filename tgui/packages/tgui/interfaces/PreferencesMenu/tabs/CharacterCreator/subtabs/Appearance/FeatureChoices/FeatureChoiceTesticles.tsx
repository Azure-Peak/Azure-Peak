import { PrefRow } from 'pm/components';
import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import type { BooleanLike } from 'tgui-core/react';
import { FeatureDropdown, useCustomizerAct } from '../FeatureRows';

export interface TesticleCustomizer extends CustomizerChoice {
  can_customize_size: BooleanLike;
  ball_size: string;
  virile: BooleanLike;
}

export const FeatureChoiceTesticles = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const { can_customize_size, ball_size, virile } =
    customizer.choices as TesticleCustomizer;

  return (
    <>
      {can_customize_size ? (
        <FeatureDropdown
          customizer={customizer}
          label="Ball Size"
          task="ball_size"
          options="ball_size"
          selected={ball_size}
        />
      ) : null}
      <PrefRow.Choice
        label="Virile"
        options={['Sterile', 'Virile']}
        selected={virile ? 'Virile' : 'Sterile'}
        onSelected={() => customizerAct('virile')}
      />
    </>
  );
};
