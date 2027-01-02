import { atomWithTguiStorage } from 'common/storage';
import { useAtom } from 'jotai';
import { memo, useCallback, useMemo, useState } from 'react';
import {
  Button,
  Collapsible,
  Icon,
  Input,
  NoticeBox,
  Section,
  Stack,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type OrbitTarget = {
  full_name: string;
  ref: string;
  orbiters?: number;
  job?: string;
  role?: string;
  department?: string;
  antag_role?: string;
  antag_group?: 'minor' | 'major';
  selection_color?: string;
  health_percent?: number;
};

type OrbitData = {
  alive: OrbitTarget[];
  dead: OrbitTarget[];
  ghosts: OrbitTarget[];
  npcs?: OrbitTarget[];
  orbiting_ref?: string;
  can_observe?: BooleanLike;
  observe_clicks?: BooleanLike;
  observing_ref?: string;
};

type OrbitSectionKey = (typeof SECTIONS)[number]['key'];

const SECTIONS = [
  { key: 'alive', title: 'Alive', color: 'blue' },
  { key: 'dead', title: 'Dead', color: 'average' },
  { key: 'ghosts', title: 'Ghosts', color: 'label' },
  { key: 'npcs', title: 'Other mobs', color: 'grey' },
] as const;

type RoleGroup = {
  label: string;
  items: OrbitTargetIndexed[];
};

type OrbitTargetIndexed = OrbitTarget & {
  searchKey: string;
  displayName: string;
  tooltip: string;
  roleLabel: string;
  roleLabelLower: string;
  groupKey: string;
  healthStateColor: string;
  healthTextColor: string;
  roleTextColor?: string;
};

type OrbitSection = (typeof SECTIONS)[number] & {
  items: OrbitTargetIndexed[];
  roleGroups: RoleGroup[];
};

type AntagTier = 'Minor' | 'Major';
type AntagGroup = OrbitTarget['antag_group'];

const UNASSIGNED_ROLE_LABEL = 'Unassigned';
const TRAILING_MASKED_DESCRIPTOR_REGEX = / \[[^\]]+\]$/;
const TRAILING_DUPLICATE_SUFFIX_REGEX = / \(\d+\)$/;
const EMPTY_TARGETS: OrbitTarget[] = [];
const openSectionsAtom = atomWithTguiStorage<Partial<Record<string, boolean>>>(
  'orbit-open-sections',
  {},
);
const ALIVE_NORMAL_GROUP_ORDER = [
  'Noblemen',
  'Courtiers',
  'Retinue',
  'Garrison',
  'Church',
  'Inquisition',
  'Burghers',
  'Azurian Trading Company',
  'Peasants',
  'Sidefolk',
  'Wanderers',
] as const;
const ALIVE_NORMAL_GROUP_ORDER_INDEX: Map<string, number> = new Map(
  ALIVE_NORMAL_GROUP_ORDER.map((label, index) => [label, index]),
);

function mapAntagGroupToTier(antagGroup: AntagGroup): AntagTier | null {
  if (antagGroup === 'major') {
    return 'Major';
  }

  if (antagGroup === 'minor') {
    return 'Minor';
  }

  return null;
}

function getAntagFamilyLabel(item: OrbitTargetIndexed) {
  const role = item.roleLabelLower;

  if (role.includes('necromancer')) {
    return 'Necromancer';
  }

  if (role.includes('vampire')) {
    return 'Vampires';
  }

  if (role.includes('werewolf') || role.includes('verevolf')) {
    return 'Werewolves';
  }

  if (role === 'lich' || role.includes('lich') || role === 'death knight') {
    return 'Lich';
  }

  return null;
}

function getAntagTier(
  item: OrbitTargetIndexed,
  familyLabel: string | null,
): AntagTier | null {
  const antagTier = mapAntagGroupToTier(item.antag_group);
  if (antagTier === 'Major') {
    return antagTier;
  }

  if (familyLabel === 'Necromancer') {
    return 'Minor';
  }

  // Display lich summons in the major lich bucket so they stay grouped with liches.
  if (familyLabel === 'Lich') {
    return 'Major';
  }

  if (antagTier === 'Minor') {
    return antagTier;
  }

  return null;
}

function pushGroupedItem(
  grouped: Map<string, OrbitTargetIndexed[]>,
  label: string,
  item: OrbitTargetIndexed,
) {
  const bucket = grouped.get(label);
  if (bucket) {
    bucket.push(item);
    return;
  }

  grouped.set(label, [item]);
}

function groupsFromMap(grouped: Map<string, OrbitTargetIndexed[]>) {
  return [...grouped.entries()]
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([label, groupedItems]) => ({ label, items: groupedItems }));
}

