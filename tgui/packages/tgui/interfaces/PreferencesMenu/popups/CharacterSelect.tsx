import { PrefPopupGuard } from 'pm/components';
import {
  type PopupData,
  registerPopup,
  usePopupBackend,
  usePopupId,
} from 'pm/popups';
import { useSearch } from 'pm/search';
import { type PropsWithChildren, useState } from 'react';
import { ReactSortable } from 'react-sortablejs';
import { Button, Icon, Input, Section, Stack } from 'tgui-core/components';

export type PopupCharacterSelectData = {
  slot: number;
  slots: Slot[];
  favorited_slots: number[];
} & PopupData;

export type Slot = {
  index: number;
  real_name: string | null; // null indicates nonexistent
  topjob: string | null; // null indicates nonexistent
  species: string | null; // null indicates nonexistent
};

const PopupCharacterSelect = () => {
  const { data } = usePopupBackend<PopupCharacterSelectData>();
  const { popup_data_ready, slots } = data;

  return (
    <PrefPopupGuard
      title="Selecting Character"
      loadingScreenText="Characters Loading..."
      width="80vw"
      height="80vh"
      dependencies={[popup_data_ready, slots]}
    >
      <PopupCharacterSelectInner />
    </PrefPopupGuard>
  );
};
// Register it
declare module 'pm/popups' {
  interface PopupRegistry {
    CharacterSelect: 'cs';
  }
}
registerPopup('CharacterSelect', 'cs', PopupCharacterSelect);

const PopupCharacterSelectInner = () => {
  const { act, data } = usePopupBackend<PopupCharacterSelectData>();
  const { favorited_slots, slots } = data;
  const [adv, setAdv] = useState(false);
  const [copying, setCopying] = useState<number | null>(null);

  const favorites: (Slot & { id: number })[] = [];
  const regular: Slot[] = [];

  // form two lists from favorited_slots and slots
  for (const slot of slots) {
    if (favorited_slots.includes(slot.index)) {
      favorites.push({ id: slot.index, ...slot });
    } else {
      regular.push(slot);
    }
  }

  // sort favorites by favorited_slot order
  favorites.sort(
    (a, b) =>
      favorited_slots.indexOf(a.index) - favorited_slots.indexOf(b.index),
  );

  const source = slots.find((slot) => slot.index === copying);

  const { query, setQuery, results } = useSearch({
    items: regular,
    getName: (s) => s.real_name,
  });

  return (
    <>
      {favorites.length ? (
        <Section
          title="Favorites"
          buttons={
            <Button
              icon="question"
              tooltip="Drag and drop to reorder. Advanced tasks that could harm these slots are disabled."
              tooltipPosition="bottom-end"
            />
          }
        >
          <ReactSortable
            list={favorites}
            setList={(list) => {
              // Only update on order change
              if (
                list.map((v) => v.id).join('') !==
                favorites.map((v) => v.id).join('')
              ) {
                const id_list: number[] = [];
                for (const slot of list) {
                  id_list.push(slot.index);
                }
                act('reorder_favorited_slots', { slots: id_list });
              }
            }}
          >
            {favorites.map((slot) => (
              <CharacterSlot
                key={slot.id}
                favorite
                showCopy={adv}
                slot={slot}
                source={source}
                setCopying={setCopying}
              />
            ))}
          </ReactSortable>
        </Section>
      ) : null}
      <Section
        title="Slots"
        buttons={
          <Stack align="center">
            <Stack.Item>
              <Input
                placeholder="Search..."
                onChange={(v) => setQuery(v)}
                value={query}
              />
            </Stack.Item>
            <Stack.Item>
              <Button.Checkbox
                checked={adv}
                selected={adv}
                tooltip="Unlock Slot Copy & Deletion"
                onClick={() => setAdv((v) => !v)}
              >
                <Icon name="unlock" mr={1} />
                <Icon name="copy" mr={1} />
                <Icon name="trash" />
              </Button.Checkbox>
            </Stack.Item>
          </Stack>
        }
      >
        <Stack fill vertical>
          {results.map((slot) => (
            <Stack.Item key={slot.index}>
              <CharacterSlot
                slot={slot}
                showCopy={adv}
                showHarm={adv}
                source={source}
                setCopying={setCopying}
              />
            </Stack.Item>
          ))}
        </Stack>
      </Section>
    </>
  );
};

