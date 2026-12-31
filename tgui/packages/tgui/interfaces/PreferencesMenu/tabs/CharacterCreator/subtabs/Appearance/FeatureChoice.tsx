import { PrefRow } from 'pm/components';
import { usePopupId } from 'pm/popups';
import { CustomizerSelectTask } from 'pm/popups/CustomizerSelect';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import { Button } from 'tgui-core/components';
import { useCustomizerAct } from './FeatureRows';

export const FeatureChoice = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const [, setPopup] = usePopupId();

  return (
    <>
      {customizer.customizer_choices_enabled ? (
        <PrefRow.Pick
          label="Type"
          value={customizer.choices.name}
          onClick={() =>
            setPopup('CustomizerSelect', {
              customizer: customizer.type,
              task: CustomizerSelectTask.MainChoice,
            })
          }
        />
      ) : null}
      <FeatureChoiceAccessory customizer={customizer} />
      <FeatureChoiceSpecific customizer={customizer} />
    </>
  );
};

const FeatureChoiceAccessory = (props: { customizer: Customizer }) => {
  const { customizer } = props;
  const { choices } = customizer;
  const { accessory } = choices;
  const customizerAct = useCustomizerAct(customizer);
  const [, setPopup] = usePopupId();

  if (!accessory) {
    return null;
  }

  return (
    <>
      <PrefRow.Pick
        label="Style"
        value={accessory.name}
        onClick={() =>
          setPopup('CustomizerSelect', {
            customizer: customizer.type,
            task: CustomizerSelectTask.AccessoryChoice,
          })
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
