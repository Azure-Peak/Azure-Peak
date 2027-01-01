import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  badgeStyle,
  FONT_TITLE,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  SEAL_AMBER,
  SEAL_GREEN,
  subtitleStyle,
} from './common/parchment';

type Data = {
  bounty_amount: number;
  bounty_reason: string;
  can_activate: BooleanLike;
  faction_name: string;
  has_bounty: BooleanLike;
  occupied: BooleanLike;
  subject_name: string;
};

const LABEL_STYLE = { flex: '0 0 110px', color: SEAL_AMBER };

export const Castifico = () => {
  const { act, data } = useBackend<Data>();
  const factionName = data.faction_name || 'the relevant faction';
  const occupied = !!data.occupied;
  const hasBounty = !!data.has_bounty;
  const canActivate = !!data.can_activate;

  return (
    <Window title="Castifico" width={530} height={500} theme="parchment">
      <Window.Content scrollable>
        <ParchmentPage style={{ padding: '12px' }}>
          <div style={subtitleStyle}>
            {factionName} &middot; Penance for the wicked
          </div>

          <div className="Parchment__Sheet Parchment__Card">
            <div
              className="Parchment__Header"
              style={{
                display: 'flex',
                justifyContent: 'space-between',
                alignItems: 'center',
              }}
            >
              Subject Restrained
              <span style={badgeStyle(occupied ? SEAL_GREEN : INK_FAINT)}>
                {occupied ? 'Occupied' : 'Empty'}
              </span>
            </div>
            {occupied ? (
              <>
                <div style={{ fontSize: FONT_TITLE, fontWeight: 'bold' }}>
                  {data.subject_name}
                </div>
                {hasBounty ? (
                  <>
                    <div className="Parchment__Field">
                      <span style={LABEL_STYLE}>Active Bounty</span>
                      <span>{data.bounty_amount} mammon</span>
                    </div>
                    <div className="Parchment__Field">
                      <span style={LABEL_STYLE}>Crimes</span>
                      <span
                        style={{
                          flex: 1,
                          minWidth: 0,
                          overflowWrap: 'anywhere',
                          whiteSpace: 'pre-line',
                        }}
                      >
                        {data.bounty_reason || 'No crimes yet recorded.'}
                      </span>
                    </div>
                  </>
                ) : (
                  <div style={{ color: INK_SOFT }}>No active bounty found.</div>
                )}
              </>
            ) : (
              <div style={{ color: INK_SOFT }}>
                No subject currently buckled to the chair.
              </div>
            )}
          </div>

          <div className="Parchment__Sheet Parchment__Card">
            <p style={{ margin: '0 0 8px' }}>
              This machine is used to claim bounties, afflicting the condemned
              with a cursed collar that weakens them. Such collars are intended
              as a means of penance, and those unfortunate enough to bear one
              may yet atone for their sins and earn their freedom once more.
            </p>
            <p style={{ margin: 0 }}>
              Keys of Absolution can be printed at the Excidium by faction
              leaders, and used to unlock these cursed collars once the
              condemned has repented.
            </p>
          </div>

          <button
            type="button"
            disabled={!canActivate}
            onClick={() => act('activate')}
            style={{
              ...inkButtonStyle({ disabled: !canActivate }),
              flex: 'none',
              marginTop: 'auto',
              padding: '8px 10px',
              fontSize: FONT_TITLE,
            }}
          >
            Activate
            <div style={{ fontWeight: 'normal' }}>Affix the cursed collar</div>
          </button>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
