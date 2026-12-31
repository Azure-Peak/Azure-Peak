import { type CSSProperties, useEffect, useRef, useState } from 'react';
import {
  Box,
  DmIcon,
  Icon,
  Input,
  Table,
  TextArea,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useIncrementalLimit, useSeen } from './common/IncrementalList';
import {
  BUTTON_BG,
  compactButtonStyle,
  FONT_BODY,
  FONT_HEAD,
  FONT_SMALL,
  FONT_TITLE,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  PARCHMENT_SHADOW,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
  TITLE,
  tocLinkStyle,
} from './common/parchment';

type PreviewLayer = {
  icon: string;
  icon_state: string;
  color: string | null;
};

type LoadoutItem = {
  name: string;
  desc: string;
  category: string;
  cost: number;
  triumph_cost: number | null;
  color_channels: string[];
  preview_layers: PreviewLayer[] | null;
};

const ITEM_ICON_SIZE = '32px';
const ALL_CATEGORY = 'All';
const SAVED_VIEW = 'Saved Loadouts';
const REMOVED_MEMORY = 5;
const CATEGORY_SIDEBAR_WIDTH = '150px';
const WINDOW_WIDTH = 900;
const WINDOW_HEIGHT = 600;
const CATEGORY_ORDER = [
  'Hats',
  'Cloaks',
  'Shirts',
  'Pants',
  'Shoes',
  'Accessories',
  'Jewelry',
  'Tools',
  'Caparison',
  'Misc',
  'Triumphs',
  'Donator',
];

const ACTIVE_BG = 'var(--p-tab-active-bg)';
const CARD_BG = 'var(--p-card-bg)';

const categoryRank = (category: string) => {
  const rank = CATEGORY_ORDER.indexOf(category);
  return rank === -1 ? CATEGORY_ORDER.length : rank;
};

const compareCategories = (a: string, b: string) =>
  categoryRank(a) - categoryRank(b) || a.localeCompare(b);

const layoutStyle: CSSProperties = {
  display: 'flex',
  flexDirection: 'column',
  height: '100%',
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: INK,
};

const toolbarStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '8px 10px',
  borderBottom: `1px solid ${INK_FAINT}`,
};

const sidebarStyle: CSSProperties = {
  flex: `0 0 ${CATEGORY_SIDEBAR_WIDTH}`,
  overflowY: 'auto',
  borderRight: `1px solid ${INK_FAINT}`,
};

const categoryLinkStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  display: 'flex',
  justifyContent: 'space-between',
  fontSize: FONT_BODY,
  padding: '3px 8px',
});

const toggleStyle = (active: boolean): CSSProperties => ({
  ...inkButtonStyle({ color: active ? INK : INK_SOFT }),
  background: active ? ACTIVE_BG : BUTTON_BG,
  whiteSpace: 'nowrap',
});

const headerCellStyle: CSSProperties = {
  color: SEAL_AMBER,
  fontSize: FONT_SMALL,
  fontWeight: 'bold',
  textTransform: 'uppercase',
  letterSpacing: '0.05em',
  borderBottom: `1px solid ${INK_FAINT}`,
  padding: '6px 6px 2px 6px',
};

const dividerCellStyle: CSSProperties = {
  color: TITLE,
  fontSize: FONT_TITLE,
  fontWeight: 'bold',
  borderBottom: `1px solid ${INK_FAINT}`,
  padding: '10px 6px 2px 6px',
};

const previewBoxStyle: CSSProperties = {
  background: BUTTON_BG,
  border: `1px solid ${INK_FAINT}`,
  borderRadius: '2px',
  padding: '1px 4px',
};

const footerStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '10px',
  padding: '6px 10px',
  borderTop: `1px solid ${INK_FAINT}`,
};

const noteStyle: CSSProperties = {
  color: INK_SOFT,
  fontSize: FONT_SMALL,
  fontStyle: 'italic',
};

