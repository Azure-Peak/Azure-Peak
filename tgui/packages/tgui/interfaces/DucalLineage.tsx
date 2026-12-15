import { Tooltip } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  sectionHeaderStyle,
  subTabBarStyle,
  subTabStyle,
  titleStyle,
} from './common/parchment';

type Data = {
  relationship: string | null;
  affections: string | null;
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
];

const heirs = [
  [
    'Children',
    'Those whom I have raised as my own, whether of my bloodline, adopted into my family, or entrusted to my care by another noble.',
  ],
  [
    'Siblings',
    'I have no children or wards entrusted to me. The crown will fall to one of my siblings in my passing.',
  ],
  [
    'Nieces / Nephews',
    'Having outlived my siblings and borne no children of my own, I leave the crown to their surviving children.',
  ],
];

export const DucalLineage = () => {
  const { act, data } = useBackend<Data>();
  const married = data.relationship === 'Married';
  const canConfirm =
    !!data.relationship && !!data.heirs && (!married || !!data.affections);

  return (
    <Window width={560} height={420} theme="parchment" canClose={false}>
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>Your story and lineage</div>
          <hr style={rulerStyle} />
          <div style={sectionHeaderStyle}>My relationship status is...</div>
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
          <div style={sectionHeaderStyle}>My affections lay with...</div>
          <div style={subTabBarStyle}>
            {['Men', 'Women', 'Both'].map((choice) => (
              <button
                key={choice}
                type="button"
                disabled={!married}
                style={{
                  ...subTabStyle(married && data.affections === choice),
                  opacity: married ? 1 : 0.4,
                  cursor: married ? 'pointer' : 'default',
                }}
                onClick={() => act('affections', { choice })}
              >
                {choice}
              </button>
            ))}
          </div>
          <div style={sectionHeaderStyle}>The heirs to the crown are my...</div>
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
          <div style={{ marginTop: '22px', textAlign: 'center' }}>
            <button
              type="button"
              disabled={!canConfirm}
              style={inkButtonStyle({ disabled: !canConfirm })}
              onClick={() => act('confirm')}
            >
              Confirm
            </button>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
