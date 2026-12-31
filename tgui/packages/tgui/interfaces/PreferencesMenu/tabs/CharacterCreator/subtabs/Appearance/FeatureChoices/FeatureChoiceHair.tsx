import { PrefRow } from 'pm/components';
import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import type { BooleanLike } from 'tgui-core/react';
import {
  FeatureDropdown,
  FeatureExtraColor,
  useCustomizerAct,
} from '../FeatureRows';

export interface HairCustomizer extends CustomizerChoice {
  allow_hair_color: BooleanLike;
  hair_color: string;
  natural_color: string; // only display if natgrad != null && natgrad != "None"
  dye_color: string; // only display if dyegrad != null && dyegrad != "None"
  natgrad: string | null; // null indicates no gradient
  dyegrad: string | null; // null indicates no gradient
}

export const FeatureChoiceHair = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const {
    allow_hair_color,
    hair_color,
    natural_color,
    dye_color,
    natgrad,
    dyegrad,
  } = customizer.choices as HairCustomizer;

  if (!allow_hair_color) {
    return null;
  }

  return (
    <>
      <PrefRow.Color
        label="Hair Color"
        color={hair_color}
        onClick={() => customizerAct('hair_color')}
      />
      {natgrad !== null ? (
        <FeatureDropdown
          customizer={customizer}
          label="Natural Gradient"
          task="natural_gradient"
          options="gradient"
          selected={natgrad}
          extra={
            <FeatureExtraColor
              customizer={customizer}
              task="natural_gradient_color"
              color={natural_color}
              hidden={natgrad === 'None'}
            />
          }
        />
      ) : null}
      {dyegrad !== null ? (
        <FeatureDropdown
          customizer={customizer}
          label="Dye Gradient"
          task="dye_gradient"
          options="gradient"
          selected={dyegrad}
          extra={
            <FeatureExtraColor
              customizer={customizer}
              task="dye_gradient_color"
              color={dye_color}
              hidden={dyegrad === 'None'}
            />
          }
        />
      ) : null}
    </>
  );
};
