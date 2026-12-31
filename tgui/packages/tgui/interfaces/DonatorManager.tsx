import { useMemo, useState } from 'react';
import {
  Box,
  Button,
  Icon,
  Input,
  NoticeBox,
  Section,
  Stack,
  VirtualList,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type Data = {
  tier_one: string[];
  tier_two: string[];
};

type Entry = {
  ckey: string;
  tier: number;
  both: boolean;
};

const MAX_ROWS = 100;
const TIERS = [1, 2];

const toCkey = (text: string) => text.toLowerCase().replace(/[^a-z0-9]/g, '');

const buildEntries = (tierOne: string[], tierTwo: string[]): Entry[] => {
  const byCkey = new Map<string, Entry>();
  for (const ckey of tierTwo) {
    byCkey.set(ckey, { ckey, tier: 2, both: false });
  }
  for (const ckey of tierOne) {
    const existing = byCkey.get(ckey);
    if (existing) {
      existing.both = true;
    } else {
      byCkey.set(ckey, { ckey, tier: 1, both: false });
    }
  }
  return Array.from(byCkey.values()).sort((a, b) =>
    a.ckey.localeCompare(b.ckey),
  );
};

type AddButtonProps = {
  tier: number;
  needle: string;
  exact?: Entry;
  onSetTier: (ckey: string, tier: number) => void;
};

const AddButton = (props: AddButtonProps) => {
  const { tier, needle, exact, onSetTier } = props;
  if (!needle) {
    return <Button disabled>{`Add as Tier ${tier}`}</Button>;
  }
  if (exact && !exact.both && exact.tier === tier) {
    return (
      <Button disabled icon="check">
        {`On Tier ${tier}`}
      </Button>
    );
  }
  return (
    <Button
      icon={exact ? 'right-left' : 'plus'}
      color={exact ? 'average' : 'good'}
      onClick={() => onSetTier(needle, tier)}
    >
      {exact ? `Move to Tier ${tier}` : `Add as Tier ${tier}`}
    </Button>
  );
};

type RowProps = {
  entry: Entry;
  onSetTier: (ckey: string, tier: number) => void;
  onRemove: (ckey: string) => void;
};

const DonatorRow = (props: RowProps) => {
  const { entry, onSetTier, onRemove } = props;
  return (
    <Stack align="center" px={1} py={0.5}>
      <Stack.Item grow>
        {entry.ckey}
        {entry.both && (
          <Box inline color="bad" ml={1}>
            <Icon name="exclamation-triangle" mr={0.5} />
            on both lists
          </Box>
        )}
      </Stack.Item>
      {TIERS.map((tier) => {
        const current = !entry.both && entry.tier === tier;
        return (
          <Stack.Item key={tier}>
            <Button
              selected={current}
              onClick={current ? undefined : () => onSetTier(entry.ckey, tier)}
            >
              {`Tier ${tier}`}
            </Button>
          </Stack.Item>
        );
      })}
      <Stack.Item>
        <Button.Confirm
          icon="trash"
          color="bad"
          confirmContent="Confirm?"
          onClick={() => onRemove(entry.ckey)}
        >
          Remove
        </Button.Confirm>
      </Stack.Item>
    </Stack>
  );
};

export const DonatorManager = () => {
  const { act, data } = useBackend<Data>();
  const { tier_one, tier_two } = data;
  const [query, setQuery] = useState('');

  const entries = useMemo(
    () => buildEntries(tier_one || [], tier_two || []),
    [tier_one, tier_two],
  );
  const needle = toCkey(query);
  const matches = useMemo(
    () =>
      needle ? entries.filter((entry) => entry.ckey.includes(needle)) : entries,
    [entries, needle],
  );
  const shown = matches.slice(0, MAX_ROWS);
  const exact = needle
    ? entries.find((entry) => entry.ckey === needle)
    : undefined;
  const conflicts = entries.filter((entry) => entry.both).length;
  const tierOneCount = entries.filter((entry) => entry.tier === 1).length;
  const tierTwoCount = entries.length - tierOneCount;

  const setTier = (ckey: string, tier: number) =>
    act('set_tier', { ckey, tier });
  const remove = (ckey: string) => act('remove', { ckey });

  return (
    <Window width={560} height={620} theme="parchment">
      <Window.Content>
        <Box className="Parchment" p={1} height="100%">
          <Stack vertical fill>
            <Stack.Item>
              <Section title="Find or add">
                <Stack align="center">
                  <Stack.Item grow>
                    <Input
                      fluid
                      autoFocus
                      placeholder="Search or type a ckey..."
                      value={query}
                      onChange={setQuery}
                    />
                  </Stack.Item>
                  {TIERS.map((tier) => (
                    <Stack.Item key={tier}>
                      <AddButton
                        tier={tier}
                        needle={needle}
                        exact={exact}
                        onSetTier={setTier}
                      />
                    </Stack.Item>
                  ))}
                </Stack>
                {conflicts > 0 && (
                  <NoticeBox danger mt={1} mb={0}>
                    {`${conflicts} ckey${conflicts === 1 ? ' is' : 's are'} on both lists. Pick a tier to fix.`}
                  </NoticeBox>
                )}
                {matches.length > MAX_ROWS && (
                  <Box color="label" mt={1}>
                    {`Showing ${MAX_ROWS} of ${matches.length}. Refine the search to see the rest.`}
                  </Box>
                )}
              </Section>
            </Stack.Item>
            <Stack.Item grow>
              <Section
                fill
                scrollable
                title={`Donators (${entries.length})`}
                buttons={
                  <Box color="label">
                    {`Tier 1: ${tierOneCount} | Tier 2: ${tierTwoCount}`}
                  </Box>
                }
              >
                {shown.length === 0 ? (
                  <NoticeBox>
                    {needle ? 'No donators match.' : 'No donators yet.'}
                  </NoticeBox>
                ) : (
                  <VirtualList>
                    {shown.map((entry, index) => (
                      <Box
                        key={entry.ckey}
                        className={
                          index % 2 === 0 ? 'Parchment__Row--odd' : undefined
                        }
                      >
                        <DonatorRow
                          entry={entry}
                          onSetTier={setTier}
                          onRemove={remove}
                        />
                      </Box>
                    ))}
                  </VirtualList>
                )}
              </Section>
            </Stack.Item>
          </Stack>
        </Box>
      </Window.Content>
    </Window>
  );
};
