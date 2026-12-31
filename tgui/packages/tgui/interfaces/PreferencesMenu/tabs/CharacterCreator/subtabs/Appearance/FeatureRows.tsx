import { ColorButton, ensureColorHash, PrefRow } from 'pm/components';
import { type FeatureOption, useConstantPrefs } from 'pm/constant_data';
import type { Color } from 'pm/data';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import type { ReactNode } from 'react';
import { useBackendStrict } from 'tgui/backend';

export const useCustomizerAct = (customizer: Customizer) => {
  const { act } = useBackendStrict();

  return (task: string, params?: Record<string, unknown>) =>
    act('change_customizer', {
      customizer: customizer.type,
      customizer_task: task,
      ...params,
    });
};

type FeatureDropdownProps = {
  customizer: Customizer;
  label: string;
  task: string;
  options: FeatureOption;
  selected: string;
  extra?: ReactNode;
};

export const FeatureDropdown = (props: FeatureDropdownProps) => {
  const { customizer, label, task, options, selected, extra } = props;
  const [constantData] = useConstantPrefs();
  const customizerAct = useCustomizerAct(customizer);

  return (
    <PrefRow.Dropdown
      label={label}
      options={constantData?.feature_options[options] ?? []}
      selected={selected}
      onSelected={(value) => customizerAct(task, { value })}
      extra={extra}
    />
  );
};

type FeatureExtraColorProps = {
  customizer: Customizer;
  task: string;
  color: Color;
  hidden: boolean;
};

export const FeatureExtraColor = (props: FeatureExtraColorProps) => {
  const { customizer, task, color, hidden } = props;
  const customizerAct = useCustomizerAct(customizer);

  return (
    <ColorButton
      backgroundColor={color}
      tooltip={ensureColorHash(color)}
      style={hidden ? { visibility: 'hidden' } : undefined}
      onClick={() => customizerAct(task)}
    />
  );
};
