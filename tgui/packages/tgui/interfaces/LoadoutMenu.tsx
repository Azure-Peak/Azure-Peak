import { useState } from 'react';
import {
  Box,
  Button,
  DmIcon,
  Input,
  Section,
  Stack,
  Table,
  Tabs,
  TextArea,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { useIncrementalLimit } from './common/IncrementalList';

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
const CATEGORY_SIDEBAR_WIDTH = '150px';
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

const categoryRank = (category: string) => {
  const rank = CATEGORY_ORDER.indexOf(category);
  return rank === -1 ? CATEGORY_ORDER.length : rank;
};

const compareCategories = (a: string, b: string) =>
  categoryRank(a) - categoryRank(b) || a.localeCompare(b);
const WINDOW_WIDTH = 900;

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

const ItemIcon = (props: { layers: PreviewLayer[] | null }) => (
  <Box
    position="relative"
    width={ITEM_ICON_SIZE}
    height={ITEM_ICON_SIZE}
    mr={0.5}
    style={{ flexShrink: 0 }}
  >
    {props.layers?.map((layer) => {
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
          style={key ? { filter: `url(#loadout-tint-${key})` } : undefined}
        />
      );
    })}
  </Box>
);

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
};

export const LoadoutMenu = () => {
  const { data } = useBackend<Data>();

  if (!data.categories || !data.items) {
    return (
      <Window width={WINDOW_WIDTH} height={600}>
        <Window.Content>
          <Stack align="center" justify="center" fill>
            <Stack.Item fontSize={1.5}>Loading loadout data...</Stack.Item>
          </Stack>
        </Window.Content>
      </Window>
    );
  }

  return (
    <Window width={WINDOW_WIDTH} height={600}>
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
      border: '1px solid rgba(255,255,255,0.3)',
      borderRadius: '2px',
      verticalAlign: 'middle',
      cursor: props.onClick ? 'pointer' : undefined,
    }}
    onClick={props.onClick}
  />
);