function sortAliveNormalGroups(groups: RoleGroup[]) {
  const unknownGroupIndex = ALIVE_NORMAL_GROUP_ORDER.length;

  return [...groups].sort((a, b) => {
    const aIndex =
      ALIVE_NORMAL_GROUP_ORDER_INDEX.get(a.label) ?? unknownGroupIndex;
    const bIndex =
      ALIVE_NORMAL_GROUP_ORDER_INDEX.get(b.label) ?? unknownGroupIndex;

    if (aIndex !== bIndex) {
      return aIndex - bIndex;
    }

    return a.label.localeCompare(b.label);
  });
}

function buildRoleGroupsForSection(
  sectionKey: OrbitSection['key'],
  filtered: OrbitTargetIndexed[],
): RoleGroup[] {
  if (sectionKey !== 'alive') {
    return groupByRoleLabel(filtered);
  }

  const groupedByFamily = new Map<string, OrbitTargetIndexed[]>();
  const groupedMajor = new Map<string, OrbitTargetIndexed[]>();
  const groupedMinor = new Map<string, OrbitTargetIndexed[]>();
  const groupedNormal = new Map<string, OrbitTargetIndexed[]>();

  filtered.forEach((item) => {
    const familyLabel = getAntagFamilyLabel(item);
    const tier = getAntagTier(item, familyLabel);

    if (familyLabel && tier) {
      pushGroupedItem(groupedByFamily, `${tier} - ${familyLabel}`, item);
      return;
    }

    if (item.antag_group === 'minor') {
      pushGroupedItem(groupedMinor, item.roleLabel, item);
      return;
    }

    if (item.antag_group === 'major') {
      pushGroupedItem(groupedMajor, item.roleLabel, item);
      return;
    }

    pushGroupedItem(groupedNormal, item.groupKey, item);
  });

  const familyGroups = groupsFromMap(groupedByFamily);
  const familyMajorGroups = familyGroups.filter((group) =>
    group.label.startsWith('Major - '),
  );
  const familyMinorGroups = familyGroups.filter((group) =>
    group.label.startsWith('Minor - '),
  );

  const normalGroups = sortAliveNormalGroups(groupsFromMap(groupedNormal));
  const majorGroups = [
    ...familyMajorGroups,
    ...groupAntagsByType(groupedMajor, 'Major'),
  ].sort((a, b) => a.label.localeCompare(b.label));
  const minorGroups = [
    ...familyMinorGroups,
    ...groupAntagsByType(groupedMinor, 'Minor'),
  ].sort((a, b) => a.label.localeCompare(b.label));

  return [...normalGroups, ...majorGroups, ...minorGroups];
}

function groupAntagsByType(
  groupedItems: Map<string, OrbitTargetIndexed[]>,
  groupName: AntagTier,
): RoleGroup[] {
  if (groupedItems.size === 0) {
    return [];
  }

  return groupsFromMap(groupedItems).map((group) => ({
    label: `${groupName} - ${group.label}`,
    items: group.items,
  }));
}

function groupByRoleLabel(items: OrbitTargetIndexed[]): RoleGroup[] {
  const grouped = new Map<string, OrbitTargetIndexed[]>();

  items.forEach((item) => {
    pushGroupedItem(grouped, item.roleLabel, item);
  });

  return groupsFromMap(grouped);
}

function buildSearchKey(item: OrbitTarget) {
  return [item.full_name, item.job, item.role, item.department, item.antag_role]
    .filter(Boolean)
    .join(' ')
    .toLowerCase();
}

function getBaseRoleText(item: OrbitTarget) {
  return item.role || item.job || UNASSIGNED_ROLE_LABEL;
}

function getRoleLabel(item: OrbitTarget) {
  return item.antag_role || getBaseRoleText(item);
}

function getDisplayName(fullName: string) {
  // Keep main list labels concise: hide masked descriptor and duplicate suffixes.
  return fullName
    .replace(TRAILING_MASKED_DESCRIPTOR_REGEX, '')
    .replace(TRAILING_DUPLICATE_SUFFIX_REGEX, '');
}

function getTooltipRoleText(item: OrbitTarget) {
  const baseRoleText = getBaseRoleText(item);
  if (!item.antag_role || item.antag_role === baseRoleText) {
    return baseRoleText;
  }

  return `${baseRoleText} | ${item.antag_role}`;
}

function getTextColorForBackground(hex: string) {
  const sanitized = hex.replace('#', '');
  if (sanitized.length !== 6) {
    return '#f4f4f4';
  }

  const r = Number.parseInt(sanitized.slice(0, 2), 16);
  const g = Number.parseInt(sanitized.slice(2, 4), 16);
  const b = Number.parseInt(sanitized.slice(4, 6), 16);
  const luminance = (0.299 * r + 0.587 * g + 0.114 * b) / 255;

  return luminance > 0.55 ? '#1a1a1a' : '#f4f4f4';
}

