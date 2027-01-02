import { PrefRow } from 'pm/components';
import type {
  Customizer,
  CustomizerChoice,
} from 'pm/tabs/CharacterCreator/data';
import type { BooleanLike } from 'tgui-core/react';
import { FeatureExtraColor, useCustomizerAct } from '../FeatureRows';

export interface EyeCustomizer extends CustomizerChoice {
  eye_color: string;
  allows_heterochromia: BooleanLike;
  heterochromia: BooleanLike; // only show if allows_heterochromia
  second_color: string; // only show if heterochromia
}

export const FeatureChoiceEyes = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const { eye_color, second_color, allows_heterochromia, heterochromia } =
    customizer.choices as EyeCustomizer;

  return (
    <>
      <PrefRow.Color
        label="Eye Color"
        color={eye_color}
        onClick={() => customizerAct('eye_color')}
      />
      {allows_heterochromia ? (
        <PrefRow.Choice
          label="Heterochromia"
          options={['No', 'Yes']}
          selected={heterochromia ? 'Yes' : 'No'}
          onSelected={() => customizerAct('heterochromia')}
          extra={
            <FeatureExtraColor
              customizer={customizer}
              task="second_eye_color"
              color={second_color}
              hidden={!heterochromia}
            />
          }
        />
      ) : null}
    </>
  );
};
