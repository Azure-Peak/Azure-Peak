import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  titleStyle,
} from './common/parchment';

type Data = {
  voter_label: string;
  yes: number;
  no: number;
  abstain: number;
  my_vote: string | null;
  seconds_left: number;
};

export const ChallengeVote = () => {
  const { act, data } = useBackend<Data>();

  const choices = [
    { id: 'yes', label: 'Yes', count: data.yes, color: SEAL_GREEN },
    { id: 'no', label: 'No', count: data.no, color: SEAL_RED },
    {
      id: 'abstain',
      label: 'Abstain',
      count: data.abstain,
      color: SEAL_AMBER,
    },
  ];

  return (
    <Window
      title="Greater Challenge (PVP)"
      width={480}
      height={400}
      theme="parchment"
    >
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>
            Do you wish to summon a GREATER challenge?
          </div>
          <div style={{ ...titleStyle, color: SEAL_RED }}>THIS IS PVP</div>
          <div style={rulerStyle} />
          <p>
            Note: This means one or more player ghosts will potentially take
            over the boss, improving your chances of gaining artifacts and your
            rewards. You will NOT be revived if you lose the fight, but limbs
            and organs will be reattached.
          </p>
          <div>
            Votes from {data.voter_label} ({data.seconds_left}s left):
          </div>
          {choices.map((choice) => (
            <div
              key={choice.id}
              style={{
                display: 'flex',
                alignItems: 'center',
                gap: '12px',
                marginTop: '6px',
              }}
            >
              <button
                type="button"
                style={{
                  ...inkButtonStyle({ color: choice.color }),
                  width: '110px',
                }}
                onClick={() => act('vote', { choice: choice.id })}
              >
                {choice.label}
              </button>
              <b>{choice.count}</b>
              {data.my_vote === choice.id && <span>Your vote</span>}
            </div>
          ))}
        </div>
      </Window.Content>
    </Window>
  );
};