const savedLinkWrapStyle: CSSProperties = {
  borderBottom: `1px solid ${INK_FAINT}`,
  marginBottom: '4px',
};

const savedActionsStyle: CSSProperties = {
  display: 'flex',
  gap: '4px',
  justifyContent: 'flex-end',
};

const dyeBarStyle: CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'center',
  gap: '6px',
  padding: '5px 10px',
  borderBottom: `1px solid ${INK_FAINT}`,
};

const dyeLabelStyle: CSSProperties = {
  color: SEAL_AMBER,
  fontSize: FONT_SMALL,
  fontWeight: 'bold',
  textTransform: 'uppercase',
  letterSpacing: '0.05em',
};

const DYE_CHANNELS = [
  { channel: 'primary', label: 'Color' },
  { channel: 'detail', label: 'Detail' },
  { channel: 'altdetail', label: 'Alt' },
];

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

const TintFilters = (props: { keys: string[] }) => (
  <svg width={0} height={0} style={{ position: 'absolute' }}>
    {props.keys.map((key) => {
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

const ItemIcon = (props: { layers: PreviewLayer[] | null }) => {
  const { seen, ref } = useSeen();

  return (
    <Box
      position="relative"
      width={ITEM_ICON_SIZE}
      height={ITEM_ICON_SIZE}
      mr={0.5}
      style={{ flexShrink: 0 }}
    >
      <div ref={ref} style={{ height: '100%' }}>
        {seen &&
          props.layers?.map((layer) => {
            const key = tintKey(layer.color);
            return (
              <DmIcon
                key={layer.icon_state}
                icon={layer.icon}
                icon_state={layer.icon_state}
                position="absolute"
                top={0}
                left={0}
                width={ITEM_ICON_SIZE}
                height={ITEM_ICON_SIZE}
                style={
                  key ? { filter: `url(#loadout-tint-${key})` } : undefined
                }
              />
            );
          })}
      </div>
    </Box>
  );
};

type SelectedItem = {
  name: string;
  color: string | null;
  detail_color: string | null;
  altdetail_color: string | null;
  custom_name: string | null;
  custom_name_parsed: string | null;
  custom_desc: string | null;
  custom_desc_parsed: string | null;
};

type SavedLoadout = {
  name: string;
  count: number;
  cost: number;
};

type Data = {
  // Static
  categories: string[];
  items: LoadoutItem[];
  max_points: number;
  is_donator: boolean;
  triumph_discount: number;
  donator_bonus: number;
  // Dynamic
  selected: SelectedItem[];
  total_cost: number;
  total_triumph_cost: number;
  effective_triumph_cost: number;
  player_triumphs: number;
  brush_color: string | null;
  can_undo: boolean;
  saved_loadouts: (SavedLoadout | null)[];
};

export const LoadoutMenu = () => {
  const { data } = useBackend<Data>();

  if (!data.categories || !data.items) {
    return (
      <Window width={WINDOW_WIDTH} height={WINDOW_HEIGHT} theme="parchment">
        <Window.Content>
          <div
            style={{
              ...layoutStyle,
              alignItems: 'center',
              justifyContent: 'center',
              fontSize: FONT_HEAD,
            }}
          >
            Loading loadout data...
          </div>
        </Window.Content>
      </Window>
    );
  }

  return (
    <Window width={WINDOW_WIDTH} height={WINDOW_HEIGHT} theme="parchment">
      <Window.Content>
        <LoadoutDisplay />
      </Window.Content>
    </Window>
  );
};

/** Small inline color swatch */
const ColorSwatch = (props: {
  color: string;
  size?: number;
  selected?: boolean;
  onClick?: () => void;
}) => (
  <Box
    inline
    style={{
      width: `${(props.size || 0.9) * 12}px`,
      height: `${(props.size || 0.9) * 12}px`,
      marginLeft: '3px',
      backgroundColor: props.color,
      display: 'inline-block',
      border: `1px solid ${INK_SOFT}`,
      borderRadius: '2px',
      verticalAlign: 'middle',
      cursor: props.onClick ? 'pointer' : undefined,
      outline: props.selected ? `2px solid ${INK}` : undefined,
      outlineOffset: '1px',
    }}
    onClick={props.onClick}
  />
);

/** Clickable color link: swatch + label, clicking opens the color picker modal */
const ColorLink = (props: {
  label: string;
  currentColor: string | null;
  channel: string;
  itemName: string;
}) => {
  const { act, data } = useBackend<Data>();
  const { label, currentColor, channel, itemName } = props;
  const brushLoaded = !!data.brush_color;

  return (
    <Box inline mr={1.5}>
      <Box
        inline
        style={{
          cursor: brushLoaded ? 'copy' : 'pointer',
          outline: brushLoaded ? `1px dashed ${SEAL_GREEN}` : undefined,
          outlineOffset: '2px',
        }}
        onClick={(e: React.MouseEvent) => {
          e.stopPropagation();
          act(brushLoaded ? 'paint' : 'set_color', { name: itemName, channel });
        }}
      >
        <Box inline color={INK_SOFT} mr={0.5}>
          {label}:
        </Box>
        {currentColor ? (
          <ColorSwatch color={currentColor} size={1} />
        ) : (
          <Box inline italic color={INK_SOFT}>
            None
          </Box>
        )}
      </Box>
      {currentColor && (
        <Box
          inline
          color={SEAL_RED}
          ml={0.5}
          fontSize={FONT_SMALL}
          style={{ cursor: 'pointer' }}
          onClick={(e: React.MouseEvent) => {
            e.stopPropagation();
            act('set_color', { name: itemName, channel, clear: true });
          }}
        >
          &#x2715;
        </Box>
      )}
    </Box>
  );
};

/** Two-line tweak row for a selected item: colors on line 1, name/desc on line 2 */
const TweakRow = (props: {
  itemName: string;
  meta: SelectedItem | undefined;
  colorChannels: string[];
  preview: boolean;
}) => {
  const { itemName, meta, colorChannels, preview } = props;
  const { act } = useBackend<Data>();

  const [localName, setLocalName] = useState(meta?.custom_name || '');
  const [localDesc, setLocalDesc] = useState(meta?.custom_desc || '');

  const commitName = (val: string) => {
    act('set_custom_name', { name: itemName, custom_name: val });
  };

  const commitDesc = (val: string) => {
    act('set_custom_desc', { name: itemName, custom_desc: val });
  };

  return (
    <Table.Row>
      <Table.Cell colSpan={3}>
        <Box
          ml={1.2}
          pl={0.75}
          py={0.3}
          style={{
            background: CARD_BG,
            borderLeft: `2px solid ${SEAL_GREEN}`,
          }}
        >
          {/* Line 1: Color channels */}
          <Box mb={0.3}>
            <ColorLink
              label="Color"
              currentColor={meta?.color || null}
              channel="primary"
              itemName={itemName}
            />
            {colorChannels.includes('detail') && (
              <ColorLink
                label="Detail"
                currentColor={meta?.detail_color || null}
                channel="detail"
                itemName={itemName}
              />
            )}
            {colorChannels.includes('altdetail') && (
              <ColorLink
                label="Alt"
                currentColor={meta?.altdetail_color || null}
                channel="altdetail"
                itemName={itemName}
              />
            )}
          </Box>
          {/* Line 2: Custom name */}
          <Box>
            <Box inline mr={1}>
              <Box inline color={INK_SOFT} mr={0.5}>
                Name:
              </Box>
              {preview ? (
                <Box
                  as="span"
                  style={previewBoxStyle}
                  // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                  dangerouslySetInnerHTML={{
                    // yes yes i know. this is output from the markdown processor and is presanitized
                    __html: meta?.custom_name_parsed,
                  }}
                />
              ) : (
                <Input
                  width="200px"
                  maxLength={64}
                  placeholder="Custom name..."
                  value={localName}
                  onChange={(val) => setLocalName(val)}
                  onEnter={(val) => commitName(val)}
                  onBlur={(val) => commitName(val)}
                />
              )}
            </Box>
          </Box>
          {/* Line 3: Custom desc (full width textarea) */}
          <Box mt={0.3}>
            <Box color={INK_SOFT} mb={0.3}>
              Description (max 1024 chars):
            </Box>
            {preview ? (
              <Box
                style={previewBoxStyle}
                overflowY="scroll"
                height="60px"
                // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
                dangerouslySetInnerHTML={{
                  // yes yes i know. this is output from the markdown processor and is presanitizeda
                  __html: meta?.custom_desc_parsed,
                }}
              />
            ) : (
              <TextArea
                fluid
                maxLength={1024}
                height="60px"
                placeholder="Custom description..."
                value={localDesc}
                onChange={(val) => setLocalDesc(val)}
                onBlur={(val) => commitDesc(val)}
                dontUseTabForIndent
              />
            )}
          </Box>
        </Box>
      </Table.Cell>
    </Table.Row>
  );
};

/** Clear All button with inline "Are you sure?" confirmation for 4+ items */
const ClearAllButton = (props: { selectedCount: number }) => {
  const { act } = useBackend<Data>();
  const [confirming, setConfirming] = useState(false);
  const needsConfirm = props.selectedCount > 3;

  if (props.selectedCount === 0) {
    return null;
  }

  if (confirming) {
    return (
      <Box inline nowrap>
        <Box inline bold color={SEAL_RED} mr={1}>
          Are you sure?
        </Box>
        <button
          type="button"
          style={inkButtonStyle({ color: SEAL_RED })}
          onClick={() => {
            act('clear_all');
            setConfirming(false);
          }}
        >
          <Icon name="trash" mr={0.5} />
          Yes, clear all
        </button>
        <button
          type="button"
          style={{ ...inkButtonStyle(), marginLeft: '4px' }}
          onClick={() => setConfirming(false)}
        >
          Cancel
        </button>
      </Box>
    );
  }

  return (
    <button
      type="button"
      style={{ ...inkButtonStyle({ color: SEAL_RED }), whiteSpace: 'nowrap' }}
      onClick={() => {
        if (needsConfirm) {
          setConfirming(true);
        } else {
          act('clear_all');
        }
      }}
    >
      <Icon name="trash" mr={0.5} />
      Clear All ({props.selectedCount})
    </button>
  );
};

const ListDivider = (props: { label: string }) => (
  <Table.Row>
    <Table.Cell colSpan={3} style={dividerCellStyle}>
      {props.label}
    </Table.Cell>
  </Table.Row>
);

const CategoryLink = (props: {
  label: string;
  count: number;
  active: boolean;
  onClick: () => void;
  style?: CSSProperties;
}) => (
  <button
    type="button"
    className="toc-link"
    style={{ ...categoryLinkStyle(props.active), ...props.style }}
    onClick={props.onClick}
  >
    <span>{props.label}</span>
    {props.count > 0 && (
      <span style={{ color: SEAL_GREEN, fontWeight: 'bold' }}>
        {props.count}
      </span>
    )}
  </button>
);

const ToggleButton = (props: {
  label: string;
  active: boolean;
  onClick: () => void;
}) => (
  <button
    type="button"
    style={toggleStyle(props.active)}
    onClick={props.onClick}
  >
    {props.active ? '\u2713' : '\u25CB'} {props.label}
  </button>
);

const DyeBar = (props: {
  outfitColors: string[];
  targets: Record<string, string[]>;
}) => {
  const { outfitColors, targets } = props;
  const { act, data } = useBackend<Data>();
  const { brush_color, can_undo } = data;
  const brush = brush_color?.toLowerCase();
  const channels = DYE_CHANNELS.filter(
    ({ channel }) => (targets[channel] || []).length > 0,
  );

  return (
    <div style={dyeBarStyle}>
      <span style={dyeLabelStyle}>Mass Color</span>
      {brush_color ? (
        <>
          <ColorSwatch
            color={brush_color}
            size={1.4}
            onClick={() => act('pick_brush')}
          />
          <Box
            inline
            color={SEAL_RED}
            fontSize={FONT_SMALL}
            style={{ cursor: 'pointer' }}
            onClick={() => act('clear_brush')}
          >
            &#x2715;
          </Box>
        </>
      ) : (
        <button
          type="button"
          style={compactButtonStyle()}
          onClick={() => act('pick_brush')}
        >
          Pick Color
        </button>
      )}
      {outfitColors.length > 0 && (
        <>
          <span style={{ ...dyeLabelStyle, marginLeft: '8px' }}>Outfit</span>
          {outfitColors.map((color) => (
            <ColorSwatch
              key={color}
              color={color}
              size={1.2}
              selected={color === brush}
              onClick={() => act('set_brush', { color })}
            />
          ))}
        </>
      )}
      {channels.length > 0 && (
        <span style={{ ...dyeLabelStyle, marginLeft: '8px' }}>Mass Color</span>
      )}
      {channels.map(({ channel, label }) => {
        const names = targets[channel];
        return (
          <button
            key={channel}
            type="button"
            disabled={!brush_color}
            style={compactButtonStyle({ disabled: !brush_color })}
            onClick={() => act('paint_all', { channel, names })}
          >
            {label} ({names.length})
          </button>
        );
      })}
      {!!can_undo && (
        <button
          type="button"
          style={compactButtonStyle({ color: SEAL_RED })}
          onClick={() => act('undo_paint')}
        >
          Undo
        </button>
      )}
      {!!brush_color && (
        <span style={noteStyle}>Click a color slot to apply it.</span>
      )}
    </div>
  );
};

const SavedLoadoutsTable = () => {
  const { act, data } = useBackend<Data>();
  const { saved_loadouts, max_points } = data;

  return (
    <Box p={1}>
      <Box style={noteStyle} mb={1}>
        Saved Loadouts are shared by all your characters.
      </Box>
      <Table>
        <Table.Row header>
          <Table.Cell style={headerCellStyle}>Loadout</Table.Cell>
          <Table.Cell collapsing textAlign="center" style={headerCellStyle}>
            Items
          </Table.Cell>
          <Table.Cell collapsing textAlign="center" style={headerCellStyle}>
            Cost
          </Table.Cell>
          <Table.Cell collapsing style={headerCellStyle} />
        </Table.Row>
        {saved_loadouts.map((saved, index) => {
          const slot = index + 1;
          return (
            <Table.Row
              key={slot}
              style={{
                verticalAlign: 'middle',
                borderBottom: `1px dashed ${PARCHMENT_SHADOW}`,
              }}
            >
              <Table.Cell py={0.6}>
                {saved ? (
                  <Box bold>{saved.name}</Box>
                ) : (
                  <Box italic color={INK_SOFT}>
                    Empty
                  </Box>
                )}
              </Table.Cell>
              <Table.Cell collapsing textAlign="center" color={INK_SOFT}>
                {saved ? saved.count : '-'}
              </Table.Cell>
              <Table.Cell
                collapsing
                textAlign="center"
                color={saved && saved.cost > max_points ? SEAL_RED : INK_SOFT}
              >
                {saved ? `${saved.cost}pt` : '-'}
              </Table.Cell>
              <Table.Cell collapsing>
                <div style={savedActionsStyle}>
                  {saved && (
                    <button
                      type="button"
                      style={compactButtonStyle({ color: SEAL_GREEN })}
                      onClick={() => act('library_load', { index: slot })}
                    >
                      Load
                    </button>
                  )}
                  <button
                    type="button"
                    style={compactButtonStyle()}
                    onClick={() => act('library_save', { index: slot })}
                  >
                    Save
                  </button>
                  {saved && (
                    <button
                      type="button"
                      style={compactButtonStyle({ color: SEAL_RED })}
                      onClick={() => act('library_delete', { index: slot })}
                    >
                      Delete
                    </button>
                  )}
                </div>
              </Table.Cell>
            </Table.Row>
          );
        })}
      </Table>
    </Box>
  );
};

type RemovedMeta = Pick<
  SelectedItem,
  'color' | 'detail_color' | 'altdetail_color' | 'custom_name' | 'custom_desc'
>;

const useRemovedMemory = (selected: SelectedItem[]) => {
  const previous = useRef(selected);
  const memory = useRef(new Map<string, RemovedMeta>());

  useEffect(() => {
    const current = new Set(selected.map((s) => s.name));
    for (const name of current) {
      memory.current.delete(name);
    }
    for (const item of previous.current) {
      if (current.has(item.name)) {
        continue;
      }
      const meta: RemovedMeta = {
        color: item.color,
        detail_color: item.detail_color,
        altdetail_color: item.altdetail_color,
        custom_name: item.custom_name,
        custom_desc: item.custom_desc,
      };
      if (Object.values(meta).some(Boolean)) {
        memory.current.set(item.name, meta);
      }
    }
    for (const name of memory.current.keys()) {
      if (memory.current.size <= REMOVED_MEMORY) {
        break;
      }
      memory.current.delete(name);
    }
    previous.current = selected;
  }, [selected]);

  return memory.current;
};

const LoadoutDisplay = () => {
  const [search, setSearch] = useState('');
  const [activeCategory, setActiveCategory] = useState('');
  const [compact, setCompact] = useState(false);
  const [previewText, setPreviewText] = useState(false);
  const [selectedFirst, setSelectedFirst] = useState(false);

  const { act, data } = useBackend<Data>();
  const removedMemory = useRemovedMemory(data.selected);
  const {
    categories,
    items,
    selected,
    total_cost,
    max_points,
    total_triumph_cost,
    effective_triumph_cost,
    player_triumphs,
    is_donator,
    triumph_discount,
    donator_bonus,
  } = data;

  const sortedCategories = [...categories].sort(compareCategories);
  const currentCategory = activeCategory || sortedCategories[0] || '';

  const selectedNames = new Set(selected.map((s) => s.name));
  const selectedMap = new Map(selected.map((s) => [s.name, s]));
  const channelsMap = new Map(items.map((i) => [i.name, i.color_channels]));

  // Count selected items per category
  const categoryCounts: Record<string, number> = {};
  let totalSelected = 0;
  for (const item of items) {
    if (selectedNames.has(item.name)) {
      categoryCounts[item.category] = (categoryCounts[item.category] || 0) + 1;
      totalSelected++;
    }
  }

  const showAll = !search && currentCategory === ALL_CATEGORY;
  const showSaved = !search && currentCategory === SAVED_VIEW;

  const filteredItems = items
    .filter((item) => {
      if (search) {
        return item.name.toLowerCase().includes(search.toLowerCase());
      }
      return showAll || item.category === currentCategory;
    })
    .sort((a, b) => {
      if (showAll && a.category !== b.category) {
        return compareCategories(a.category, b.category);
      }
      return a.name.localeCompare(b.name);
    });

  const outfitColors = Array.from(
    new Set(
      selected
        .flatMap((s) => [s.color, s.detail_color, s.altdetail_color])
        .filter((color): color is string => !!color)
        .map((color) => color.toLowerCase()),
    ),
  );

  const dyeTargets: Record<string, string[]> = {};
  for (const item of filteredItems) {
    if (!selectedNames.has(item.name)) {
      continue;
    }
    for (const channel of item.color_channels) {
      dyeTargets[channel] = [...(dyeTargets[channel] || []), item.name];
    }
  }

  const pinnedItems = selectedFirst
    ? filteredItems.filter((item) => selectedNames.has(item.name))
    : [];
  const displayItems = selectedFirst
    ? [
        ...pinnedItems,
        ...filteredItems.filter((item) => !selectedNames.has(item.name)),
      ]
    : filteredItems;

  const { limit, sentinel } = useIncrementalLimit(
    displayItems.length,
    `${currentCategory}|${search}|${selectedFirst}`,
  );

  const tintKeys = compact
    ? []
    : Array.from(
        new Set(
          displayItems.slice(0, limit).flatMap((item) =>
            (item.preview_layers || [])
              .map((layer) => tintKey(layer.color))
              .filter((key): key is string => !!key),
          ),
        ),
      );

  return (
    <div style={layoutStyle}>
      {/* Search bar, preview toggle */}
      <div style={toolbarStyle}>
        <div style={{ flex: 1 }}>
          <Input
            fluid
            placeholder="Search items..."
            value={search}
            onChange={(val) => setSearch(val)}
          />
        </div>
        <ToggleButton
          label="Selected First"
          active={selectedFirst}
          onClick={() => setSelectedFirst(!selectedFirst)}
        />
        <ToggleButton
          label="Compact"
          active={compact}
          onClick={() => setCompact(!compact)}
        />
        <ToggleButton
          label="Preview Text"
          active={previewText}
          onClick={() => setPreviewText(!previewText)}
        />
      </div>
      <DyeBar outfitColors={outfitColors} targets={dyeTargets} />

      <div style={{ display: 'flex', flex: 1, minHeight: 0 }}>
        <div style={sidebarStyle}>
          <div style={savedLinkWrapStyle}>
            <CategoryLink
              label={SAVED_VIEW}
              count={0}
              active={currentCategory === SAVED_VIEW}
              onClick={() => setActiveCategory(SAVED_VIEW)}
              style={{ borderBottom: 'none' }}
            />
          </div>
          <CategoryLink
            label={ALL_CATEGORY}
            count={totalSelected}
            active={currentCategory === ALL_CATEGORY}
            onClick={() => setActiveCategory(ALL_CATEGORY)}
          />
          {sortedCategories.map((cat) => (
            <CategoryLink
              key={cat}
              label={cat}
              count={categoryCounts[cat] || 0}
              active={currentCategory === cat}
              onClick={() => setActiveCategory(cat)}
            />
          ))}
        </div>
        {/* Items table */}
        <div style={{ flex: 1, minWidth: 0, overflowY: 'auto' }}>
          {tintKeys.length > 0 && <TintFilters keys={tintKeys} />}
          {showSaved ? (
            <SavedLoadoutsTable />
          ) : displayItems.length === 0 ? (
            <Box italic color={INK_SOFT} textAlign="center" mt={2}>
              No items found.
            </Box>
          ) : (
            <Table>
              <Table.Row header>
                <Table.Cell style={{ ...headerCellStyle, paddingLeft: '30px' }}>
                  Name
                </Table.Cell>
                <Table.Cell
                  collapsing
                  textAlign="center"
                  style={headerCellStyle}
                >
                  Cost
                </Table.Cell>
                <Table.Cell style={headerCellStyle}>Description</Table.Cell>
              </Table.Row>
              {displayItems.slice(0, limit).flatMap((item, index) => {
                const isSelected = selectedNames.has(item.name);
                const meta = selectedMap.get(item.name);
                const pinnedCount = pinnedItems.length;

                return [
                  pinnedCount > 0 && index === 0 && (
                    <ListDivider
                      key="divider_selected"
                      label={`Selected (${pinnedCount})`}
                    />
                  ),
                  pinnedCount > 0 && index === pinnedCount && (
                    <ListDivider key="divider_rest" label="Not Selected" />
                  ),
                  <Table.Row
                    key={item.name}
                    style={{
                      cursor: 'pointer',
                      verticalAlign: 'middle',
                      borderBottom: `1px dashed ${PARCHMENT_SHADOW}`,
                      background: isSelected ? CARD_BG : undefined,
                      userSelect: 'none',
                    }}
                    onClick={() =>
                      act('toggle_item', {
                        name: item.name,
                        restore: isSelected
                          ? undefined
                          : removedMemory.get(item.name),
                      })
                    }
                  >
                    <Table.Cell py={0.4}>
                      <Box
                        style={{
                          display: 'flex',
                          alignItems: compact ? 'baseline' : 'center',
                        }}
                      >
                        <Box
                          inline
                          width={1.2}
                          textAlign="center"
                          bold
                          color={isSelected ? SEAL_GREEN : INK_FAINT}
                          style={{ flexShrink: 0 }}
                        >
                          {isSelected ? '\u2713' : '\u25CB'}
                        </Box>
                        {!compact && <ItemIcon layers={item.preview_layers} />}
                        <Box bold={isSelected} py={0.5}>
                          {item.name}
                          {isSelected &&
                            (meta?.color ||
                              meta?.detail_color ||
                              meta?.altdetail_color) && (
                              <Box inline ml={0.5}>
                                {meta?.color && (
                                  <ColorSwatch color={meta.color} />
                                )}
                                {meta?.detail_color && (
                                  <ColorSwatch color={meta.detail_color} />
                                )}
                                {meta?.altdetail_color && (
                                  <ColorSwatch color={meta.altdetail_color} />
                                )}
                              </Box>
                            )}
                        </Box>
                      </Box>
                    </Table.Cell>
                    <Table.Cell collapsing color={INK_SOFT} textAlign="center">
                      {item.cost}pt
                      {item.triumph_cost ? (
                        <Box color={SEAL_AMBER} bold fontSize={FONT_SMALL}>
                          {item.triumph_cost} tri
                        </Box>
                      ) : null}
                    </Table.Cell>
                    <Table.Cell color={INK_SOFT}>{item.desc}</Table.Cell>
                  </Table.Row>,
                  isSelected && (
                    <TweakRow
                      key={`${item.name}_tweak`}
                      itemName={item.name}
                      meta={meta}
                      colorChannels={channelsMap.get(item.name) || ['primary']}
                      preview={previewText}
                    />
                  ),
                ];
              })}
            </Table>
          )}
          {sentinel}
        </div>
      </div>

      {/* Footer: budget + confirm */}
      <div style={footerStyle}>
        <ClearAllButton selectedCount={selected.length} />
        <div style={{ flex: 1, minWidth: 0 }}>
          <Box
            inline
            bold
            color={total_cost >= max_points ? SEAL_RED : INK}
            mr={1.5}
          >
            Budget: {total_cost}/{max_points}
          </Box>
          <Box
            inline
            bold
            color={
              effective_triumph_cost > player_triumphs ? SEAL_RED : SEAL_AMBER
            }
            mr={1.5}
          >
            Triumphs:{' '}
            {is_donator && triumph_discount > 0 && total_triumph_cost > 0 ? (
              <>
                {total_triumph_cost}
                <Box inline color={SEAL_GREEN} ml={0.5}>
                  (-{Math.min(triumph_discount, total_triumph_cost)} free)
                </Box>
                {' = '}
                {effective_triumph_cost}/{player_triumphs}
              </>
            ) : (
              <>
                {effective_triumph_cost}/{player_triumphs}
              </>
            )}
          </Box>
          {!!is_donator && (
            <Box inline bold color={SEAL_AMBER} mr={1.5}>
              <Box inline mr={0.5}>
                &#9733;
              </Box>
              Donator - +{donator_bonus} budget, {triumph_discount} TRI free
            </Box>
          )}
          <div style={noteStyle}>
            Free loadout items cannot be sold, smelted, or salvaged. Triumph
            items are exempt.
          </div>
          <div style={noteStyle}>
            Descriptions from the last {REMOVED_MEMORY} removed items are kept
            until you close this window.
          </div>
        </div>
        <button
          type="button"
          style={{
            ...inkButtonStyle({ color: SEAL_GREEN }),
            fontSize: FONT_HEAD,
            padding: '4px 14px',
            whiteSpace: 'nowrap',
          }}
          onClick={() => act('confirm')}
        >
          <Icon name="check" mr={0.5} />
          Confirm
        </button>
      </div>
    </div>
  );
};
