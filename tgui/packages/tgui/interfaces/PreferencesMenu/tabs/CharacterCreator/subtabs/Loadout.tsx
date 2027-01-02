import { LoadingScreen } from 'interfaces/common/LoadingScreen';
import { useLoadoutItems } from 'pm/constant_data';
import type { AllPagesData } from 'pm/data';
import { searchItems } from 'pm/search';
import { NavButton } from 'pm/shell/NavButton';
import { useDeferredValue, useEffect, useMemo, useState } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackendStrict } from 'tgui/backend';
import { logger } from 'tgui/logging';
import { Box, Button, Input, Section } from 'tgui-core/components';
import { fetchRetry } from 'tgui-core/http';
import type {
  AllPagesData as CreatorData,
  LoadoutData,
  LoadoutItem,
  LoadoutState,
} from '../data';
import {
  compareCategories,
  compareItems,
  REMOVED_MEMORY,
  useRemovedMemory,
  withPlainDesc,
} from './Loadout/helpers';
import { ItemList } from './Loadout/ItemList';
import { OutfitPanel } from './Loadout/OutfitPanel';
import { SavedLoadouts } from './Loadout/SavedLoadouts';

const ALL_CATEGORY = 'All';
const SAVED_VIEW = 'Saved Loadouts';

export const SubtabLoadout = () => {
  const { data } = useBackendStrict<LoadoutData>();
  const [items, setItems] = useLoadoutItems();

  useEffect(() => {
    if (items) {
      return;
    }
    fetchRetry(resolveAsset('loadout.json'))
      .then((response) => response.json())
      .then((loaded: LoadoutItem[]) => setItems(loaded.map(withPlainDesc)))
      .catch((error) => {
        logger.log('Failed to fetch loadout.json', error);
      });
  }, []);

  if (!items || !data.loadout) {
    return (
      <Section fill>
        <LoadingScreen />
      </Section>
    );
  }

  return <LoadoutPage items={items} loadout={data.loadout} />;
};

const LoadoutPage = (props: {
  items: LoadoutItem[];
  loadout: LoadoutState;
}) => {
  const { loadout } = props;
  const { selected, usable_restricted, total_cost, max_points } = loadout;
  const { act, data } = useBackendStrict<CreatorData>();
  const { loaded_slot } = data;
  const [category, setCategory] = useState('');
  const [search, setSearch] = useState('');
  const [editing, setEditing] = useState<string | null>(null);
  const query = useDeferredValue(search);
  const removed = useRemovedMemory(loaded_slot, selected);

  const usableKey = usable_restricted.join('|');
  const items = useMemo(() => {
    const usable = new Set(usable_restricted);
    return props.items
      .filter((item) => !item.restricted || usable.has(item.name))
      .sort(compareItems);
  }, [props.items, usableKey]);
  const itemsByName = useMemo(
    () => new Map(props.items.map((item) => [item.name, item])),
    [props.items],
  );
  const categories = useMemo(
    () =>
      [...new Set(items.map((item) => item.category))].sort(compareCategories),
    [items],
  );

  const current = category || categories[0] || ALL_CATEGORY;
  const shown = useMemo(() => {
    if (query.trim()) {
      return searchItems(query, {
        items,
        getName: (item) => item.name,
        getDetails: (item) => [item.desc],
      });
    }
    return current === ALL_CATEGORY
      ? items
      : items.filter((item) => item.category === current);
  }, [items, query, current]);

  const picked = new Set(selected.map((pick) => pick.name));
  const counts: Record<string, number> = {};
  for (const name of picked) {
    const itemCategory = itemsByName.get(name)?.category;
    if (itemCategory) {
      counts[itemCategory] = (counts[itemCategory] ?? 0) + 1;
    }
  }

  const onToggle = (item: LoadoutItem) => {
    const isPicked = picked.has(item.name);
    if (!isPicked) {
      setEditing(item.name);
    }
    act('loadout_toggle_item', {
      name: item.name,
      restore: isPicked ? undefined : removed.get(item.name),
    });
  };

  const categoryButton = (name: string, count?: number) => (
    <NavButton
      key={name}
      variant="rail"
      selected={!search && current === name}
      onClick={() => {
        setCategory(name);
        setSearch('');
      }}
    >
      {name}
      {count ? <b>{count}</b> : null}
    </NavButton>
  );

  return (
    <div className="PreferencesMenu__Loadout">
      <LoadoutHeader loadout={loadout} />
      <div className="PreferencesMenu__Loadout__Categories">
        {categoryButton(SAVED_VIEW)}
        {categoryButton(ALL_CATEGORY, picked.size)}
        {categories.map((name) => categoryButton(name, counts[name]))}
      </div>
      <div className="PreferencesMenu__Loadout__List">
        {current === SAVED_VIEW && !search ? (
          <SavedLoadouts loadout={loadout} />
        ) : (
          <>
            <div className="PreferencesMenu__Loadout__Search">
              <Input
                fluid
                placeholder="Search items..."
                value={search}
                onChange={setSearch}
              />
            </div>
            <ItemList
              items={shown}
              picked={picked}
              pointsLeft={max_points - total_cost}
              resetKey={`${current}|${query}`}
              onToggle={onToggle}
            />
          </>
        )}
      </div>
      <OutfitPanel
        slot={loaded_slot}
        loadout={loadout}
        itemsByName={itemsByName}
        editing={editing}
        setEditing={setEditing}
      />
      <div className="PreferencesMenu__Loadout__Notes">
        <div>
          Free loadout items cannot be sold, smelted, or salvaged. Triumph items
          are exempt.
        </div>
        <div>
          Descriptions from the last {REMOVED_MEMORY} removed items are kept
          until you close this window.
        </div>
      </div>
    </div>
  );
};

const LoadoutHeader = (props: { loadout: LoadoutState }) => {
  const {
    selected,
    total_cost,
    max_points,
    total_triumph_cost,
    effective_triumph_cost,
    is_donator,
    triumph_discount,
    donator_bonus,
    can_revert,
  } = props.loadout;
  const { act, data } = useBackendStrict<AllPagesData>();
  const { triumphs } = data;
  const clearAll = {
    disabled: !selected.length,
    onClick: () => act('loadout_clear_all'),
    children: `Clear All (${selected.length})`,
  };

  return (
    <div className="PreferencesMenu__Loadout__Header">
      <Box bold color={total_cost >= max_points ? 'bad' : undefined}>
        Budget: {total_cost}/{max_points}
      </Box>
      <Box bold color={effective_triumph_cost > triumphs ? 'bad' : 'average'}>
        Triumphs:{' '}
        {triumph_discount > 0 && total_triumph_cost > 0 ? (
          <>
            {total_triumph_cost}{' '}
            <Box inline color="good">
              (-{Math.min(triumph_discount, total_triumph_cost)} free)
            </Box>
            {' = '}
          </>
        ) : null}
        {effective_triumph_cost}/{triumphs}
      </Box>
      {is_donator ? (
        <Box bold color="average">
          &#9733; Donator - +{donator_bonus} budget, {triumph_discount} TRI free
        </Box>
      ) : null}
      <div className="PreferencesMenu__Spacer" />
      {selected.length > 3 ? (
        <Button.Confirm confirmContent="Yes, clear all" {...clearAll} />
      ) : (
        <Button {...clearAll} />
      )}
      <Button disabled={!can_revert} onClick={() => act('loadout_revert')}>
        Revert
      </Button>
    </div>
  );
};
