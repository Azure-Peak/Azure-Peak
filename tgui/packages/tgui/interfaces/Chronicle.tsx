import { useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { BloodTollTab } from './Chronicle/BloodTollTab';
import { ChronicleNav } from './Chronicle/ChronicleNav';
import { ChurchTab } from './Chronicle/ChurchTab';
import { EconomicsTab } from './Chronicle/EconomicsTab';
import { GodsTab } from './Chronicle/GodsTab';
import { HeroesTab } from './Chronicle/HeroesTab';
import { InfluencesTab } from './Chronicle/InfluencesTab';
import { NotablesTab } from './Chronicle/NotablesTab';
import { OutlawsTab } from './Chronicle/OutlawsTab';
import { StatisticsTab } from './Chronicle/StatisticsTab';
import type { ChronicleData, ChronicleTab } from './Chronicle/types';
import { VillainsTab } from './Chronicle/VillainsTab';
import { WhispersTab } from './Chronicle/WhispersTab';
import { pageStyle } from './common/parchment';

export const Chronicle = () => {
  const { data } = useBackend<ChronicleData>();
  const [tab, setTab] = useState<ChronicleTab>('statistics');
  return (
    <Window title="The Chronicle" width={1200} height={800} theme="parchment">
      <Window.Content scrollable>
        <div
          className="Parchment"
          style={{
            ...pageStyle,
            display: 'flex',
            flexDirection: 'column',
            padding: '10px 18px',
          }}
        >
          <ChronicleNav tab={tab} onSelect={setTab} />
          <div className="Parchment__Sheet" style={{ padding: '14px 12px' }}>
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
            {tab === 'economics' && <EconomicsTab economics={data.economics} />}
          </div>
          <div className="Parchment__Figure Parchment__Figure--phoenix" />
        </div>
      </Window.Content>
    </Window>
  );
};
