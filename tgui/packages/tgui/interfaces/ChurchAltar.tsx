import { useState } from 'react';
import { Icon, Tooltip } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  FONT_SMALL,
  FONT_TITLE,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  subtitleStyle,
  TITLE,
  TITLE_FONT,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';

type Data = {
  divine_favor: number;
  offering_favor: number;
  consecration_remaining: number;
  can_consecrate: boolean;
  offerings: Offering[];
  can_manage_devotion: boolean;
  bishop_present: boolean;
  vicar_name: string | null;
  candidates: Candidate[];
  election_remaining: number;
  eligible_voter: boolean;
  is_candidate: boolean;
  vote: string | null;
};

type Candidate = {
  ref: string;
  name: string;
  role: string;
  patron: string | null;
  votes: number;
};

type Offering = {
  ref: string;
  name: string;
  icon: string;
  favor: number;
};

const paths = ['UNDIVIDED', 'FRAGMENTED'];

export const ChurchAltar = () => {
  const { data, act } = useBackend<Data>();
  const [tab, setTab] = useState<'offerings' | 'devotion' | 'vicar'>(
    'offerings',
  );
  const electionOpen = !data.bishop_present && !data.vicar_name;
  const electionActive = data.candidates.length > 0;
  const remainingSeconds = electionActive
    ? Math.ceil(data.election_remaining / 10)
    : 15 * 60;
  const electionTime = `${Math.floor(remainingSeconds / 60)}:${String(
    remainingSeconds % 60,
  ).padStart(2, '0')}`;
  const consecrationSeconds = Math.ceil(data.consecration_remaining / 10);
  const consecrationTime = `${Math.floor(consecrationSeconds / 60)}:${String(
    consecrationSeconds % 60,
  ).padStart(2, '0')}`;
  const consecrationDisabled =
    !data.offerings.length || !!data.consecration_remaining;

  return (
    <Window width={700} height={560} theme="parchment">
      <Window.Content scrollable>
        <div style={pageStyle}>
          <div style={titleStyle}>THE CHURCH ALTAR</div>
          <div style={subtitleStyle}>
            Divine Favor:{' '}
            <b style={{ color: SEAL_AMBER }}>{data.divine_favor}</b>
          </div>
          <div style={rulerStyle} />
          <div style={tabBarStyle}>
            <button
              type="button"
              style={tabStyle(tab === 'offerings')}
              onClick={() => setTab('offerings')}
            >
              Offerings
            </button>
            <button
              type="button"
              style={tabStyle(tab === 'devotion')}
              onClick={() => setTab('devotion')}
            >
              Paths of Devotion
            </button>
            <button
              type="button"
              style={tabStyle(tab === 'vicar')}
              onClick={() => setTab('vicar')}
            >
              Ecclesiarchy
            </button>
          </div>
          {tab === 'offerings' ? (
            <>
              <div style={{ textAlign: 'center', color: INK_SOFT, margin: 12 }}>
                Offer valuables to the ten by placing them on the altar.
              </div>
              <div
                style={{ textAlign: 'center', color: SEAL_AMBER, margin: 12 }}
              >
                Potential divine favor: {data.offering_favor}.
              </div>
              <div style={{ textAlign: 'center', margin: 12 }}>
                {data.can_consecrate ? (
                  <Tooltip content="Consecration sends all offerings to the church's vault and awards divine favor based on their value. This can only be done once every 30 minutes.">
                    <span
                      style={{
                        display: 'inline-block',
                        width: '100%',
                        maxWidth: 380,
                      }}
                    >
                      <button
                        type="button"
                        style={{
                          ...inkButtonStyle({
                            color: SEAL_AMBER,
                            disabled: consecrationDisabled,
                          }),
                          width: '100%',
                          minHeight: 54,
                          padding: '12px 24px',
                          fontFamily: TITLE_FONT,
                          fontSize: FONT_TITLE,
                          pointerEvents: consecrationDisabled
                            ? 'none'
                            : undefined,
                        }}
                        disabled={consecrationDisabled}
                        onClick={() => act('consecrate')}
                      >
                        {data.consecration_remaining
                          ? `Consecration available in ${consecrationTime}`
                          : 'Consecrate Offerings'}
                      </button>
                    </span>
                  </Tooltip>
                ) : (
                  <span style={{ color: INK_SOFT }}>
                    Only the Bishop or Vicar may consecrate offerings.
                  </span>
                )}
              </div>
              {!data.offerings.length && (
                <div
                  style={{ ...cardStyle, textAlign: 'center', color: INK_SOFT }}
                >
                  No offerings have been placed upon the altar.
                </div>
              )}
              <div style={{ display: 'flex', flexWrap: 'wrap', gap: 10 }}>
                {data.offerings.map((offering) => (
                  <div
                    key={offering.ref}
                    style={{
                      ...cardStyle,
                      width: 190,
                      textAlign: 'center',
                      color: TITLE,
                    }}
                  >
                    <img
                      src={`data:image/png;base64,${offering.icon}`}
                      alt=""
                      style={{
                        width: 48,
                        height: 48,
                        objectFit: 'contain',
                        imageRendering: 'pixelated',
                      }}
                    />
                    <div style={{ fontWeight: 'bold' }}>{offering.name}</div>
                    <div style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
                      Value: {offering.favor} divine favor
                    </div>
                  </div>
                ))}
              </div>
            </>
          ) : tab === 'devotion' ? (
            <>
              <div
                style={{
                  textAlign: 'center',
                  color: INK_SOFT,
                  marginBottom: 16,
                }}
              >
                Will The Church of Azuria follow the Holy See's doctrine or
                carve their own path?
              </div>
              <div style={{ display: 'flex', gap: 12 }}>
                {paths.map((path) => (
                  <div
                    key={path}
                    style={{ ...cardStyle, flex: 1, textAlign: 'center' }}
                  >
                    <div style={{ fontSize: FONT_SMALL, color: INK_SOFT }}>
                      The Ten
                    </div>
                    <div
                      style={{
                        fontFamily: TITLE_FONT,
                        fontSize: '24px',
                        color: TITLE,
                        letterSpacing: '1px',
                      }}
                    >
                      {path}
                    </div>
                    <div style={rulerStyle} />
                    <div style={{ color: INK_SOFT, fontStyle: 'italic' }}>
                      No upgrades are available yet.
                    </div>
                  </div>
                ))}
              </div>
            </>
          ) : (
            <div
              style={{
                background: '#2c211b',
                border: '1px solid #80613d',
                borderRadius: 10,
                padding: 14,
                color: '#e8dfd3',
                fontFamily: 'sans-serif',
              }}
            >
              <div
                style={{
                  position: 'relative',
                  textAlign: 'center',
                  padding: '0 60px',
                  fontWeight: 'bold',
                }}
              >
                <span>Anointment of the Vicar</span>
                <span
                  style={{
                    position: 'absolute',
                    right: 0,
                    top: '50%',
                    transform: 'translateY(-50%)',
                    color: electionOpen ? '#69c786' : '#cbb89c',
                    background: electionOpen ? '#21452c' : '#514439',
                    borderRadius: 10,
                    padding: '1px 8px',
                    fontSize: FONT_SMALL,
                  }}
                >
                  {electionOpen
                    ? electionActive
                      ? 'Voting'
                      : 'Open'
                    : 'Closed'}
                </span>
              </div>
              <div
                style={{
                  color: '#c4aa85',
                  marginTop: 10,
                  fontSize: FONT_SMALL,
                  textAlign: 'center',
                }}
              >
                The Vicar acts as the Church's elected leader while the Bishop
                is absent.
              </div>
              <div
                style={{ borderTop: '1px solid #705134', margin: '18px 0' }}
              />
              <div style={{ textAlign: 'center', color: '#c4aa85' }}>
                <div
                  style={{ color: '#dfb66f', fontSize: 20, fontWeight: 'bold' }}
                >
                  {electionTime}
                </div>
                <div style={{ fontSize: FONT_SMALL, margin: '4px 0 12px' }}>
                  {electionActive ? 'TIME REMAINING' : 'ELECTION DURATION'}
                </div>
                <div>
                  The candidate with the most votes becomes Vicar. Ties are
                  decided by the gods.
                </div>
              </div>
              <div
                style={{ borderTop: '1px solid #705134', margin: '18px 0' }}
              />
              <div
                style={{
                  fontWeight: 'bold',
                  marginBottom: 10,
                  textAlign: 'center',
                }}
              >
                {electionActive ? 'Candidates' : 'Eligible Candidates'}
              </div>
              {electionActive ? (
                <div
                  style={{
                    display: 'flex',
                    flexWrap: 'wrap',
                    justifyContent: 'center',
                    gap: 10,
                  }}
                >
                  {data.candidates.map((candidate) => (
                    <div
                      key={candidate.ref}
                      style={{
                        width: 150,
                        display: 'flex',
                        flexDirection: 'column',
                        alignItems: 'center',
                        textAlign: 'center',
                        padding: 10,
                        background: '#382a20',
                        border: '1px solid #705134',
                        borderRadius: 8,
                      }}
                    >
                      <div style={{ fontWeight: 'bold' }}>{candidate.name}</div>
                      <div style={{ color: '#c4aa85', fontSize: FONT_SMALL }}>
                        {candidate.role}
                      </div>
                      <div style={{ color: '#d3a762', fontSize: FONT_SMALL }}>
                        {candidate.patron || 'No patron'}
                      </div>
                      <div
                        style={{
                          color: '#c4aa85',
                          fontSize: FONT_SMALL,
                          margin: '4px 0 8px',
                        }}
                      >
                        {candidate.votes}{' '}
                        {candidate.votes === 1 ? 'vote' : 'votes'}
                        {data.vote === candidate.ref && ' · Your vote'}
                      </div>
                      {data.eligible_voter && (
                        <button
                          type="button"
                          aria-pressed={data.vote === candidate.ref}
                          style={{
                            ...tabStyle(data.vote === candidate.ref),
                            width: '100%',
                            marginTop: 'auto',
                            color: '#e8dfd3',
                            background:
                              data.vote === candidate.ref
                                ? '#80613d'
                                : '#59462f',
                            border: '1px solid #80613d',
                            borderRadius: 6,
                          }}
                          onClick={() =>
                            act('vote_vicar', { candidate: candidate.ref })
                          }
                        >
                          Vote
                        </button>
                      )}
                    </div>
                  ))}
                </div>
              ) : (
                <div style={{ color: '#c4aa85', textAlign: 'center' }}>
                  Templar · Acolyte · Martyr
                </div>
              )}
              <div
                style={{
                  color: '#c4aa85',
                  margin: '12px 0',
                  fontSize: FONT_SMALL,
                  textAlign: 'center',
                }}
              >
                {data.bishop_present
                  ? 'A living Bishop leads the Church.'
                  : data.vicar_name
                    ? `${data.vicar_name} serves as Vicar.`
                    : electionActive
                      ? 'Only Templars, Acolytes, and the Martyr may participate.'
                      : 'There is currently no Bishop or Vicar.'}
              </div>
              {electionOpen && data.eligible_voter && !data.is_candidate && (
                <button
                  type="button"
                  style={{
                    width: '100%',
                    padding: 12,
                    border: 0,
                    borderRadius: 8,
                    background: '#59462f',
                    color: '#f0e8dc',
                    fontWeight: 'bold',
                    cursor: 'pointer',
                  }}
                  onClick={() => act('start_vicar_election')}
                >
                  <Icon name="scroll" /> &nbsp;Stand for Vicar
                </button>
              )}
            </div>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
