import { Button, Section, Stack } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type Tune = {
  name: string;
  desc: string;
  type_path: string;
  known: boolean;
};

type Data = {
  songs: Tune[];
  song_slots_remaining: number;
  rhythms: Tune[];
  rhythm_slots_remaining: number;
  can_unlearn: boolean;
  unlearn_cooldown_text: string;
};

type TuneListProps = {
  title: string;
  tunes: Tune[];
  slots: number;
  kind: 'song' | 'rhythm';
};

const TuneList = (props: TuneListProps) => {
  const { title, tunes, slots, kind } = props;
  const { act, data } = useBackend<Data>();
  const { can_unlearn, unlearn_cooldown_text = '' } = data;

  return (
    <Section
      title={`${title} (${slots} slot${slots !== 1 ? 's' : ''} remaining)`}
    >
      <Stack vertical>
        {tunes.map(({ name, desc, type_path, known }) => (
          <Stack.Item key={type_path}>
            <Button
              fluid
              m={0}
              lineHeight="26px"
              selected={known}
              disabled={known ? !can_unlearn : slots <= 0}
              tooltip={
                known
                  ? can_unlearn
                    ? 'Click to unlearn'
                    : unlearn_cooldown_text
                  : desc
              }
              tooltipPosition="bottom"
              onClick={() =>
                act(`${known ? 'unlearn' : 'learn'}_${kind}`, { type_path })
              }
            >
              {name}
              {!!known && ' (known)'}
            </Button>
          </Stack.Item>
        ))}
      </Stack>
    </Section>
  );
};

export const BardSongbook = () => {
  const { data } = useBackend<Data>();
  const {
    songs = [],
    song_slots_remaining,
    rhythms = [],
    rhythm_slots_remaining,
  } = data;

  return (
    <Window width={400} height={700} title="Songbook">
      <Window.Content scrollable>
        <div className="Parchment__Page" style={{ minHeight: '100%' }}>
          {rhythms.length > 0 && (
            <TuneList
              title="Rhythms"
              tunes={rhythms}
              slots={rhythm_slots_remaining}
              kind="rhythm"
            />
          )}
          <TuneList
            title="Songs"
            tunes={songs}
            slots={song_slots_remaining}
            kind="song"
          />
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--hare-tabor" />
        </div>
      </Window.Content>
    </Window>
  );
};
