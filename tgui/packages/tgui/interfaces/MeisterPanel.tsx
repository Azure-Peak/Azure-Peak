import { type CSSProperties, useState } from 'react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  subtitleStyle,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';
import { InstitutionalTab } from './MeisterPanel/InstitutionalTab';
import { LedgerTab } from './MeisterPanel/LedgerTab';
import { MercenaryTab } from './MeisterPanel/MercenaryTab';
import { PatronageTab } from './MeisterPanel/PatronageTab';
import { PersonalTab } from './MeisterPanel/PersonalTab';
import { PollLevyTab } from './MeisterPanel/PollLevyTab';
import type { Data, TabKey } from './MeisterPanel/types';
import { formatMammon } from './common/format';

const pageTabStyle = (active: boolean): CSSProperties => ({
  ...tabStyle(active),
  padding: '4px 10px',
  whiteSpace: 'nowrap',
});

export const MeisterPanel = () => {
  const { data, act } = useBackend<Data>();
  const [tab, setTab] = useState<TabKey>('personal');

  const accessibleInstitutional = data.funds.some(
    (f) => f.can_issue || f.can_withdraw || f.can_view,
  );
  const accessiblePatronage = data.funds.some(
    (f) => f.has_patronage && data.patron_rosters_static[f.id]?.can_manage,
  );

  return (
    <Window title="Meister" width={620} height={680} theme="parchment">
      <Window.Content scrollable>
        <div
          className="Parchment Parchment--page"
          style={{ ...pageStyle, padding: '18px 20px 14px' }}
        >
          <div style={titleStyle}>The Meister</div>
          <div style={subtitleStyle}>
            Day {data.day} &middot; Personal balance:{' '}
            <span style={{ color: SEAL_AMBER, fontWeight: 'bold' }}>
              {formatMammon(data.account_balance)}m
            </span>
          </div>
          <hr style={rulerStyle} />

          <div style={tabBarStyle}>
            <div
              style={pageTabStyle(tab === 'personal')}
              onClick={() => setTab('personal')}
            >
              Personal
            </div>
            {accessibleInstitutional && (
              <div
                style={pageTabStyle(tab === 'institutional')}
                onClick={() => setTab('institutional')}
              >
                Institutional
              </div>
            )}
            {accessiblePatronage && (
              <div
                style={pageTabStyle(tab === 'patronage')}
                onClick={() => setTab('patronage')}
              >
                Patronage
              </div>
            )}
            <div
              style={pageTabStyle(tab === 'polllevy')}
              onClick={() => setTab('polllevy')}
            >
              Poll Levy
            </div>
            <div
              style={pageTabStyle(tab === 'ledger')}
              onClick={() => setTab('ledger')}
            >
              Ledger
            </div>
            {!!data.merc && (
              <div
                style={pageTabStyle(tab === 'mercenary')}
                onClick={() => setTab('mercenary')}
              >
                Mercenary
              </div>
            )}
          </div>

          {tab === 'personal' && <PersonalTab data={data} act={act} />}
          {tab === 'institutional' && accessibleInstitutional && (
            <InstitutionalTab data={data} act={act} />
          )}
          {tab === 'patronage' && accessiblePatronage && (
            <PatronageTab data={data} act={act} />
          )}
          {tab === 'polllevy' && <PollLevyTab data={data} act={act} />}
          {tab === 'ledger' && <LedgerTab data={data} act={act} />}
          {tab === 'mercenary' && !!data.merc && (
            <MercenaryTab data={data} act={act} />
          )}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--dragons" />
        </div>
      </Window.Content>
    </Window>
  );
};
