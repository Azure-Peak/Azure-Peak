import { useState } from 'react';
import {
  Box,
  Button,
  Dropdown,
  Section,
  Stack,
  Table,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type DungeonRow = {
  ref: string;
  name: string;
  state: 'empty' | 'occupied' | 'cleared';
  placed: boolean;
  active: boolean;
  reoccupy_in: number | null;
  reoccupy_pending: boolean;
  occupant: string | null;
  boss: string | null;
  boss_alive: boolean;
};

type Data = {
  dungeons: DungeonRow[];
  factions: string[];
};

const STATE_COLORS: Record<DungeonRow['state'], string> = {
  empty: 'label',
  occupied: 'bad',
  cleared: 'good',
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

export const DungeonDebugPanel = () => {
  const { act, data } = useBackend<Data>();
  const { dungeons, factions } = data;
  const [faction, setFaction] = useState(factions[0] || '');

  return (
    <Window width={840} height={420}>
      <Window.Content scrollable>
        <Section
          title="Dungeons"
          buttons={
            <Stack align="center">
              <Stack.Item color="label">Occupy with</Stack.Item>
              <Stack.Item>
                <Dropdown
                  width="12em"
                  selected={faction}
                  options={factions}
                  onSelected={(value) => setFaction(value)}
                />
              </Stack.Item>
            </Stack>
          }
        >
          <Table>
            <Table.Row header>
              <Table.Cell>Dungeon</Table.Cell>
              <Table.Cell>State</Table.Cell>
              <Table.Cell>Active</Table.Cell>
              <Table.Cell>Reoccupy</Table.Cell>
              <Table.Cell>Occupant</Table.Cell>
              <Table.Cell>Boss</Table.Cell>
              <Table.Cell collapsing>Actions</Table.Cell>
            </Table.Row>
            {dungeons.map((d) => (
              <Table.Row key={d.ref} className="candystripe">
                <Table.Cell>
                  <Box bold>{d.name}</Box>
                </Table.Cell>
                <Table.Cell color={d.placed ? STATE_COLORS[d.state] : 'label'}>
                  {d.placed ? d.state : 'not on this map'}
                </Table.Cell>
                <Table.Cell color={d.active ? 'good' : 'label'}>
                  {d.active ? 'yes' : 'no'}
                </Table.Cell>
                <Table.Cell color={d.reoccupy_pending ? 'average' : undefined}>
                  {formatReoccupy(d)}
                </Table.Cell>
                <Table.Cell>{d.occupant || '-'}</Table.Cell>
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
                      <Button
                        icon="arrows-rotate"
                        tooltip={`Replace the boss with one from ${faction}`}
                        disabled={!d.placed || !faction}
                        onClick={() => act('occupy', { ref: d.ref, faction })}
                      />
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
                  </Stack>
                </Table.Cell>
              </Table.Row>
            ))}
          </Table>
        </Section>
      </Window.Content>
    </Window>
  );
};
