import type { CSSProperties } from 'react';

import { tintedInk } from '../common/parchment';
import type { ChroniclePerson } from './types';

export const NAME_COLOR = tintedInk('#e6a962');
const GOOD = tintedInk('#5cb85c');
const BAD = tintedInk('#d9534f');

export const panelStyle = (
  background: string,
  border: string,
): CSSProperties => ({
  background,
  border: `1px solid ${border}`,
  borderRadius: '4px',
  marginBottom: '15px',
  minWidth: 0,
  overflowWrap: 'anywhere',
  padding: '12px',
});

export const PersonEntry = (props: {
  person: ChroniclePerson;
  objectiveLabel: string;
  unknownLabel: string;
}) => {
  const { person, objectiveLabel, unknownLabel } = props;
  return (
    <div style={{ marginBottom: '10px' }}>
      <div style={{ marginBottom: '4px' }}>
        {person.known ? (
          <>
            {person.player} was{' '}
            <span style={{ color: NAME_COLOR }}>
              {person.name}
              {!!person.role && ` the ${person.role}`}
            </span>{' '}
            and{' '}
            <span style={{ color: person.dead ? BAD : GOOD }}>
              {person.dead ? 'died' : 'survived'}
            </span>
          </>
        ) : (
          unknownLabel
        )}
      </div>
      {person.objectives.map((objective, index) => (
        <div
          key={index}
          style={{
            borderLeft: '2px solid rgba(128, 128, 128, 0.5)',
            marginBottom: '5px',
            paddingLeft: '8px',
          }}
        >
          {objectiveLabel} #{objective.number}: {objective.text}{' '}
          <span style={{ color: objective.completed ? GOOD : BAD }}>
            ({objective.completed ? 'COMPLETED' : 'FAILED'})
          </span>
        </div>
      ))}
    </div>
  );
};
