import { Tooltip } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  subTabBarStyle,
  subTabStyle,
  titleStyle,
} from './common/parchment';

type Data = {
  relationship: string | null;
  affections: string[];
  heirs: string | null;
};

const relationships = [
  ['Married', 'I am wed, with a spouse - my consort.'],
  [
    'Single',
    'I have yet to marry, and may have to deal with suitors arriving to claim my hand.',
  ],
  [
    'Widowed',
    'I was married once, yet my spouse has passed - gone, but not forgotten. I refuse to wed again, and suitors are turned away.',
  ],
  [
    'Polygamous',
    'I am wed, though the bonds of matrimony need not bind my affections to one alone. My court may yet entertain several consorts, as well as any other suitors who would seek my heart.',
  ],
];

const heirs = [
  [
    'Children',
    'Those whom I have raised as my own, whether of my bloodline, adopted into my family, or permanently entrusted to my care by another noble.',
  ],
  [
    'Siblings',
    'I have no children or wards entrusted to me. The crown will fall to one of my siblings in my passing.',
  ],
  [
    'Nieces & Nephews',
    'Having outlived my siblings and borne no children of my own, I leave the crown to their surviving children.',
  ],
  [
    'Cousins',
    'My family tree is barren; with no surviving immediate family to inherit the throne. Instead, I look to my closest cousins to carry on the crown.',
  ],
];
const affections = ['Men', 'Women', 'Others'];

export const DucalLineage = () => {
  const { act, data } = useBackend<Data>();
  const consortEligible =
    data.relationship === 'Married' || data.relationship === 'Polygamous';
  const canConfirm =
    !!data.relationship &&
    !!data.heirs &&
    (!consortEligible || data.affections.length > 0);

  return (
    <Window width={580} height={590} theme="parchment" canClose={false}>
      <Window.Content scrollable>
        <div className="Parchment Parchment--page" style={pageStyle}>
          <div style={titleStyle}>Your Story & Lineage</div>
          <hr style={rulerStyle} />
          <div style={cardStyle}>
            You are encouraged to write your own story as to how your character
            ascended to the throne. Perhaps your house has ruled for
            generations, passing the crown from one heir to the next, or perhaps
            they only recently seized power. Whatever the circumstances of your
            ascension, you and your family have made Azuria your home and the
            seat of your legacy, however distant or tenuous your familial ties
            may be.
          </div>
          <div className="Parchment__Sheet Parchment__Card">
            <div className="Parchment__Header">
              My relationship status is...
            </div>
            <div style={subTabBarStyle}>
              {relationships.map(([choice, description]) => (
                <Tooltip key={choice} content={description}>
                  <button
                    type="button"
                    style={subTabStyle(data.relationship === choice)}
                    onClick={() => act('relationship', { choice })}
                  >
                    {choice}
                  </button>
                </Tooltip>
              ))}
            </div>
            <div className="Parchment__Header">My affections lay with...</div>
            <div style={subTabBarStyle}>
              {affections.map((choice) => {
                const selected = data.affections.includes(choice);
                return (
                  <button
                    key={choice}
                    type="button"
                    aria-pressed={selected}
                    disabled={!consortEligible}
                    style={{
                      ...subTabStyle(consortEligible && selected),
                      opacity: consortEligible ? 1 : 0.4,
                      cursor: consortEligible ? 'pointer' : 'default',
                    }}
                    onClick={() => act('affections', { choice })}
                  >
                    <span
                      aria-hidden="true"
                      style={{
                        width: '0.9em',
                        height: '0.9em',
                        border: '1px solid currentColor',
                        display: 'inline-flex',
                        alignItems: 'center',
                        justifyContent: 'center',
                        marginRight: '0.4em',
                      }}
                    >
                      {selected ? '✓' : ''}
                    </span>
                    {choice}
                  </button>
                );
              })}
            </div>
            <div className="Parchment__Header">
              The heirs to the crown are my...
            </div>
            <div style={subTabBarStyle}>
              {heirs.map(([choice, description]) => (
                <Tooltip key={choice} content={description}>
                  <button
                    type="button"
                    style={subTabStyle(data.heirs === choice)}
                    onClick={() => act('heirs', { choice })}
                  >
                    {choice}
                  </button>
                </Tooltip>
              ))}
            </div>
          </div>
          <div style={{ marginTop: '8px', textAlign: 'center' }}>
            <button
              type="button"
              disabled={!canConfirm}
              style={inkButtonStyle({ disabled: !canConfirm })}
              onClick={() => act('confirm')}
            >
              Confirm
            </button>
          </div>
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--griffin" />
        </div>
      </Window.Content>
    </Window>
  );
};