const CharacterSlot = (props: {
  favorite?: boolean;
  slot: Slot;
  showCopy?: boolean;
  showHarm?: boolean;
  source?: Slot;
  setCopying: React.Dispatch<React.SetStateAction<number | null>>;
}) => {
  const {
    favorite,
    slot,
    showCopy = false,
    showHarm = false,
    source,
    setCopying,
  } = props;
  const [, setPopup] = usePopupId();
  const { act, data } = usePopupBackend<PopupCharacterSelectData>();
  const { slot: currentSlot } = data;
  const [confirming, setConfirming] = useState<'overwrite' | 'delete'>();
  const copying = source?.index === slot.index;

  const paste = () => {
    if (source) {
      act('copy_slot', { from: source.index, to: slot.index });
    }
  };

  if (showHarm && confirming === 'overwrite' && source) {
    return (
      <SlotConfirm
        confirmText="Confirm Overwrite"
        onCancel={() => setConfirming(undefined)}
        onConfirm={() => {
          setConfirming(undefined);
          paste();
        }}
      >
        Overwrite slot {slot.index} (<b>{slot.real_name}</b>) with slot{' '}
        {source.index} (<b>{source.real_name || 'No Data'}</b>)? This is
        irreversible.
      </SlotConfirm>
    );
  }

  if (showHarm && confirming === 'delete') {
    return (
      <SlotConfirm
        confirmText="Confirm DELETION"
        onCancel={() => setConfirming(undefined)}
        onConfirm={() => {
          setConfirming(undefined);
          act('delete_slot', { index: slot.index });
        }}
      >
        Delete slot {slot.index} (<b>{slot.real_name}</b>)? This is
        irreversible.
      </SlotConfirm>
    );
  }

  return (
    <Section>
      <Stack align="center">
        <Stack.Item basis="60%">
          <Stack align="center">
            {favorite ? (
              <Stack.Item>
                <Icon name="grip-vertical" />
              </Stack.Item>
            ) : null}
            <Stack.Item bold={currentSlot === slot.index}>
              {slot.index}
            </Stack.Item>
            <Stack.Item
              basis="60%"
              bold={currentSlot === slot.index}
              fontSize={1.2}
              style={
                currentSlot === slot.index
                  ? { textDecoration: 'underline' }
                  : undefined
              }
            >
              {slot.real_name || 'No Data'}
              {slot.topjob ? ` - ${slot.topjob}` : null}
            </Stack.Item>
          </Stack>
        </Stack.Item>
        <Stack.Item>{slot.species || 'No Data'}</Stack.Item>
        <Stack.Item grow />
        <Stack.Item>
          <Button
            onClick={() => {
              setPopup(null);
              act('changeslot_index', { index: slot.index });
            }}
          >
            Load
          </Button>
        </Stack.Item>
        {showCopy ? (
          <Stack.Item>
            <Button
              icon={copying ? 'copy' : 'copy-o'}
              selected={copying}
              tooltip="Copy"
              onClick={() => setCopying(copying ? null : slot.index)}
            />
          </Stack.Item>
        ) : null}
        {showHarm ? (
          <Stack.Item>
            <Button
              icon="paste-o"
              tooltip="Paste"
              disabled={!source || copying}
              onClick={() =>
                slot.real_name ? setConfirming('overwrite') : paste()
              }
            />
          </Stack.Item>
        ) : null}
        <Stack.Item>
          <Button
            icon={favorite ? 'star' : 'star-o'}
            selected={favorite}
            onClick={() =>
              act(favorite ? 'unfavorite_slot' : 'favorite_slot', {
                index: slot.index,
              })
            }
          />
        </Stack.Item>
        {showHarm ? (
          <Stack.Item>
            <Button
              icon="trash"
              tooltip="Delete"
              disabled={currentSlot === slot.index || !slot.real_name}
              onClick={() => setConfirming('delete')}
            />
          </Stack.Item>
        ) : null}
      </Stack>
    </Section>
  );
};

const SlotConfirm = (
  props: PropsWithChildren<{
    confirmText: string;
    onCancel: () => void;
    onConfirm: () => void;
  }>,
) => {
  const { children, confirmText, onCancel, onConfirm } = props;

  return (
    <Section>
      <Stack align="center">
        <Stack.Item grow>{children}</Stack.Item>
        <Stack.Item>
          <Button color="bad" onClick={onConfirm}>
            {confirmText}
          </Button>
        </Stack.Item>
        <Stack.Item>
          <Button onClick={onCancel}>Get Me Outta Here</Button>
        </Stack.Item>
      </Stack>
    </Section>
  );
};
