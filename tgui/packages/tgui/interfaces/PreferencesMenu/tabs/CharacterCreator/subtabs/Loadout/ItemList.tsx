import { useIncrementalLimit } from 'interfaces/common/IncrementalList';
import type { LoadoutItem } from 'pm/tabs/CharacterCreator/data';
import { classes } from 'tgui-core/react';
import { ItemIcon, TintFilters } from './ItemIcon';

type ItemListProps = {
  items: LoadoutItem[];
  picked: Set<string>;
  pointsLeft: number;
  resetKey: string;
  onToggle: (item: LoadoutItem) => void;
};

export const ItemList = (props: ItemListProps) => {
  const { items, picked, pointsLeft, resetKey, onToggle } = props;
  const { limit, sentinel } = useIncrementalLimit(items.length, resetKey);
  const shown = items.slice(0, limit);

  return (
    <div key={resetKey} className="PreferencesMenu__Loadout__Items">
      <TintFilters items={shown} />
      {items.length ? null : (
        <div className="PreferencesMenu__Loadout__Empty">No items found.</div>
      )}
      {shown.map((item) => {
        const isPicked = picked.has(item.name);
        return (
          <button
            key={item.name}
            type="button"
            aria-pressed={isPicked}
            className={classes([
              'PreferencesMenu__Loadout__Item',
              isPicked && 'PreferencesMenu__Loadout__Item--picked',
              !isPicked &&
                item.cost > pointsLeft &&
                'PreferencesMenu__Loadout__Item--unaffordable',
            ])}
            data-hint-clipped={item.desc}
            onClick={() => onToggle(item)}
          >
            <ItemIcon layers={item.preview_layers} />
            <span className="PreferencesMenu__Loadout__Name">{item.name}</span>
            <span className="PreferencesMenu__Loadout__Cost">
              {item.triumph_cost ? <b>{item.triumph_cost} tri</b> : null}
              {item.cost}pt
            </span>
            <span className="PreferencesMenu__Loadout__Desc">{item.desc}</span>
          </button>
        );
      })}
      {sentinel}
    </div>
  );
};
