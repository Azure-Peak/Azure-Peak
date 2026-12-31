import { PrefRow } from 'pm/components';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import { Button } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { useCustomizerAct } from '../FeatureRows';
import { FeatureChoiceHair, type HairCustomizer } from './FeatureChoiceHair';

export interface HairHeadCustomizer extends HairCustomizer {
  has_custom_hair: BooleanLike;
}

export const FeatureChoiceHairHead = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const customizerAct = useCustomizerAct(customizer);
  const { allow_hair_color, has_custom_hair } =
    customizer.choices as HairHeadCustomizer;

  if (!allow_hair_color) {
    // currently this just also renders null but we want to make sure that
    // the parent gets it's behavior
    return <FeatureChoiceHair {...props} />;
  }

  return (
    <>
      {/* a little unusual but this is valid */}
      <FeatureChoiceHair {...props} />
      <PrefRow.Pick
        label="Custom Hair"
        value="Customize Hair"
        onClick={() => customizerAct('custom_hair_editor')}
        extra={
          <Button
            icon="times"
            tooltip="Clear"
            disabled={!has_custom_hair}
            onClick={() => customizerAct('custom_hair_clear')}
          />
        }
      />
    </>
  );
};