/** Clickable color link: swatch + label, clicking opens the color picker modal */
const ColorLink = (props: {
  label: string;
  currentColor: string | null;
  action: string;
  itemName: string;
}) => {
  const { act } = useBackend<Data>();
  const { label, currentColor, action, itemName } = props;

  return (
    <Box inline mr={1.5}>
      <Box
        inline
        style={{ cursor: 'pointer' }}
        onClick={(e: React.MouseEvent) => {
          e.stopPropagation();
          act(action, { name: itemName });
        }}
      >
        <Box inline color="label" mr={0.5}>
          {label}:
        </Box>
        {currentColor ? (
          <ColorSwatch color={currentColor} size={1} />
        ) : (
          <Box inline color="average" fontSize={0.85}>
            None
          </Box>
        )}
      </Box>
      {currentColor && (
        <Box
          inline
          color="bad"
          ml={0.5}
          fontSize={0.8}
          style={{ cursor: 'pointer' }}
          onClick={(e: React.MouseEvent) => {
            e.stopPropagation();
            act(action, { name: itemName, clear: true });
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
            background: 'rgba(255,255,255,0.04)',
            borderLeft: '2px solid rgba(80,200,120,0.5)',
          }}
        >
          {/* Line 1: Color channels */}
          <Box mb={0.3}>
            <ColorLink
              label="Color"
              currentColor={meta?.color || null}
              action="set_color"
              itemName={itemName}
            />
            {colorChannels.includes('detail') && (
              <ColorLink
                label="Detail"
                currentColor={meta?.detail_color || null}
                action="set_detail_color"
                itemName={itemName}
              />
            )}
            {colorChannels.includes('altdetail') && (
              <ColorLink
                label="Alt"
                currentColor={meta?.altdetail_color || null}
                action="set_altdetail_color"
                itemName={itemName}
              />
            )}
          </Box>
          {/* Line 2: Custom name */}
          <Box>
            <Box inline mr={1}>
              <Box inline color="label" mr={0.5}>
                Name:
              </Box>
              {preview ? (
                <Box
                  as="span"
                  style={{
                    backgroundColor: 'var(--color-base-end)',
                    border: '2px solid var(--section-separator-color)',
                  }}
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
            <Box color="label" mb={0.3}>
              Description (max 1024 chars):
            </Box>
            {preview ? (
              <Box
                style={{
                  backgroundColor: 'var(--color-base-end)',
                  border: '2px solid var(--section-separator-color)',
                }}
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
      <Box inline>
        <Box inline color="bad" bold mr={1}>
          Are you sure?
        </Box>
        <Button
          icon="trash"
          color="bad"
          onClick={() => {
            act('clear_all');
            setConfirming(false);
          }}
        >
          Yes, clear all
        </Button>
        <Button ml={0.5} onClick={() => setConfirming(false)}>
          Cancel
        </Button>
      </Box>
    );
  }

  return (
    <Button
      icon="trash"
      color="bad"
      onClick={() => {
        if (needsConfirm) {
          setConfirming(true);
        } else {
          act('clear_all');
        }
      }}
    >
      Clear All ({props.selectedCount})
    </Button>
  );
};

const ListDivider = (props: { label: string }) => (
  <Table.Row>
    <Table.Cell
      colSpan={3}
      bold
      color="label"
      pt={0.75}
      pb={0.25}
      pl={0.5}
      style={{ borderBottom: '1px solid rgba(255,255,255,0.15)' }}
    >
      {props.label}
    </Table.Cell>
  </Table.Row>
);

const LoadoutDisplay = () => {
  const [search, setSearch] = useState('');
  const [activeCategory, setActiveCategory] = useState('');
  const [compact, setCompact] = useState(false);
  const [previewText, setPreviewText] = useState(false);
  const [selectedFirst, setSelectedFirst] = useState(false);

  const { act, data } = useBackend<Data>();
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
    <Stack fill vertical>
      {/* Search bar, preview toggle */}
      <Stack.Item>
        <Stack fill>
          <Stack.Item grow>
            <Input
              fluid
              placeholder="Search items..."
              value={search}
              onChange={(val) => setSearch(val)}
            />
          </Stack.Item>
          <Stack.Item>
            <Button
              color="good"
              fontSize={1.1}
              onClick={() => setSelectedFirst(!selectedFirst)}
            >
              {selectedFirst ? '\u2713' : '\u25CB'} Selected First
            </Button>
          </Stack.Item>
          <Stack.Item>
            <Button
              color="good"
              fontSize={1.1}
              onClick={() => setCompact(!compact)}
            >
              {compact ? '\u2713' : '\u25CB'} Compact
            </Button>
          </Stack.Item>
          <Stack.Item>
            <Button
              color="good"
              fontSize={1.1}
              onClick={() => setPreviewText(!previewText)}
            >
              {previewText ? '\u2713' : '\u25CB'} Preview Text
            </Button>
          </Stack.Item>
        </Stack>
      </Stack.Item>

      <Stack.Item grow>
        <Stack fill>
          <Stack.Item width={CATEGORY_SIDEBAR_WIDTH}>
            <Section fill scrollable fitted>
              <Tabs vertical>
                <Tabs.Tab
                  selected={currentCategory === ALL_CATEGORY}
                  onClick={() => setActiveCategory(ALL_CATEGORY)}
                  rightSlot={totalSelected > 0 && totalSelected}
                >
                  {ALL_CATEGORY}
                </Tabs.Tab>
                {sortedCategories.map((cat) => {
                  const count = categoryCounts[cat] || 0;
                  return (
                    <Tabs.Tab
                      key={cat}
                      selected={currentCategory === cat}
                      onClick={() => setActiveCategory(cat)}
                      rightSlot={count > 0 && count}
                    >
                      {cat}
                    </Tabs.Tab>
                  );
                })}
              </Tabs>
            </Section>
          </Stack.Item>
          {/* Items table */}
          <Stack.Item grow basis={0}>
            <Section fill scrollable fitted>
              {tintKeys.length > 0 && <TintFilters keys={tintKeys} />}
              {displayItems.length === 0 ? (
                <Box color="label" textAlign="center" mt={2}>
                  No items found.
                </Box>
              ) : (
                <Table>
                  <Table.Row header>
                    <Table.Cell pl={2.5}>Name</Table.Cell>
                    <Table.Cell collapsing textAlign="center">
                      Cost
                    </Table.Cell>
                    <Table.Cell>Description</Table.Cell>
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
                        className="candystripe"
                        style={{
                          cursor: 'pointer',
                          verticalAlign: 'middle',
                          borderBottom: '1px solid rgba(255,255,255,0.07)',
                        }}
                        onClick={() => act('toggle_item', { name: item.name })}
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
                              color={isSelected ? 'good' : 'label'}
                              style={{ flexShrink: 0 }}
                            >
                              {isSelected ? '\u2713' : '\u25CB'}
                            </Box>
                            {!compact && (
                              <ItemIcon layers={item.preview_layers} />
                            )}
                            <Box bold={isSelected} fontSize={0.9} py={0.5}>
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
                                      <ColorSwatch
                                        color={meta.altdetail_color}
                                      />
                                    )}
                                  </Box>
                                )}
                            </Box>
                          </Box>
                        </Table.Cell>
                        <Table.Cell collapsing color="label" textAlign="center">
                          {item.cost}pt
                          {item.triumph_cost ? (
                            <Box color="gold" bold fontSize={0.85}>
                              {item.triumph_cost} tri
                            </Box>
                          ) : null}
                        </Table.Cell>
                        <Table.Cell color="label" fontSize={0.9}>
                          {item.desc}
                        </Table.Cell>
                      </Table.Row>,
                      isSelected && (
                        <TweakRow
                          key={`${item.name}_tweak`}
                          itemName={item.name}
                          meta={meta}
                          colorChannels={
                            channelsMap.get(item.name) || ['primary']
                          }
                          preview={previewText}
                        />
                      ),
                    ];
                  })}
                </Table>
              )}
              {sentinel}
            </Section>
          </Stack.Item>
        </Stack>
      </Stack.Item>

      {/* Footer: budget + confirm */}
      <Stack.Item>
        <Box px={1} py={0.25}>
          <Stack align="center">
            <Stack.Item>
              <ClearAllButton selectedCount={selected.length} />
            </Stack.Item>
            <Stack.Item grow>
              <Box
                inline
                bold
                fontSize={0.95}
                color={total_cost >= max_points ? 'bad' : undefined}
                mr={1.5}
              >
                Budget: {total_cost}/{max_points}
              </Box>
              <Box
                inline
                bold
                fontSize={0.95}
                color={
                  effective_triumph_cost > player_triumphs ? 'bad' : 'gold'
                }
                mr={1.5}
              >
                Triumphs:{' '}
                {is_donator &&
                triumph_discount > 0 &&
                total_triumph_cost > 0 ? (
                  <>
                    {total_triumph_cost}
                    <Box inline color="green" ml={0.5}>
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
                <Box inline bold fontSize={0.85} color="gold" mr={1.5}>
                  <Box inline mr={0.5}>
                    &#9733;
                  </Box>
                  Donator - +{donator_bonus} budget, {triumph_discount} TRI free
                </Box>
              )}
              <Box inline color="label" fontSize={0.85}>
                Free loadout items cannot be sold, smelted, or salvaged. Triumph
                items are exempt.
              </Box>
            </Stack.Item>
            <Stack.Item>
              <Button
                icon="check"
                color="good"
                fontSize={1.1}
                onClick={() => act('confirm')}
              >
                Confirm
              </Button>
            </Stack.Item>
          </Stack>
        </Box>
      </Stack.Item>
    </Stack>
  );
};
