import {
  type ConstantSpriteAccessory,
  useConstantPrefs,
} from 'pm/constant_data';
import type { Path } from 'pm/data';
import type { Customizer } from 'pm/tabs/CharacterCreator/data';
import { useEffect, useMemo, useRef } from 'react';
import { useCustomizerAct } from './FeatureRows';

export type Style = ConstantSpriteAccessory & { path: Path };

export const useStyles = (customizer: Customizer) => {
  const [constantData] = useConstantPrefs();
  const customizerAct = useCustomizerAct(customizer);
  const { type, accessory } = customizer.choices;
  const selected = accessory?.type ?? null;
  const latest = useRef(selected);

  useEffect(() => {
    latest.current = selected;
  }, [selected]);

  const styles = useMemo<Style[]>(
    () =>
      constantData?.customizer_choices[type]?.sprite_accessories?.map(
        (path) => ({ path, ...constantData.sprite_accessories[path] }),
      ) ?? [],
    [constantData, type],
  );

  const pick = (path: Path) => {
    if (path !== latest.current) {
      latest.current = path;
      customizerAct('change_accessory', { value: path });
    }
  };

  const step = (by: number, within: Style[] = styles) => {
    if (!within.length) {
      return;
    }
    const index = within.findIndex((style) => style.path === latest.current);
    const next = index < 0 ? 0 : (index + by + within.length) % within.length;
    pick(within[next].path);
  };

  return { styles, selected, step, pick };
};
