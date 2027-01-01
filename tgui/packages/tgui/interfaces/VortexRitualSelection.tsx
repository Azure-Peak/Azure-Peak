import { useState } from 'react';
import {
  Box,
  Button,
  Icon,
  NoticeBox,
  Section,
  Stack,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type IngredientLine = {
  name: string;
  required: number;
};

type RitualChoice = {
  id: string;
  name: string;
  desc: string;
  channel_time: number;
  has_materials: boolean;
  ingredients: IngredientLine[];
};

type Data = {
  rituals: RitualChoice[];
};

export const VortexRitualSelection = () => {
  const { act, data } = useBackend<Data>();
  const [selectedRitualId, setSelectedRitualId] = useState<string | null>(null);

  const { rituals = [] } = data;
  const selectedRitual = rituals.find((r) => r.id === selectedRitualId);

  const handleSelectRitual = (ritualId: string) => {
    setSelectedRitualId(ritualId);
  };

  const handleConfirm = () => {
    if (selectedRitual) {
      act('execute_ritual', {
        ritual_id: selectedRitual.id,
      });
    }
  };

  return (
    <Window
      theme="parchment"
      width={850}
      height={600}
      title="Vortex Ritual Chamber"
    >
      <Window.Content>
        <Stack fill>
          <Stack.Item grow={1} basis={0}>
            <Section title="Available Invocations" fill fitted scrollable>
              <NoticeBox info m={1}>
                <Icon name="eye" /> Choose an abyssal ritual to execute.
              </NoticeBox>
              {rituals.length === 0 && (
                <NoticeBox m={1}>No rituals are available.</NoticeBox>
              )}
              <div className="Parchment__Rows">
                {rituals.map((ritual) => (
                  <Box
                    key={ritual.id}
                    className={classes([
                      'Parchment__Choice',
                      selectedRitualId === ritual.id &&
                        'Parchment__Choice--selected',
                    ])}
                    onClick={() => handleSelectRitual(ritual.id)}
                  >
                    <Box bold>{ritual.name}</Box>
                    <Box color="label" fontSize="0.9em">
                      Status:{' '}
                      {ritual.has_materials ? 'Ready' : 'Missing Materials'}
                    </Box>
                    <Box color="label" fontSize="0.9em" italic>
                      {ritual.desc}
                    </Box>
                  </Box>
                ))}
              </div>
            </Section>
          </Stack.Item>

          <Stack.Item grow={1.5} basis={0} overflowY="auto">
            {selectedRitual ? (
              <Box>
                <Section title="Ritual Details">
                  <Box bold>{selectedRitual.name}</Box>
                  <Box color="label" fontSize="0.9em">
                    Channel Time: {selectedRitual.channel_time} seconds
                  </Box>
                </Section>

                <Section title="Required Materials">
                  {selectedRitual.ingredients.length === 0 && (
                    <NoticeBox info>No external offerings required.</NoticeBox>
                  )}
                  {selectedRitual.ingredients.map((ing) => (
                    <Box key={ing.name} fontSize="0.9em">
                      {ing.required}x {ing.name}
                    </Box>
                  ))}
                </Section>

                <Section title="Ritual Readiness">
                  {selectedRitual.has_materials ? (
                    <NoticeBox info>
                      <Icon name="gift" /> All alignment materials are arrayed
                      on the outer rim.
                    </NoticeBox>
                  ) : (
                    <NoticeBox>
                      <Icon name="gift" /> Materials are missing or incorrectly
                      placed.
                    </NoticeBox>
                  )}
                </Section>

                <Button
                  fluid
                  mt={1}
                  color="good"
                  disabled={!selectedRitual.has_materials}
                  onClick={handleConfirm}
                >
                  Accept Vision
                </Button>
              </Box>
            ) : (
              <NoticeBox info>Select a vision from the left.</NoticeBox>
            )}
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
