import { useSeen } from 'interfaces/common/IncrementalList';
import type { LoadoutItem } from 'pm/tabs/CharacterCreator/data';
import { DmIcon } from 'tgui-core/components';

const tintKey = (color: string | null): string | null => {
  if (!color) {
    return null;
  }
  let hex = color.replace(/^#/, '').toLowerCase();
  if (hex.length === 3 || hex.length === 4) {
    hex = hex.replace(/./g, '$&$&');
  }
  return /^[0-9a-f]{6}([0-9a-f]{2})?$/.test(hex) ? hex : null;
};

export const TintFilters = (props: { items: LoadoutItem[] }) => {
  const keys = new Set(
    props.items
      .flatMap((item) => item.preview_layers ?? [])
      .map((layer) => tintKey(layer.color))
      .filter((key): key is string => !!key),
  );

  return (
    <svg width={0} height={0} style={{ position: 'absolute' }}>
      {[...keys].map((key) => {
        const [r, g, b, a = 1] = (key.match(/../g) || []).map(
          (pair) => parseInt(pair, 16) / 255,
        );
        return (
          <filter
            key={key}
            id={`loadout-tint-${key}`}
            colorInterpolationFilters="sRGB"
          >
            <feColorMatrix
              type="matrix"
              values={`${r} 0 0 0 0 0 ${g} 0 0 0 0 0 ${b} 0 0 0 0 0 ${a} 0`}
            />
          </filter>
        );
      })}
    </svg>
  );
};

export const ItemIcon = (props: { layers: LoadoutItem['preview_layers'] }) => {
  const { seen, ref } = useSeen();

  return (
    <div ref={ref} className="PreferencesMenu__Loadout__Icon">
      {seen
        ? props.layers?.map((layer) => {
            const key = tintKey(layer.color);
            return (
              <DmIcon
                key={layer.icon_state}
                icon={layer.icon}
                icon_state={layer.icon_state}
                position="absolute"
                top={0}
                left={0}
                width="32px"
                height="32px"
                style={
                  key ? { filter: `url(#loadout-tint-${key})` } : undefined
                }
              />
            );
          })
        : null}
    </div>
  );
};
