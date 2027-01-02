import { useState } from 'react';

import {
  fieldLabelStyle,
  fieldValueStyle,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  tabBarStyle,
  tabStyle,
  SEAL_RED,
} from '../common/parchment';
import type { PatronRoster, PatronRosterStatic, TabProps } from './types';

export const PatronageTab = ({ data, act }: TabProps) => {
  const fundsWithPatronage = data.funds.filter(
    (f) => f.has_patronage && data.patron_rosters_static[f.id]?.can_manage,
  );
  const [selectedFundId, setSelectedFundId] = useState<string>(
    fundsWithPatronage[0]?.id ?? '',
  );

  if (!fundsWithPatronage.length) {
    return (
      <div className="Parchment__Sheet Parchment__Card">
        <div style={{ color: INK_SOFT }}>You hold no patronage authority.</div>
      </div>
    );
  }

  const roster = data.patron_rosters[selectedFundId];
  const rosterStatic = data.patron_rosters_static[selectedFundId];

  return (
    <div className="Parchment__Sheet Parchment__Card">
      {fundsWithPatronage.length > 1 && (
        <div style={tabBarStyle}>
          {fundsWithPatronage.map((f) => (
            <div
              key={f.id}
              style={tabStyle(selectedFundId === f.id)}
              onClick={() => setSelectedFundId(f.id)}
            >
              {f.patron_label}
            </div>
          ))}
        </div>
      )}
      {!!roster && !!rosterStatic && (
        <RosterView
          fundId={selectedFundId}
          roster={roster}
          rosterStatic={rosterStatic}
          act={act}
        />
      )}
    </div>
  );
};

const RosterView = ({
  fundId,
  roster,
  rosterStatic,
  act,
}: {
  fundId: string;
  roster: PatronRoster;
  rosterStatic: PatronRosterStatic;
  act: TabProps['act'];
}) => {
  const enrolled = roster.patrons.length;
  const full = enrolled >= rosterStatic.cap;

  return (
    <>
      <div className="Parchment__Header">{rosterStatic.label}</div>
      {!!rosterStatic.explanation &&
        (() => {
          const sigSplit = rosterStatic.explanation.lastIndexOf(' - ');
          const body =
            sigSplit >= 0
              ? rosterStatic.explanation.slice(0, sigSplit).trimEnd()
              : rosterStatic.explanation;
          const signature =
            sigSplit >= 0
              ? rosterStatic.explanation.slice(sigSplit + 3).trim()
              : '';
          return (
            <div
              style={{
                color: INK_SOFT,
                whiteSpace: 'pre-wrap',
                marginBottom: 10,
                lineHeight: 1.4,
              }}
            >
              {body}
              {!!signature && (
                <div
                  style={{
                    fontStyle: 'italic',
                    textAlign: 'right',
                    marginTop: 6,
                  }}
                >
                  - {signature}
                </div>
              )}
            </div>
          );
        })()}
      <div className="Parchment__Field">
        <div style={fieldLabelStyle}>Roster</div>
        <div style={fieldValueStyle}>
          {enrolled} / {rosterStatic.cap} enrolled
        </div>
      </div>
      {full && (
        <div style={{ color: SEAL_AMBER, marginBottom: 8 }}>
          The roster is full. Revoke an existing patron before drafting a new
          writ.
        </div>
      )}
      {roster.patrons.map((p) => (
        <div key={p.ref} className="Parchment__Field">
          <div style={fieldValueStyle}>
            {p.name}
            {p.job ? `, the ${p.job}` : ''}
          </div>
          <button
            type="button"
            style={inkButtonStyle({ color: SEAL_RED })}
            onClick={() =>
              act('revoke_patronage', {
                fund_id: fundId,
                target_ref: p.ref,
              })
            }
          >
            Revoke
          </button>
        </div>
      ))}
      <div style={{ marginTop: 10, textAlign: 'right' }}>
        <button
          type="button"
          style={inkButtonStyle({ disabled: full })}
          disabled={full}
          onClick={() => act('issue_patronage', { fund_id: fundId })}
        >
          Draft Writ
        </button>
      </div>
    </>
  );
};
