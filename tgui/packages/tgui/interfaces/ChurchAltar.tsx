import { useState } from 'react';
import { Icon } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  cardStyle,
  FONT_BODY,
  FONT_SMALL,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  PARCHMENT_DEEP,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  subtitleStyle,
  TITLE,
  TITLE_FONT,
  tabBarStyle,
  tabStyle,
  titleStyle,
} from './common/parchment';

type Data = {
  divine_favor: number;
  favor_history: FavorGain[];
  offerings: Offering[];
  can_manage_devotion: BooleanLike;
  devotion: Devotion;
  bishop_present: BooleanLike;
  vicar_name: string | null;
  candidates: Candidate[];
  election_remaining: number;
  eligible_voter: BooleanLike;
  is_candidate: BooleanLike;
  vote: string | null;
};

type DevotionPath = {
  id: string;
  name: string;
  description: string;
};

type DevotionUpgrade = {
  id: string;
  group_id: string | null;
  branch: string | null;
  name: string;
  description: string;
  tier: number;
  cost: number;
  requirements: string[];
  prerequisite_ids: string[];
  unlocked: BooleanLike;
  purchased: BooleanLike;
};

type Devotion = {
  paths: DevotionPath[];
  selected_path: string | null;
  selected_name: string | null;
  groups: { id: string; name: string }[];
  upgrades: DevotionUpgrade[];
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
  donor: string | null;
  favor_per_minute: number;
};

type FavorGain = {
  source: string;
  amount: number;
};

const formatFavorAmount = (amount: number) =>
  Math.round(amount).toLocaleString();

