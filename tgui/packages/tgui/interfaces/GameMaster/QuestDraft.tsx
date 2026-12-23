import {
  Box,
  Button,
  Dropdown,
  Input,
  LabeledList,
  NumberInput,
  Section,
  Stack,
  TextArea,
  Tooltip,
} from 'tgui-core/components';

import { useBackend } from '../../backend';
import { QuestEntryList } from './QuestEntryList';
import { QuestItemPicker } from './QuestItemPicker';
import {
  ELLIPSIS,
  type GameMasterData,
  isNotoriousKind,
  TRAILING,
  toTitle,
} from './types';

const ROLLED_FACTION_LABEL = 'Roll from region';

export function QuestDraft() {
  const { act, data } = useBackend<GameMasterData>();
  const { quest, quest_static } = data;
  if (!quest) {
    return null;
  }

  const recovery = quest.kind === quest_static.recovery_kind;
  const notorious = isNotoriousKind(quest.kind, quest_static);
  const levy = Math.round(quest.reward * quest.levy_rate);
  const guild = Math.round(quest.reward * quest_static.guild_cut_rate);
  const mobThreat = quest.mobs.reduce(
    (sum, mob) => sum + (mob.threat ?? 0) * mob.count,
    0,
  );

  function setField(field: string, value: string | number | boolean) {
    act('quest_set_field', { field, value });
  }

  const kinds = [
    { kind: quest_static.kill_kind, label: 'Kill Quest' },
    { kind: quest_static.recovery_kind, label: 'Recovery Quest' },
    { kind: quest_static.notorious_kind, label: 'Notorious' },
    { kind: quest_static.infamous_kind, label: 'Infamous' },
  ];
  const regionOptions = quest.regions.map((region) => ({
    value: region.name,
    displayText: `${region.name} (${region.free_landmarks} free)`,
  }));
  const destinationOptions = quest_static.destinations.map((destination) => ({
    value: destination.path,
    displayText: destination.name,
  }));
  const factionOptions = [
    { value: '', displayText: ROLLED_FACTION_LABEL },
    ...quest_static.notorious_factions.map((faction) => ({
      value: faction.id,
      displayText: faction.name,
    })),
  ];
  const factionName = quest_static.notorious_factions.find(
    (faction) => faction.id === quest.faction,
  )?.name;

  return (
    <Section
      fill
      scrollable
      className="GameMaster__pane"
      title="Quest"
      buttons={
        <>
          <Button.Confirm
            compact
            color="bad"
            onClick={() => {
              act('quest_reset');
            }}
          >
            Reset
          </Button.Confirm>
          <Button
            compact
            color="good"
            icon="scroll"
            disabled={!quest.ready || !!quest.posted}
            onClick={() => {
              act('quest_post');
            }}
          >
            {quest.posted ? 'Posted' : 'Post'}
          </Button>
        </>
      }
    >
      <LabeledList>
        <LabeledList.Item label="Type">
          {kinds.map((entry) => (
            <Button
              key={entry.kind}
              selected={quest.kind === entry.kind}
              onClick={() => {
                setField('kind', entry.kind);
              }}
            >
              {entry.label}
            </Button>
          ))}
        </LabeledList.Item>
        <LabeledList.Item
          label="Title"
          labelColor={quest.title || notorious ? undefined : 'bad'}
        >
          <Input
            fluid
            expensive
            maxLength={quest_static.title_len}
            placeholder={
              notorious
                ? `Bring down ${quest.boss_name || 'the boss'}`
                : undefined
            }
            value={quest.title}
            onChange={(value) => {
              setField('title', value);
            }}
          />
        </LabeledList.Item>
        {notorious ? (
          <>
            <LabeledList.Item label="Faction">
              <Dropdown
                fluid
                options={factionOptions}
                selected={quest.faction ?? ''}
                displayText={factionName ?? ROLLED_FACTION_LABEL}
                onSelected={(value) => {
                  setField('faction', value);
                }}
              />
            </LabeledList.Item>
            <LabeledList.Item
              label="Boss"
              labelColor={quest.boss || quest.boss_rollable ? undefined : 'bad'}
            >
              {quest.boss ? (
                <Stack align="center">
                  <Stack.Item grow style={ELLIPSIS}>
                    <Tooltip content={quest.boss.path}>
                      <Box style={ELLIPSIS}>{quest.boss.name}</Box>
                    </Tooltip>
                  </Stack.Item>
                  <Stack.Item style={TRAILING}>
                    tp {quest.boss.threat}
                  </Stack.Item>
                  <Stack.Item>
                    <Button
                      icon="xmark"
                      color="transparent"
                      onClick={() => {
                        act('quest_clear_boss');
                      }}
                    />
                  </Stack.Item>
                </Stack>
              ) : (
                <Box color="label">
                  {quest.boss_rollable
                    ? 'Rolled from the faction'
                    : 'This faction has no boss to roll. Pick one.'}
                </Box>
              )}
            </LabeledList.Item>
            <LabeledList.Item label="Boss name">
              <Input
                fluid
                expensive
                maxLength={quest_static.foe_len}
                placeholder="Rolled"
                value={quest.boss_name}
                onChange={(value) => {
                  setField('boss_name', value);
                }}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Gender">
              <Button
                selected={!quest.boss_gender}
                onClick={() => {
                  setField('boss_gender', '');
                }}
              >
                Rolled
              </Button>
              {quest_static.boss_genders.map((gender) => (
                <Button
                  key={gender}
                  selected={quest.boss_gender === gender}
                  onClick={() => {
                    setField('boss_gender', gender);
                  }}
                >
                  {toTitle(gender)}
                </Button>
              ))}
            </LabeledList.Item>
          </>
        ) : (
          <>
            <LabeledList.Item label="Description" verticalAlign="top">
              <TextArea
                fluid
                expensive
                height="3em"
                maxLength={quest_static.description_len}
                placeholder={recovery ? undefined : quest_static.kill_objective}
                value={quest.description}
                onChange={(value) => {
                  setField('description', value);
                }}
              />
            </LabeledList.Item>
            <LabeledList.Item label="Foes">
              <Stack align="center">
                <Stack.Item basis="30%">
                  <Input
                    fluid
                    expensive
                    maxLength={quest_static.foe_len}
                    placeholder={quest_static.default_group_word}
                    value={quest.group_word}
                    onChange={(value) => {
                      setField('group_word', value);
                    }}
                  />
                </Stack.Item>
                <Stack.Item color="label">of</Stack.Item>
                <Stack.Item grow>
                  <Input
                    fluid
                    expensive
                    maxLength={quest_static.foe_len}
                    placeholder={quest_static.default_foe_name}
                    value={quest.foe_name}
                    onChange={(value) => {
                      setField('foe_name', value);
                    }}
                  />
                </Stack.Item>
              </Stack>
            </LabeledList.Item>
          </>
        )}
        <LabeledList.Item
          label="Region"
          labelColor={quest.region ? undefined : 'bad'}
        >
          <Dropdown
            fluid
            options={regionOptions}
            selected={quest.region}
            onSelected={(value) => {
              setField('region', value);
            }}
          />
        </LabeledList.Item>
        <LabeledList.Item label={notorious ? 'Solo reward' : 'Reward'}>
          <NumberInput
            width="5rem"
            minValue={0}
            maxValue={quest_static.max_reward}
            step={1}
            value={quest.reward}
            onChange={(value) => {
              setField('reward', value);
            }}
          />
          <Box inline ml={1} color="label">
            Purse {quest.reward - levy - guild}
          </Box>
        </LabeledList.Item>
        <LabeledList.Item label="Threat bands">
          <NumberInput
            width="5rem"
            minValue={0}
            maxValue={quest_static.max_threat_bands}
            step={1}
            value={quest.threat_bands}
            onChange={(value) => {
              setField('threat_bands', value);
            }}
          />
        </LabeledList.Item>
        <LabeledList.Item label="Posting">
          <Button
            selected={!quest.on_floor}
            onClick={() => {
              setField('on_floor', false);
            }}
          >
            Ledger
          </Button>
          <Button
            selected={!!quest.on_floor}
            onClick={() => {
              setField('on_floor', true);
            }}
          >
            Floor
          </Button>
        </LabeledList.Item>
        {!quest.on_floor && !notorious && (
          <LabeledList.Item label="Fellowship">
            <NumberInput
              width="5rem"
              minValue={1}
              maxValue={quest_static.max_fellowship}
              step={1}
              value={quest.fellowship_size}
              onChange={(value) => {
                setField('fellowship_size', value);
              }}
            />
          </LabeledList.Item>
        )}
        {recovery && (
          <>
            <LabeledList.Item
              label="Shipment"
              labelColor={quest.shipment_name ? undefined : 'bad'}
            >
              <Input
                fluid
                expensive
                maxLength={quest_static.title_len}
                value={quest.shipment_name}
                onChange={(value) => {
                  setField('shipment_name', value);
                }}
              />
            </LabeledList.Item>
            <LabeledList.Item
              label="Delivery"
              labelColor={quest.destination ? undefined : 'bad'}
            >
              <Dropdown
                fluid
                options={destinationOptions}
                selected={quest.destination}
                onSelected={(value) => {
                  setField('destination', value);
                }}
              />
            </LabeledList.Item>
          </>
        )}
        <LabeledList.Item label="Crimes" verticalAlign="top">
          <TextArea
            fluid
            expensive
            height="4.5em"
            maxLength={quest_static.crimes_len}
            placeholder="Whereof they stand accused of:"
            value={quest.crimes}
            onChange={(value) => {
              setField('crimes', value);
            }}
          />
        </LabeledList.Item>
      </LabeledList>
      {notorious && (
        <QuestEntryList
          title="Lieutenants"
          entries={quest.lieutenants}
          total={quest.lieutenant_total}
          cap={quest_static.mob_cap}
          summary="weights"
          onCount={(path, count) => {
            act('quest_set_lieutenant_count', { path, count });
          }}
        >
          {!quest.lieutenants.length && (
            <Box color="label">Rolled from the faction</Box>
          )}
        </QuestEntryList>
      )}
      <QuestEntryList
        title={notorious ? 'Goons' : 'Mobs'}
        entries={quest.mobs}
        total={quest.mob_total}
        cap={quest_static.mob_cap}
        summary={notorious ? 'weights' : `tp ${mobThreat}`}
        onCount={(path, count) => {
          act('quest_set_mob_count', { path, count });
        }}
      >
        {notorious && !quest.mobs.length && (
          <Box color="label">Rolled from the faction</Box>
        )}
      </QuestEntryList>
      {recovery && <QuestItemPicker />}
    </Section>
  );
}
