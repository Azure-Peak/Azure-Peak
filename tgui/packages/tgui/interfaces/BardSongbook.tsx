import { Button, Section } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { BardRhythmSection } from './BardRhythm';

type Song = {
  name: string;
  desc: string;
  type_path: string;
  known: boolean;
};

type Rhythm = {
  name: string;
  desc: string;
  type_path: string;
  known: boolean;
};

type Data = {
  songs: Song[];
  song_slots_remaining: number;
  rhythms: Rhythm[];
  rhythm_slots_remaining: number;
  can_unlearn: boolean;
  unlearn_cooldown_text: string;
};

export const BardSongbook = () => {
  const { data, act } = useBackend<Data>();
  const {
    songs = [],
    song_slots_remaining,
    rhythms = [],
    rhythm_slots_remaining,
    can_unlearn,
    unlearn_cooldown_text = '',
  } = data;

  return (
    <Window theme="parchment" width={400} height={560} title="Songbook">
      <Window.Content scrollable>
        <div className="Parchment__Page" style={{ minHeight: '100%' }}>
          {rhythms.length > 0 && (
            <BardRhythmSection
              rhythms={rhythms}
              slots_remaining={rhythm_slots_remaining}
              can_unlearn={can_unlearn}
              unlearn_cooldown_text={unlearn_cooldown_text}
            />
          )}
          <Section
            title={`Songs (${song_slots_remaining} slot${song_slots_remaining !== 1 ? 's' : ''} remaining)`}
            fitted
          >
            <div className="Parchment__Pick">
              {songs.map((song) => (
                <div key={song.type_path}>
                  {song.known ? (
                    <Button
                      fluid
                      tooltip={
                        can_unlearn ? 'Click to unlearn' : unlearn_cooldown_text
                      }
                      tooltipPosition="bottom"
                      disabled={!can_unlearn}
                      onClick={() =>
                        act('unlearn_song', {
                          type_path: song.type_path,
                        })
                      }
                    >
                      {song.name} (known)
                    </Button>
                  ) : (
                    <Button
                      fluid
                      tooltip={song.desc}
                      tooltipPosition="bottom"
                      disabled={song_slots_remaining <= 0}
                      onClick={() =>
                        act('learn_song', {
                          type_path: song.type_path,
                        })
                      }
                    >
                      {song.name}
                    </Button>
                  )}
                </div>
              ))}
            </div>
          </Section>
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--hare-tabor" />
        </div>
      </Window.Content>
    </Window>
  );
};