export const ChurchAltar = () => {
  const { data, act } = useBackend<Data>();
  const [tab, setTab] = useState<
    'offerings' | 'devotion' | 'vicar' | 'history'
  >('offerings');
  const [confirmPath, setConfirmPath] = useState<string | null>(null);
  const [selectedGroup, setSelectedGroup] = useState<string | null>(null);
  const activeGroup = data.devotion.groups.some(
    (group) => group.id === selectedGroup,
  )
    ? selectedGroup
    : data.devotion.groups[0]?.id;
  const visibleUpgrades = activeGroup
    ? data.devotion.upgrades.filter(
        (upgrade) => upgrade.group_id === activeGroup,
      )
    : data.devotion.upgrades;
  const branches = new Map<string, DevotionUpgrade[]>();
  for (const upgrade of visibleUpgrades) {
    const branch = upgrade.branch || 'Other Upgrades';
    const upgrades = branches.get(branch) || [];
    upgrades.push(upgrade);
    branches.set(branch, upgrades);
  }
  const orderedBranches = [...branches].map(
    ([name, upgrades]) =>
      [name, [...upgrades].sort((a, b) => a.tier - b.tier)] as const,
  );
  const branchPairs = orderedBranches
    .filter((_, index) => index % 2 === 0)
    .map((_, index) => orderedBranches.slice(index * 2, index * 2 + 2));
  const electionOpen = !data.bishop_present && !data.vicar_name;
  const electionActive = data.candidates.length > 0;
  const remainingSeconds = electionActive
    ? Math.ceil(data.election_remaining / 10)
    : 15 * 60;
  const electionTime = `${Math.floor(remainingSeconds / 60)}:${String(
    remainingSeconds % 60,
  ).padStart(2, '0')}`;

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
            <button
              type="button"
              style={tabStyle(tab === 'history')}
              onClick={() => setTab('history')}
            >
              Book of Merit
            </button>
          </div>
          {tab === 'offerings' ? (
            <>
              <div style={{ textAlign: 'center', color: INK_SOFT, margin: 12 }}>
                Offer valuables to the Ten by placing them upon the altar.
                <div style={{ fontSize: FONT_SMALL }}>
                  The altar passively generates divine favor, increased by
                  offerings.
                  <br />
                  Coins become favor at once. Ingots and town property are refused.
                  <br />
                  Duplicate offerings generate less favor.
                </div>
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
                  <button
                    type="button"
                    key={offering.ref}
                    style={{
                      ...cardStyle,
                      width: 190,
                      textAlign: 'center',
                      color: TITLE,
                      fontFamily: 'inherit',
                      cursor: 'pointer',
                    }}
                    onClick={() =>
                      act('remove_offering', { ref: offering.ref })
                    }
                    title={`Take ${offering.name} from the altar`}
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
                      Favor: {Number(offering.favor_per_minute.toFixed(3))} per
                      minute
                    </div>
                    <div style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
                      Offered by: {offering.donor || 'Unknown'}
                    </div>
                  </button>
                ))}
              </div>
            </>
          ) : tab === 'devotion' ? (
            <>
              {data.devotion.selected_path ? (
                <h2
                  style={{
                    ...cardStyle,
                    textAlign: 'center',
                    color: TITLE,
                    fontFamily: TITLE_FONT,
                    fontSize: 24,
                    fontWeight: 'bold',
                    letterSpacing: '1px',
                    borderColor: SEAL_AMBER,
                    margin: '0 0 16px',
                  }}
                >
                  {data.devotion.selected_name}
                </h2>
              ) : (
                <div
                  style={{
                    textAlign: 'center',
                    color: INK_SOFT,
                    marginBottom: 16,
                  }}
                >
                  Will the Church of Azuria follow the Holy See&apos;s doctrine
                  or carve its own path?
                </div>
              )}
              {!data.can_manage_devotion && (
                <div
                  style={{
                    textAlign: 'center',
                    color: INK_SOFT,
                    marginBottom: 12,
                  }}
                >
                  Only the Bishop or Vicar can choose a path and unlock
                  upgrades.
                </div>
              )}
              {data.devotion.selected_path ? (
                <>
                  {data.devotion.groups.length > 0 && (
                    <>
                      <div
                        style={{
                          textAlign: 'center',
                          color: INK_SOFT,
                          marginBottom: 8,
                        }}
                      >
                        Each deity's upgrades must be unlocked separately.
                      </div>
                      <div
                        style={{
                          display: 'flex',
                          flexWrap: 'wrap',
                          justifyContent: 'center',
                          gap: 4,
                          marginBottom: 12,
                        }}
                      >
                        {data.devotion.groups.map((group) => (
                          <button
                            type="button"
                            key={group.id}
                            aria-pressed={group.id === activeGroup}
                            style={tabStyle(group.id === activeGroup)}
                            onClick={() => setSelectedGroup(group.id)}
                          >
                            {group.name}
                          </button>
                        ))}
                      </div>
                    </>
                  )}
                  {!visibleUpgrades.length ? (
                    <div
                      style={{
                        ...cardStyle,
                        textAlign: 'center',
                        color: INK_SOFT,
                      }}
                    >
                      No upgrades are available for this path yet.
                    </div>
                  ) : (
                    <div style={{ display: 'grid', gap: 24 }}>
                      {branchPairs.map((pair) => {
                        const tiers = [
                          ...new Set(
                            pair.flatMap(([, upgrades]) =>
                              upgrades.map((upgrade) => upgrade.tier),
                            ),
                          ),
                        ].sort((a, b) => a - b);
                        const rows = tiers.flatMap((tier) => {
                          const perBranch = pair.map(([, upgrades]) =>
                            upgrades.filter((upgrade) => upgrade.tier === tier),
                          );
                          return Array.from(
                            {
                              length: Math.max(
                                ...perBranch.map((upgrades) => upgrades.length),
                              ),
                            },
                            (_, index) => ({
                              key: `${tier}-${index}`,
                              upgrades: perBranch.map(
                                (upgrades) => upgrades[index],
                              ),
                            }),
                          );
                        });
                        return (
                          <div
                            key={pair[0][0]}
                            style={{ position: 'relative' }}
                          >
                            <div
                              aria-hidden="true"
                              style={{
                                position: 'absolute',
                                inset: 0,
                                display: 'grid',
                                gridTemplateColumns:
                                  'repeat(2, minmax(0, 1fr))',
                                gap: 12,
                                pointerEvents: 'none',
                              }}
                            >
                              {pair.map(([name]) => (
                                <div
                                  key={name}
                                  className="ChurchAltar__branchFrame"
                                  style={{
                                    background: PARCHMENT_DEEP,
                                    border: `1px solid ${INK_FAINT}`,
                                    borderRadius: 2,
                                  }}
                                />
                              ))}
                            </div>
                            <div
                              style={{
                                position: 'relative',
                                display: 'grid',
                                gridTemplateColumns:
                                  'repeat(2, minmax(0, 1fr))',
                                gap: 32,
                                padding: '10px 10px 0',
                              }}
                            >
                              {pair.map(([name]) => (
                                <div
                                  key={name}
                                  style={{
                                    textAlign: 'center',
                                    color: SEAL_AMBER,
                                    fontFamily: TITLE_FONT,
                                    fontWeight: 'bold',
                                    fontSize: 16,
                                    letterSpacing: '0.5px',
                                    marginBottom: 8,
                                  }}
                                >
                                  {name.toUpperCase()}
                                </div>
                              ))}
                            </div>
                            {rows.map((row, rowIndex) => (
                              <div
                                key={row.key}
                                style={{
                                  position: 'relative',
                                  display: 'grid',
                                  gridTemplateColumns:
                                    'repeat(2, minmax(0, 1fr))',
                                  gap: 32,
                                  padding: `0 10px ${rowIndex === rows.length - 1 ? 10 : 0}px`,
                                  alignItems: 'stretch',
                                }}
                              >
                                {pair.map(([branch, upgrades], branchIndex) => {
                                  const upgrade = row.upgrades[branchIndex];
                                  if (!upgrade) {
                                    return <div key={branch} />;
                                  }
                                  const index = upgrades.indexOf(upgrade);
                                  const canPurchase =
                                    !!data.can_manage_devotion &&
                                    !upgrade.purchased &&
                                    !!upgrade.unlocked &&
                                    data.divine_favor >= upgrade.cost;
                                  const status = upgrade.purchased
                                    ? 'Unlocked'
                                    : !upgrade.unlocked
                                      ? 'Locked'
                                      : data.divine_favor < upgrade.cost
                                        ? 'Insufficient favor'
                                        : !data.can_manage_devotion
                                          ? 'Only the Bishop/Vicar can use this.'
                                          : 'Unlock Upgrade';
                                  const tierLabel =
                                    ['I', 'II', 'III'][upgrade.tier - 1] ||
                                    upgrade.tier;
                                  return (
                                    <div
                                      key={upgrade.id}
                                      role="group"
                                      aria-label={`${branch} branch, tier ${upgrade.tier}`}
                                      style={{
                                        display: 'flex',
                                        flexDirection: 'column',
                                      }}
                                    >
                                      {rowIndex > 0 && (
                                        <div
                                          aria-hidden="true"
                                          style={{
                                            textAlign: 'center',
                                            color: INK_FAINT,
                                            margin: '4px 0',
                                            visibility:
                                              index > 0 &&
                                              upgrade.prerequisite_ids.includes(
                                                upgrades[index - 1].id,
                                              )
                                                ? 'visible'
                                                : 'hidden',
                                          }}
                                        >
                                          <Icon name="arrow-down" />
                                        </div>
                                      )}
                                      <div
                                        style={{
                                          textAlign: 'center',
                                          margin: '4px 0 8px',
                                        }}
                                      >
                                        <span
                                          style={{
                                            background: PARCHMENT_DEEP,
                                            color: INK_SOFT,
                                            border: `1px solid ${INK_FAINT}`,
                                            borderRadius: 10,
                                            fontSize: FONT_SMALL,
                                            padding: '1px 8px',
                                          }}
                                        >
                                          TIER {tierLabel}
                                        </span>
                                      </div>
                                      <div
                                        style={{
                                          ...cardStyle,
                                          minHeight: 105,
                                          marginBottom: 0,
                                          display: 'flex',
                                          flexDirection: 'column',
                                          flex: 1,
                                          borderColor: canPurchase
                                            ? SEAL_AMBER
                                            : INK_FAINT,
                                        }}
                                      >
                                        <div
                                          style={{
                                            display: 'flex',
                                            alignItems: 'start',
                                            justifyContent: 'space-between',
                                            gap: 8,
                                          }}
                                        >
                                          <div
                                            style={{
                                              color: TITLE,
                                              fontFamily: TITLE_FONT,
                                              fontWeight: 'bold',
                                              fontSize: 16,
                                            }}
                                          >
                                            {upgrade.name}
                                          </div>
                                          <span
                                            style={{
                                              flexShrink: 0,
                                              fontSize: FONT_SMALL,
                                              fontWeight: 'bold',
                                              color: SEAL_AMBER,
                                              border: `1px solid ${SEAL_AMBER}`,
                                              borderRadius: 10,
                                              padding: '1px 7px',
                                            }}
                                          >
                                            {upgrade.cost.toLocaleString()}
                                          </span>
                                        </div>
                                        {upgrade.requirements.length > 0 && (
                                          <div
                                            style={{
                                              color: INK_SOFT,
                                              fontSize: FONT_SMALL,
                                              marginTop: 4,
                                            }}
                                          >
                                            Requires:{' '}
                                            {upgrade.requirements.join(', ')}
                                          </div>
                                        )}
                                        <div
                                          style={{
                                            color: INK,
                                            fontSize: FONT_BODY,
                                            marginTop: 4,
                                            marginBottom: 10,
                                          }}
                                        >
                                          {upgrade.description}
                                        </div>
                                        <button
                                          type="button"
                                          aria-label={`${upgrade.name}: ${status}, ${upgrade.cost} favor`}
                                          disabled={!canPurchase}
                                          style={{
                                            ...inkButtonStyle({
                                              color: upgrade.purchased
                                                ? SEAL_GREEN
                                                : SEAL_AMBER,
                                              disabled: !canPurchase,
                                            }),
                                            marginTop: 'auto',
                                            padding: '6px 10px',
                                          }}
                                          onClick={() =>
                                            act('purchase_devotion_upgrade', {
                                              upgrade: upgrade.id,
                                            })
                                          }
                                        >
                                          {status}
                                        </button>
                                      </div>
                                    </div>
                                  );
                                })}
                              </div>
                            ))}
                          </div>
                        );
                      })}
                    </div>
                  )}
                </>
              ) : (
                <>
                  <div
                    style={{
                      textAlign: 'center',
                      color: INK_SOFT,
                      marginBottom: 12,
                    }}
                  >
                    This choice is permanent for the Church.
                  </div>
                  <div style={{ display: 'flex', gap: 12 }}>
                    {data.devotion.paths.map((path) => (
                      <div
                        key={path.id}
                        style={{ ...cardStyle, flex: 1, textAlign: 'center' }}
                      >
                        <div
                          style={{
                            fontFamily: TITLE_FONT,
                            fontSize: 24,
                            color: TITLE,
                          }}
                        >
                          {path.name}
                        </div>
                        <div style={rulerStyle} />
                        <div style={{ color: INK_SOFT, marginBottom: 12 }}>
                          {path.description}
                        </div>
                        {!!data.can_manage_devotion &&
                          (confirmPath === path.id ? (
                            <>
                              <button
                                type="button"
                                style={{
                                  ...inkButtonStyle({ color: SEAL_RED }),
                                  width: '100%',
                                  padding: 8,
                                }}
                                onClick={() =>
                                  act('select_devotion_path', { path: path.id })
                                }
                              >
                                CONFIRM?
                              </button>
                              <button
                                type="button"
                                style={{
                                  ...inkButtonStyle(),
                                  width: '100%',
                                  padding: 8,
                                  marginTop: 6,
                                }}
                                onClick={() => setConfirmPath(null)}
                              >
                                Cancel
                              </button>
                            </>
                          ) : (
                            <button
                              type="button"
                              style={{
                                ...inkButtonStyle({ color: SEAL_AMBER }),
                                width: '100%',
                                padding: 8,
                              }}
                              onClick={() => setConfirmPath(path.id)}
                            >
                              CHOOSE PATH
                            </button>
                          ))}
                      </div>
                    ))}
                  </div>
                </>
              )}
            </>
          ) : tab === 'vicar' ? (
            <div
              style={{
                ...cardStyle,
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
                      {!!data.eligible_voter && (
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
              {electionOpen && !!data.eligible_voter && !data.is_candidate && (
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
          ) : (
            <>
              <div
                style={{
                  textAlign: 'center',
                  color: INK_SOFT,
                  margin: 12,
                }}
              >
                A record of deeds that have earned the favor of the divine.
                <br />
                Listed from most to least recent.
              </div>
              {!data.favor_history.length ? (
                <div
                  style={{
                    ...cardStyle,
                    textAlign: 'center',
                    color: INK_SOFT,
                  }}
                >
                  No divine favor gains have been recorded.
                </div>
              ) : (
                <div style={{ display: 'grid', gap: 8 }}>
                  {data.favor_history.map((gain, index) => (
                    <div
                      key={`${gain.source}-${index}`}
                      style={{
                        ...cardStyle,
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        gap: 12,
                        margin: 0,
                      }}
                    >
                      <div style={{ color: TITLE, fontWeight: 'bold' }}>
                        {gain.source}
                      </div>
                      <div
                        style={{
                          color: SEAL_GREEN,
                          fontWeight: 'bold',
                          whiteSpace: 'nowrap',
                        }}
                      >
                        +{formatFavorAmount(gain.amount)}
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </>
          )}
        </div>
      </Window.Content>
    </Window>
  );
};
