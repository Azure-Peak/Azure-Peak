import type { ReactNode } from 'react';

import { INK_SOFT, tintedInk } from '../common/parchment';
import { NAME_COLOR, panelStyle, PersonEntry } from './PersonEntry';
import { CenteredEmpty, TabHeading } from './shared';
import type { VillainsSnapshot } from './types';

const TitledPanel = (props: {
  title: string;
  titleColor: string;
  background: string;
  border: string;
  children: ReactNode;
}) => (
  <div style={panelStyle(props.background, props.border)}>
    <div style={{ color: tintedInk(props.titleColor), marginBottom: '8px' }}>
      {props.title}
    </div>
    <div style={{ marginLeft: '10px' }}>{props.children}</div>
  </div>
);

const VillainPanel = (props: { title: string; children: ReactNode }) => (
  <TitledPanel
    title={props.title}
    titleColor="#d4b4b4"
    background="var(--p-banner-bg-soft)"
    border="var(--p-seal-red-soft)"
  >
    {props.children}
  </TitledPanel>
);

export const VillainsTab = (props: { villains: VillainsSnapshot }) => {
  const { confessors, groups, false_rumours } = props.villains;
  return (
    <>
      <TabHeading color="#d4b4b4">Villains of the Realm</TabHeading>
      {confessors.length === 0 && groups.length === 0 && (
        <div style={{ marginBottom: '15px' }}>
          <CenteredEmpty>The Realm has no villains... for now</CenteredEmpty>
        </div>
      )}
      {confessors.length > 0 && (
        <VillainPanel title="Confessed Heretics">
          {confessors.map((name, index) => (
            <div key={index} style={{ color: NAME_COLOR }}>
              {name}
            </div>
          ))}
        </VillainPanel>
      )}
      {groups.map((group, index) => (
        <VillainPanel key={index} title={group.name}>
          {group.members.map((member, memberIndex) => (
            <PersonEntry
              key={memberIndex}
              person={member}
              objectiveLabel="Objective"
              unknownLabel="Unknown Villain"
            />
          ))}
        </VillainPanel>
      ))}
      {false_rumours.length > 0 && (
        <TitledPanel
          title="Whispers and Rumours"
          titleColor="#cfcfa0"
          background="color-mix(in srgb, var(--p-seal-amber) 12%, transparent)"
          border="var(--p-seal-amber)"
        >
          {false_rumours.map((rumour, index) => (
            <div
              key={index}
              style={{ color: INK_SOFT, fontStyle: 'italic' }}
            >
              The rumours about {rumour} were false.
            </div>
          ))}
        </TitledPanel>
      )}
    </>
  );
};
