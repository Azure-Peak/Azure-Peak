import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

const THEME_COLORS = {
  base: 'var(--color-base)',
  border: 'var(--color-border)',
  good: 'var(--color-good)',
  label: 'var(--color-label)',
  section: 'var(--color-section)',
  text: 'var(--color-text)',
};

type Data = {
  bounty_amount: number;
  bounty_reason: string;
  can_activate: BooleanLike;
  faction_name: string;
  has_bounty: BooleanLike;
  occupied: BooleanLike;
  subject_name: string;
};

export const Castifico = () => {
  const { act, data } = useBackend<Data>();
  const factionName = data.faction_name || 'the relevant faction';
  const occupied = !!data.occupied;
  const hasBounty = !!data.has_bounty;
  const canActivate = !!data.can_activate;

  return (
    <Window title="CASTIFICO" width={530} height={525}>
      <Window.Content fitted>
        <div
          style={{
            boxSizing: 'border-box',
            width: '100%',
            height: '100%',
            padding: '12px',
            border: `1px solid ${THEME_COLORS.border}`,
            borderRadius: '8px',
            backgroundColor: THEME_COLORS.base,
            color: THEME_COLORS.text,
            display: 'flex',
            flexDirection: 'column',
            gap: '12px',
            fontFamily: 'var(--font-family)',
          }}
        >
          <header
            style={{
              paddingBottom: '14px',
              borderBottom: `1px solid ${THEME_COLORS.border}`,
              textAlign: 'center',
            }}
          >
            <div
              style={{
                color: THEME_COLORS.label,
                fontSize: '11px',
                letterSpacing: '0.06em',
                textTransform: 'uppercase',
              }}
            >
              {factionName}
            </div>
            <div
              style={{
                marginTop: '4px',
                fontSize: '22px',
                fontWeight: 'bold',
              }}
            >
              CASTIFICO
            </div>
            <div style={{ color: THEME_COLORS.label, fontSize: '11px' }}>
              PENANCE FOR THE WICKED
            </div>
          </header>

          <section
            style={{
              padding: '10px',
              border: `1px solid ${THEME_COLORS.border}`,
              borderRadius: '7px',
              backgroundColor: THEME_COLORS.section,
            }}
          >
            <div
              style={{
                marginBottom: '8px',
                color: THEME_COLORS.label,
                fontSize: '11px',
                letterSpacing: '0.04em',
              }}
            >
              SUBJECT RESTRAINED
            </div>
            <div
              style={{
                display: 'flex',
                alignItems: 'center',
                gap: '10px',
              }}
            >
              <div style={{ flex: 1 }}>
                <div style={{ fontWeight: 'bold' }}>
                  {occupied ? data.subject_name : 'Empty'}
                </div>
                {occupied ? (
                  hasBounty ? (
                    <>
                      <div
                        style={{
                          marginTop: '2px',
                          color: THEME_COLORS.label,
                          fontSize: '11px',
                        }}
                      >
                        Active Bounty: {data.bounty_amount} mammon
                      </div>
                      <div
                        style={{
                          color: THEME_COLORS.text,
                          fontSize: '11px',
                          overflowWrap: 'anywhere',
                          whiteSpace: 'pre-line',
                          opacity: 0.8,
                        }}
                      >
                        Crimes:{' '}
                        {data.bounty_reason || 'No crimes yet recorded.'}
                      </div>
                    </>
                  ) : (
                    <div
                      style={{
                        color: THEME_COLORS.text,
                        fontSize: '11px',
                        opacity: 0.8,
                      }}
                    >
                      No active bounty found.
                    </div>
                  )
                ) : (
                  <div
                    style={{
                      color: THEME_COLORS.text,
                      fontSize: '11px',
                      opacity: 0.8,
                    }}
                  >
                    No subject currently buckled to the chair.
                  </div>
                )}
              </div>
              <span
                style={{
                  padding: '2px 7px',
                  border: `1px solid ${THEME_COLORS.border}`,
                  borderRadius: '10px',
                  backgroundColor: THEME_COLORS.base,
                  color: occupied ? THEME_COLORS.good : THEME_COLORS.label,
                  fontSize: '10px',
                  fontWeight: 'bold',
                }}
              >
                {occupied ? 'OCCUPIED' : 'EMPTY'}
              </span>
            </div>
          </section>

          <section
            style={{
              color: THEME_COLORS.text,
              fontSize: '13px',
              textAlign: 'center',
            }}
          >
            <p style={{ margin: '0 0 8px', lineHeight: 1.4 }}>
              This machine is used to claim bounties, afflicting the condemned
              with a cursed collar that weakens them. Such collars are intended
              as a means of penance, and those unfortunate enough to bear one
              may yet earn their freedom through co-operation.
            </p>
            <p style={{ margin: 0, lineHeight: 1.4 }}>
              Keys of Absolution can be printed at the Excidium by faction
              leaders, and used to unlock these collars once the condemned has
              repented.
            </p>
          </section>

          <section
            style={{
              paddingTop: '10px',
              borderTop: `1px solid ${THEME_COLORS.border}`,
              color: THEME_COLORS.label,
              fontSize: '12px',
              fontStyle: 'italic',
              lineHeight: 1.4,
              textAlign: 'center',
            }}
          >
            You are encouraged to devise creative means by which your prisoner
            might work off their debt to {factionName} and earn their freedom -
            or alternatively, simply release them, leaving them to wander the
            realm bearing the cursed collar around their neck as a lasting mark
            of shame.
          </section>

          <div
            style={{
              marginTop: 'auto',
              display: 'flex',
              gap: '10px',
            }}
          >
            <button
              type="button"
              disabled={!canActivate}
              onClick={() => act('activate')}
              style={{
                flex: 1,
                padding: '12px 6px',
                border: `1px solid ${THEME_COLORS.border}`,
                borderRadius: '6px',
                backgroundColor: THEME_COLORS.section,
                color: canActivate ? THEME_COLORS.label : THEME_COLORS.text,
                cursor: canActivate ? 'pointer' : 'not-allowed',
                fontFamily: 'inherit',
                textAlign: 'center',
                opacity: canActivate ? 1 : 0.6,
              }}
            >
              <div style={{ fontSize: '15px', fontWeight: 'bold' }}>
                ACTIVATE
              </div>
              <div style={{ marginTop: '4px', fontSize: '10px' }}>
                AFFIX THE CURSED COLLAR
              </div>
            </button>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
