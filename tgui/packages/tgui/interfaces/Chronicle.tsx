import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { BloodTollTab } from './Chronicle/BloodTollTab';
import { ChronicleNav } from './Chronicle/ChronicleNav';
import { ChurchTab } from './Chronicle/ChurchTab';
import { GodsTab } from './Chronicle/GodsTab';
import { HeroesTab } from './Chronicle/HeroesTab';
import { InfluencesTab } from './Chronicle/InfluencesTab';
import { NotablesTab } from './Chronicle/NotablesTab';
import { OutlawsTab } from './Chronicle/OutlawsTab';
import { StatisticsTab } from './Chronicle/StatisticsTab';
import type { ChronicleData, ChronicleTab } from './Chronicle/types';
import { VillainsTab } from './Chronicle/VillainsTab';
import { WhispersTab } from './Chronicle/WhispersTab';
import { INK_FAINT, pageStyle } from './common/parchment';

const WRITTEN_TABS: ChronicleTab[] = [
  'statistics',
  'blood_toll',
  'church',
  'gods',
  'whispers',
  'heroes',
  'villains',
  'notables',
  'outlaws',
  'influences',
];

export const Chronicle = () => {
  const { data } = useBackend<ChronicleData>();
  const [tab, setTab] = useState<ChronicleTab>('statistics');
  return (
    <Window title="The Chronicle" width={1200} height={800} theme="parchment">
      <Window.Content scrollable>
        <div style={{ ...pageStyle, padding: '10px 18px 18px 18px' }}>
          <ChronicleNav tab={tab} onSelect={setTab} />
          {tab === 'statistics' && (
            <StatisticsTab statistics={data.statistics} />
          )}
          {tab === 'blood_toll' && <BloodTollTab toll={data.blood_toll} />}
          {tab === 'church' && <ChurchTab church={data.church} />}
          {tab === 'gods' && <GodsTab gods={data.gods} />}
          {tab === 'whispers' && <WhispersTab whispers={data.whispers} />}
          {tab === 'heroes' && <HeroesTab heroes={data.heroes} />}
          {tab === 'villains' && <VillainsTab villains={data.villains} />}
          {tab === 'notables' && <NotablesTab notables={data.notables} />}
          {tab === 'outlaws' && <OutlawsTab outlaws={data.outlaws} />}
          {tab === 'influences' && (
            <InfluencesTab
              influences={data.influences}
              psydonLives={data.psydon_lives}
            />
          )}
          {!WRITTEN_TABS.includes(tab) && (
            <div style={{ textAlign: 'center', color: INK_FAINT }}>
              This page has yet to be written.
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
