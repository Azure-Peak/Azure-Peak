import { panelStyle, PersonEntry } from './PersonEntry';
import { CenteredEmpty, TabHeading } from './shared';
import type { ChroniclePerson } from './types';

export const HeroesTab = (props: { heroes: ChroniclePerson[] }) => (
  <>
    <TabHeading color="#e6e6e6">Heroes of the Realm</TabHeading>
    {props.heroes.length === 0 && (
      <CenteredEmpty>Psydon was the last hero to live</CenteredEmpty>
    )}
    <div
      style={{
        display: 'grid',
        gridTemplateColumns: 'repeat(auto-fill, minmax(400px, 1fr))',
        columnGap: '20px',
      }}
    >
      {props.heroes.map((hero, index) => (
        <div
          key={index}
          style={panelStyle(
            'rgba(128, 128, 128, 0.12)',
            'rgba(128, 128, 128, 0.45)',
          )}
        >
          <PersonEntry
            person={hero}
            objectiveLabel="Quest"
            unknownLabel="Unknown Hero"
          />
        </div>
      ))}
    </div>
  </>
);