function getHealthStateColor(healthPercent?: number) {
  if (healthPercent === undefined || Number.isNaN(healthPercent)) {
    return '#6a6f77';
  }

  if (healthPercent >= 85) {
    return '#2f9e44';
  }
  if (healthPercent >= 65) {
    return '#66a80f';
  }
  if (healthPercent >= 40) {
    return '#e67700';
  }
  if (healthPercent >= 20) {
    return '#d9480f';
  }
  return '#c92a2a';
}

function buildItemTooltip(
  fullName: string,
  item: OrbitTarget,
  sectionKey: OrbitSectionKey,
) {
  if (sectionKey === 'ghosts') {
    return fullName;
  }

  const roleText = getTooltipRoleText(item);
  const healthText = `${item.health_percent ?? '?'}%`;
  return `${fullName} | ${roleText} | ${healthText} health`;
}

function buildIndexedTarget(
  item: OrbitTarget,
  sectionKey: OrbitSectionKey,
): OrbitTargetIndexed {
  const displayName = getDisplayName(item.full_name);
  const roleLabel = getRoleLabel(item);
  const healthStateColor = getHealthStateColor(item.health_percent);
  const roleTextColor = item.selection_color
    ? getTextColorForBackground(item.selection_color)
    : undefined;

  const groupKey = item.department || roleLabel;

  return {
    ...item,
    searchKey: buildSearchKey(item),
    displayName,
    tooltip: buildItemTooltip(item.full_name, item, sectionKey),
    roleLabel,
    roleLabelLower: roleLabel.toLowerCase(),
    groupKey,
    healthStateColor,
    healthTextColor: getTextColorForBackground(healthStateColor),
    roleTextColor,
  };
}

type OrbitTargetButtonProps = {
  item: OrbitTargetIndexed;
  selected: boolean;
  sectionColor: string;
  colorMode: 'role' | 'health';
  showRole: boolean;
  onOrbit: (ref: string) => void;
};

const OrbitTargetButton = memo((props: OrbitTargetButtonProps) => {
  const { item, selected, sectionColor, colorMode, showRole, onOrbit } = props;
  const appliedColor =
    colorMode === 'health' ? item.healthStateColor : item.selection_color;
  const hasSelectionColor = !!appliedColor;
  const textColor =
    colorMode === 'health' ? item.healthTextColor : item.roleTextColor;
  const buttonStyle = hasSelectionColor
    ? {
        backgroundColor: appliedColor,
        color: textColor,
        border: `1px solid ${appliedColor}`,
        outline: selected ? '2px solid var(--p-link)' : undefined,
      }
    : undefined;

  return (
    <Stack.Item>
      <Button
        color={hasSelectionColor ? 'transparent' : sectionColor}
        onClick={() => onOrbit(item.ref)}
        selected={selected}
        style={buttonStyle}
        tooltip={item.tooltip}
        tooltipPosition="bottom-start"
      >
        <Stack style={{ color: textColor }}>
          <Stack.Item>
            {item.displayName}
            {showRole &&
              item.roleLabel !== UNASSIGNED_ROLE_LABEL &&
              ` [${item.roleLabel}]`}
          </Stack.Item>
          {!!item.orbiters && (
            <Stack.Item>
              <Icon name="ghost" /> {item.orbiters}
            </Stack.Item>
          )}
        </Stack>
      </Button>
    </Stack.Item>
  );
});

OrbitTargetButton.displayName = 'OrbitTargetButton';

