import {
  Box,
  Button,
  Collapsible,
  Dropdown,
  Section,
  Stack,
  Table,
  Tooltip,
} from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type RoomRow = {
  ref: string;
  lever: BooleanLike;
  type: string;
  location: string;
};

type DungeonRow = {
  ref: string;
  name: string;
  state: 'empty' | 'occupied' | 'cleared';
  placed: boolean;
  instanced: boolean;
  active: boolean;
  reoccupy_in: number | null;
  reoccupy_pending: boolean;
  occupant: string | null;
  garrison: string;
  forced_garrison: string | null;
  factions: { value: number; displayText: string }[];
  rooms: RoomRow[];
  forced_room_type: string | null;
  boss: string | null;
  boss_alive: boolean;
};

type Data = {
  dungeons: DungeonRow[];
  room_types: string[];
};

const STATE_COLORS: Record<DungeonRow['state'], string> = {
  empty: 'label',
  occupied: 'bad',
  cleared: 'good',
};

const GARRISON_LEVELS = ['Light', 'Normal', 'Heavy'];

const roomSummary = (rooms: RoomRow[]) => {
  const special = rooms.filter((room) => room.type !== 'plain');
  if (!special.length) {
    return `${rooms.length} plain`;
  }
  return special.map((room) => room.type).join(', ');
};

const formatReoccupy = (d: DungeonRow) => {
  if (d.reoccupy_pending) {
    return 'when empty';
  }
  if (d.reoccupy_in === null) {
    return '-';
  }
  const minutes = Math.floor(d.reoccupy_in / 60);
  const seconds = d.reoccupy_in % 60;
  return `${minutes}:${seconds.toString().padStart(2, '0')}`;
};

type DungeonTableProps = {
  title: string;
  dungeons: DungeonRow[];
  missingText: string;
};

