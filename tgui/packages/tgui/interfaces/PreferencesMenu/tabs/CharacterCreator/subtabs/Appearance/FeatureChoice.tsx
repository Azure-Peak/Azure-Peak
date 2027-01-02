import { PrefRow } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import { Button } from 'tgui-core/components';
import { useCustomizerAct } from './FeatureRows';
import { useStyles } from './useStyles';

type FeatureChoiceProps = {
  customizer: Customizer;
  onPickStyle: () => void;
};

export const FeatureChoice = (props: FeatureChoiceProps) => {
  const { customizer, onPickStyle } = props;

  return (
    <>
      {customizer.customizer_choices_enabled ? (
        <FeatureChoiceType customizer={customizer} />
      ) : null}
      <FeatureChoiceAccessory
        customizer={customizer}
        onPickStyle={onPickStyle}
      />
      <FeatureChoiceSpecific customizer={customizer} />
    </>
  );
};

const FeatureChoiceType = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const [constantData] = useConstantPrefs();
  const customizerAct = useCustomizerAct(customizer);
  const choices = constantData?.customizers[customizer.type]?.choices ?? [];

  return (
    <PrefRow.Dropdown
      label="Type"
      displayText={customizer.choices.name}
      selected={customizer.choices.type}
      options={choices.map((value) => ({
        value,
        displayText: constantData?.customizer_choices[value]?.name,
      }))}
      onSelected={(value) => {
        if (value !== customizer.choices.type) {
          customizerAct('change_choice', { value });
        }
      }}
    />
  );
};

const FeatureChoiceAccessory = (props: FeatureChoiceProps) => {
  const { customizer, onPickStyle } = props;
  const { choices } = customizer;
  const { accessory } = choices;
  const customizerAct = useCustomizerAct(customizer);
  const { step } = useStyles(customizer);

  if (!accessory) {
    return null;
  }

  return (
    <>
      <PrefRow.Pick
        label="Style"
        value={accessory.name}
        onClick={onPickStyle}
        onStep={step}
        stepBlocked={
          choices.has_custom_hair ? 'Clear your custom hair first' : undefined
        }
        extra={
          accessory.colors ? (
            <Button
              icon="rotate-left"
              tooltip="Reset Colors"
              onClick={() => customizerAct('reset_colors')}
            />
          ) : null
        }
      />
      {accessory.colors?.map((c) => (
        <PrefRow.Color
          key={c.index}
          label={c.name}
          color={c.color}
          onClick={() => customizerAct('acc_color', { color_index: c.index })}
        />
      ))}
    </>
  );
};

// INSTRUCTIONS FOR DOWNSTREAM: You should be able to safely put new files in
// the FeatureChoices folder, just make sure their name and export match the
// template you set on your feature datum

const requireFeatureChoice = require.context('./FeatureChoices');

const FeatureChoiceSpecific = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const { choices } = customizer;

  // almost wholesale ripped from routes.tsx
  const name = choices.template;
  const interfacePathBuilders = [
    (name: string) => `./${name}.tsx`,
    (name: string) => `./${name}.jsx`,
    (name: string) => `./${name}.js`,
    (name: string) => `./${name}/index.tsx`,
    (name: string) => `./${name}/index.jsx`,
    (name: string) => `./${name}/index.js`,
  ];

  let esModule: any;
  while (!esModule && interfacePathBuilders.length > 0) {
    const interfacePathBuilder = interfacePathBuilders.shift()!;
    const interfacePath = interfacePathBuilder(name);
    try {
      esModule = requireFeatureChoice(interfacePath);
    } catch (err: any) {
      if (err.code !== 'MODULE_NOT_FOUND') {
        throw err;
      }
    }
  }

  if (!esModule) {
    return null;
  }

  const Component = esModule[name];
  if (!Component) {
    return null;
  }

  return <Component customizer={customizer} />;
};