export const Orbit = () => {
  const { act, data } = useBackend<OrbitData>();
  const [query, setQuery] = useState('');
  const [colorMode, setColorMode] = useState<'role' | 'health'>('role');
  const [openSections, setOpenSections] = useAtom(openSectionsAtom);
  const canObserve = !!data.can_observe;
  const isObserveMode = !!data.observe_clicks;
  const observingRef = data.observing_ref;
  const orbitRef = isObserveMode ? observingRef : data.orbiting_ref;
  const isRoleColorMode = colorMode === 'role';
  const aliveTargets = data.alive || EMPTY_TARGETS;
  const deadTargets = data.dead || EMPTY_TARGETS;
  const ghostTargets = data.ghosts || EMPTY_TARGETS;
  const npcTargets = data.npcs || EMPTY_TARGETS;

  const normalizedQuery = query.trim().toLowerCase();
  const handleOrbit = useCallback(
    (ref: string) => act(isObserveMode ? 'observe' : 'orbit', { ref }),
    [act, isObserveMode],
  );
  const handleRefresh = useCallback(() => act('refresh'), [act]);
  const handleStop = useCallback(() => act('stop_observing'), [act]);
  const handleToggleObserve = useCallback(
    () => act('toggle_observe_clicks'),
    [act],
  );
  const toggleColorMode = useCallback(() => {
    setColorMode((mode) => (mode === 'role' ? 'health' : 'role'));
  }, []);

  const indexedData = useMemo(() => {
    const sources: Record<OrbitSectionKey, OrbitTarget[]> = {
      alive: aliveTargets,
      dead: deadTargets,
      ghosts: ghostTargets,
      npcs: npcTargets,
    };
    return SECTIONS.reduce(
      (indexed, section) => {
        indexed[section.key] = sources[section.key].map((item) =>
          buildIndexedTarget(item, section.key),
        );
        return indexed;
      },
      {} as Record<OrbitSectionKey, OrbitTargetIndexed[]>,
    );
  }, [aliveTargets, deadTargets, ghostTargets, npcTargets]);

  const sections = useMemo(() => {
    return SECTIONS.reduce((builtSections, section) => {
      const source = indexedData[section.key] || [];
      const filtered = normalizedQuery
        ? source.filter((item) => item.searchKey.includes(normalizedQuery))
        : source;

      if (filtered.length === 0) {
        return builtSections;
      }

      builtSections.push({
        ...section,
        items: filtered,
        roleGroups:
          section.key === 'ghosts'
            ? []
            : buildRoleGroupsForSection(section.key, filtered),
      });

      return builtSections;
    }, [] as OrbitSection[]);
  }, [indexedData, normalizedQuery]);

  return (
    <Window
      title={isObserveMode ? 'Observe' : 'Orbit'}
      width={460}
      height={560}
    >
      <Window.Content>
        <Stack fill vertical>
          <Stack.Item>
            <Section>
              <Stack align="center">
                <Stack.Item>
                  <Icon name="search" />
                </Stack.Item>
                <Stack.Item grow>
                  <Input
                    autoFocus
                    fluid
                    placeholder="Search..."
                    value={query}
                    onChange={setQuery}
                  />
                </Stack.Item>
                {canObserve && (
                  <Stack.Item>
                    <Button
                      icon={isObserveMode ? 'eye' : 'circle-notch'}
                      selected={isObserveMode}
                      onClick={handleToggleObserve}
                      tooltip={
                        isObserveMode
                          ? 'Clicks observe. Switch to orbit'
                          : 'Clicks orbit. Switch to observe'
                      }
                    />
                  </Stack.Item>
                )}
                {canObserve && !!observingRef && (
                  <Stack.Item>
                    <Button
                      icon="eye-slash"
                      color="bad"
                      onClick={handleStop}
                      tooltip="Stop observing"
                    />
                  </Stack.Item>
                )}
                <Stack.Item>
                  <Button
                    icon="sync-alt"
                    onClick={handleRefresh}
                    tooltip="Refresh"
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button
                    icon={isRoleColorMode ? 'id-badge' : 'heartbeat'}
                    onClick={toggleColorMode}
                    tooltip={
                      isRoleColorMode
                        ? 'Switch to health-state colors'
                        : 'Switch to role colors'
                    }
                  >
                    {isRoleColorMode ? 'Role Colors' : 'Health Colors'}
                  </Button>
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>

          <Stack.Item grow>
            <Section fill scrollable>
              {sections.length === 0 && (
                <NoticeBox>No targets match your search.</NoticeBox>
              )}

              {sections.map((section) => (
                // Collapsible only reads `open` on mount and our onClick replaces
                // its toggle, so remount it whenever the stored state changes.
                <Collapsible
                  className="Button--icon Orbit__Heading"
                  key={`${section.key}-${!!openSections[section.key]}`}
                  open={!!openSections[section.key]}
                  onClick={() =>
                    setOpenSections({
                      ...openSections,
                      [section.key]: !openSections[section.key],
                    })
                  }
                  title={`${section.title} - (${section.items.length})`}
                >
                  {section.key === 'ghosts' ? (
                    <Stack wrap>
                      {section.items.map((item) => (
                        <OrbitTargetButton
                          key={item.ref}
                          item={item}
                          selected={orbitRef === item.ref}
                          sectionColor={section.color}
                          colorMode="role"
                          showRole={false}
                          onOrbit={handleOrbit}
                        />
                      ))}
                    </Stack>
                  ) : (
                    <Stack vertical>
                      {section.roleGroups.map((group) => (
                        <Stack.Item key={`${section.key}-${group.label}`}>
                          <Section
                            title={`${group.label} - (${group.items.length})`}
                          >
                            <Stack wrap>
                              {group.items.map((item) => (
                                <OrbitTargetButton
                                  key={item.ref}
                                  item={item}
                                  selected={orbitRef === item.ref}
                                  sectionColor={section.color}
                                  colorMode={colorMode}
                                  showRole
                                  onOrbit={handleOrbit}
                                />
                              ))}
                            </Stack>
                          </Section>
                        </Stack.Item>
                      ))}
                    </Stack>
                  )}
                </Collapsible>
              ))}
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