const DungeonTable = (props: DungeonTableProps) => {
  const { act, data } = useBackend<Data>();
  const { title, dungeons, missingText } = props;

  return (
    <Section title={title}>
      <Table>
        <Table.Row header>
          <Table.Cell>Dungeon</Table.Cell>
          <Table.Cell>State</Table.Cell>
          <Table.Cell>Active</Table.Cell>
          <Table.Cell>Reoccupy</Table.Cell>
          <Table.Cell>Occupant</Table.Cell>
          <Table.Cell>Threat</Table.Cell>
          <Table.Cell>Rooms</Table.Cell>
          <Table.Cell>Boss</Table.Cell>
          <Table.Cell collapsing>Actions</Table.Cell>
        </Table.Row>
        {dungeons.map((d) => (
          <Table.Row key={d.ref} className="candystripe">
            <Table.Cell>
              <Box bold>{d.name}</Box>
            </Table.Cell>
            <Table.Cell color={d.placed ? STATE_COLORS[d.state] : 'label'}>
              {d.placed ? d.state : missingText}
            </Table.Cell>
            <Table.Cell color={d.active ? 'good' : 'label'}>
              {d.active ? 'yes' : 'no'}
            </Table.Cell>
            <Table.Cell color={d.reoccupy_pending ? 'average' : undefined}>
              {formatReoccupy(d)}
            </Table.Cell>
            <Table.Cell>{d.occupant || '-'}</Table.Cell>
            <Table.Cell>
              <Box>{d.state === 'occupied' ? d.garrison : '-'}</Box>
              {!!d.forced_garrison && (
                <Box color="label">next: {d.forced_garrison}</Box>
              )}
            </Table.Cell>
            <Table.Cell>
              {d.rooms.length ? (
                <Collapsible title={roomSummary(d.rooms)}>
                  {d.rooms.map((room) => (
                    <Stack key={room.ref} align="center">
                      <Stack.Item>
                        <Button
                          icon="location-arrow"
                          tooltip="Teleport to this room's landmark"
                          onClick={() =>
                            act('jump_room', { ref: d.ref, room: room.ref })
                          }
                        />
                      </Stack.Item>
                      <Stack.Item grow>
                        <Box>
                          {room.lever ? 'Lever' : 'Stash'}: {room.type}
                        </Box>
                        <Box color="label">{room.location}</Box>
                      </Stack.Item>
                    </Stack>
                  ))}
                </Collapsible>
              ) : (
                '-'
              )}
              {!!d.forced_room_type && (
                <Box color="label">next: {d.forced_room_type}</Box>
              )}
            </Table.Cell>
            <Table.Cell>
              {d.boss ? (
                <>
                  <Box>{d.boss}</Box>
                  <Box color="label">{d.boss_alive ? 'alive' : 'dead'}</Box>
                </>
              ) : (
                '-'
              )}
            </Table.Cell>
            <Table.Cell collapsing>
              <Stack>
                <Stack.Item>
                  <Button
                    icon="location-arrow"
                    tooltip="Teleport to the boss, or to the boss landmark when there is none"
                    disabled={!d.placed}
                    onClick={() => act('jump', { ref: d.ref })}
                  />
                </Stack.Item>
                <Stack.Item>
                  <Tooltip
                    content="Evict and occupy with one of this dungeon's factions."
                  >
                    <Dropdown
                      icon="arrows-rotate"
                      iconOnly
                      noChevron
                      menuWidth="18em"
                      selected={null}
                      options={d.factions}
                      disabled={!d.placed || !d.factions.length}
                      onSelected={(index) =>
                        act('occupy', { ref: d.ref, index })
                      }
                    />
                  </Tooltip>
                </Stack.Item>
                <Stack.Item>
                  <Tooltip
                    content="Set the threat level of the next occupation."
                  >
                    <Dropdown
                      icon="shield-halved"
                      iconOnly
                      noChevron
                      menuWidth="8em"
                      selected={null}
                      options={GARRISON_LEVELS}
                      disabled={!d.placed}
                      onSelected={(level) =>
                        act('garrison', { ref: d.ref, level })
                      }
                    />
                  </Tooltip>
                </Stack.Item>
                <Stack.Item>
                  <Tooltip
                    content="Give one room this type on the next occupation, if a room can take it."
                  >
                    <Dropdown
                      icon="door-open"
                      iconOnly
                      noChevron
                      menuWidth="8em"
                      selected={null}
                      options={data.room_types}
                      disabled={!d.placed}
                      onSelected={(name) =>
                        act('room_type', { ref: d.ref, name })
                      }
                    />
                  </Tooltip>
                </Stack.Item>
                <Stack.Item>
                  <Button
                    icon="skull"
                    tooltip="Kill the boss. Counts as a clear."
                    disabled={!d.boss_alive}
                    onClick={() => act('slay', { ref: d.ref })}
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button
                    icon="skull-crossbones"
                    tooltip="Kill every dungeon mob, mapped ones and the boss included. Counts as a clear."
                    disabled={!d.placed}
                    onClick={() => act('kill_all', { ref: d.ref })}
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button
                    icon="hourglass-end"
                    tooltip="End the reoccupy timer now. It will repopulate when no one is inside."
                    disabled={!d.placed || d.reoccupy_pending}
                    onClick={() => act('reoccupy', { ref: d.ref })}
                  />
                </Stack.Item>
                <Stack.Item>
                  <Button
                    icon="binoculars"
                    tooltip="File a scout report of the current state now. Skips the clear report delay."
                    disabled={!d.placed}
                    onClick={() => act('report', { ref: d.ref })}
                  />
                </Stack.Item>
              </Stack>
            </Table.Cell>
          </Table.Row>
        ))}
      </Table>
    </Section>
  );
};

export const DungeonDebugPanel = () => {
  const { data } = useBackend<Data>();
  const { dungeons } = data;

  return (
    <Window width={1120} height={520} theme="parchment">
      <Window.Content scrollable>
        <DungeonTable
          title="On Map"
          dungeons={dungeons.filter((d) => !d.instanced)}
          missingText="not on this map"
        />
        <DungeonTable
          title="Instanced"
          dungeons={dungeons.filter((d) => d.instanced)}
          missingText="not loaded"
        />
      </Window.Content>
    </Window>
  );
};
