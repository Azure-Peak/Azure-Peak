import type { CSSProperties } from 'react';

import { formatMammon } from '../common/format';
import {
  ellipsisCellStyle,
  FONT_BODY,
  FONT_SMALL,
  INK,
  INK_SOFT,
  SEAL_GREEN,
  SEAL_RED,
} from '../common/parchment';
import {
  encampmentStatus,
  encampmentThreat,
} from '../Noticeboard/AvisaSections/EncampmentsSection';
import { ATCLoanSection } from './ATCLoanSection';
import type { Data, EconomicEvent } from './types';

const headerStyle: CSSProperties = {
  display: 'flex',
  justifyContent: 'space-between',
  alignItems: 'baseline',
};

const bleedStyle: CSSProperties = { margin: '-6px -12px 0' };

const smallSoft: CSSProperties = { fontSize: FONT_SMALL, color: INK_SOFT };

export const DispatchesView = (props: { data: Data }) => {
  const { data } = props;
  const events = data.events || [];
  const blockades = data.blockades || [];
  const encampments = data.encampments || [];
  const vault = data.vault;

  const p = data.banditry_projection;
  const hasBrigands = !!p && (p.total > 0 || p.debt > 0 || p.hoard_total > 0);

  const loan = data.atc_loan;
  const hasLoan =
    !!loan?.can_view &&
    (!!loan.available || loan.loans_drawn > 0 || !!loan.arrears_consumed);

  return (
    <div
      style={{
        flex: '1 0 auto',
        display: 'grid',
        gridTemplateColumns: 'minmax(0, 1.25fr) minmax(0, 1fr)',
        gap: '10px',
        alignItems: 'start',
        marginBottom: '10px',
      }}
    >
      <div
        style={{
          alignSelf: 'stretch',
          display: 'flex',
          flexDirection: 'column',
        }}
      >
        <div className="Parchment__Sheet">
          <div className="Parchment__Header" style={headerStyle}>
            Active Economic Events
          </div>
          {events.length ? (
            <div className="Parchment__Rows">
              {events.map((e) => (
                <EventRow key={e.name} event={e} />
              ))}
            </div>
          ) : (
            <div style={{ padding: '6px 12px', color: INK_SOFT }}>None.</div>
          )}
        </div>
        <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--dragons" />
      </div>

      <div style={{ display: 'flex', flexDirection: 'column', gap: '10px' }}>
        {hasLoan && <ATCLoanSection atc_loan={loan} />}

        {!!vault && (
          <div
            className="Parchment__Card Parchment__Sheet"
            style={{ marginBottom: 0 }}
          >
            <div className="Parchment__Header" style={headerStyle}>
              State of the Vault
            </div>
            <div>
              Unique artifacts in vault: {vault.artifacts.join(', ') || 'None'}.
            </div>
            <div>
              Generating {vault.income} mammons every {vault.interval}.
            </div>
            <div>
              {vault.artifacts.length > 0
                ? `Reduces threat generation to ${vault.threat_pct}%.`
                : `Threat generation is at ${vault.threat_pct}%.`}
            </div>
          </div>
        )}

        {blockades.length > 0 && (
          <div
            className="Parchment__Card Parchment__Sheet"
            style={{ marginBottom: 0 }}
          >
            <div className="Parchment__Header" style={headerStyle}>
              Blockaded Regions
            </div>
            <div className="Parchment__Rows" style={bleedStyle}>
              {blockades.map((route) => (
                <div key={route.name} style={{ padding: '4px 12px' }}>
                  <b>{route.name}</b>
                  {route.legs.map((leg) => (
                    <div key={leg.name} style={{ paddingLeft: '10px' }}>
                      <div>
                        {[leg.name, leg.threat_region, leg.raiders]
                          .filter(Boolean)
                          .join(' - ')}
                      </div>
                      <div style={smallSoft}>{leg.regions.join(', ')}</div>
                    </div>
                  ))}
                </div>
              ))}
            </div>
          </div>
        )}

        {encampments.length > 0 && (
          <div
            className="Parchment__Card Parchment__Sheet"
            style={{ marginBottom: 0 }}
          >
            <div className="Parchment__Header" style={headerStyle}>
              Known Encampments & Ruins
            </div>
            <div className="Parchment__Rows" style={bleedStyle}>
              {encampments.map((encampment) => {
                const status = encampmentStatus(encampment);
                return (
                  <div key={encampment.name} style={{ padding: '4px 12px' }}>
                    <div>
                      <b>{encampment.name}</b>
                      {!!encampment.region && (
                        <span style={smallSoft}>
                          {' - '}
                          {[encampment.region, encampment.location]
                            .filter(Boolean)
                            .join(', ')}
                        </span>
                      )}
                    </div>
                    <div style={{ paddingLeft: '10px' }}>
                      <span style={{ color: status.color }}>{status.text}</span>
                      {!!encampmentThreat(encampment) && (
                        <span style={smallSoft}>
                          , threat {encampmentThreat(encampment).toLowerCase()}
                        </span>
                      )}
                      {!!encampment.reported && (
                        <span style={smallSoft}>
                          , last report {encampment.reported}
                        </span>
                      )}
                    </div>
                    {!!encampment.rumor && (
                      <div style={{ paddingLeft: '10px' }}>
                        <span style={smallSoft}>
                          Rumored artifact: {encampment.rumor}
                        </span>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {hasBrigands && (
          <div
            className="Parchment__Card Parchment__Sheet"
            style={{ marginBottom: 0 }}
          >
            <div className="Parchment__Header" style={headerStyle}>
              <span>Projected Losses to Brigands</span>
              {p.total > 0 && (
                <span style={{ color: SEAL_RED, fontSize: FONT_BODY }}>
                  -{p.total}m next dawn
                </span>
              )}
            </div>
            {p.debt > 0 && (
              <div style={{ color: SEAL_RED, marginBottom: '10px' }}>
                Brigand Debt: {p.debt}m, skimmed from all inflow
              </div>
            )}
            <div className="Parchment__Rows" style={bleedStyle}>
              {(p.rows || []).map((row) => (
                <div
                  key={row.region}
                  style={{
                    display: 'flex',
                    justifyContent: 'space-between',
                    gap: '12px',
                    padding: '4px 12px',
                  }}
                >
                  <span title={row.detail}>
                    {row.region}{' '}
                    <span style={{ color: INK_SOFT }}>({row.level})</span>
                  </span>
                  <span style={{ color: SEAL_RED, textAlign: 'right' }}>
                    -{row.cost}m
                  </span>
                </div>
              ))}
            </div>
            {p.hoard_total > 0 && (
              <div style={{ ...smallSoft, marginTop: '4px' }}>
                Brigands are sitting on {p.hoard_total}m. When a hoard is
                recovered, the Crown taxes a share of it.
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
};

const EventRow = (props: { event: EconomicEvent }) => {
  const e = props.event;
  const scarce = e.shortage_goods || [];
  const cheap = e.glut_goods || [];
  const target = e.saturation_target || 0;
  const progress = e.saturation_progress || 0;
  const pct =
    scarce.length > 0 && target > 0
      ? Math.min(100, Math.round((progress / target) * 100))
      : 0;
  const scarceNames = scarce.join(', ');
  const cheapNames = cheap.join(', ');
  const relief = `Relief: ${formatMammon(Math.round(progress))}m / ${formatMammon(Math.round(target))}m sold (${pct}%). Accepts: ${scarceNames}`;
  return (
    <div
      style={{
        padding: '6px 12px',
        display: 'flex',
        flexDirection: 'column',
        gap: '2px',
      }}
    >
      <div style={{ display: 'flex', alignItems: 'baseline', gap: '8px' }}>
        {scarce.length > 0 && (
          <span style={{ fontSize: FONT_SMALL, color: SEAL_RED }}>
            Shortage
          </span>
        )}
        {cheap.length > 0 && (
          <span style={{ fontSize: FONT_SMALL, color: SEAL_GREEN }}>Glut</span>
        )}
        <b style={{ ...ellipsisCellStyle, color: INK }}>{e.name}</b>
        <span style={{ flex: '0 0 auto', color: INK_SOFT }}>
          {e.days_left}d left
        </span>
      </div>
      <div style={smallSoft}>{e.description}</div>
      {cheap.length > 0 && <div style={smallSoft}>Cheap: {cheapNames}</div>}
      {scarce.length > 0 && target > 0 && (
        <div
          style={{
            display: 'flex',
            alignItems: 'flex-start',
            gap: '8px',
            ...smallSoft,
          }}
        >
          <span
            style={{ flex: '1 1 auto', minWidth: 0, overflowWrap: 'anywhere' }}
          >
            {relief}
          </span>
          <div
            style={{
              flex: '0 0 100px',
              marginTop: '6px',
              height: '4px',
              background: 'var(--pm-pressed)',
              border: '1px solid var(--p-button-edge)',
              borderRadius: '1px',
            }}
          >
            <div
              style={{
                height: '100%',
                width: `${pct}%`,
                background: SEAL_GREEN,
              }}
            />
          </div>
        </div>
      )}
    </div>
  );
};
