import { type CSSProperties, useState } from 'react';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  badgeStyle,
  choiceButtonStyle,
  FONT_BODY,
  FONT_SMALL,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
  TITLE,
  TITLE_FONT,
  tabBarStyle,
  tabStyle,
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
  value: number;
};

type FavorGain = {
  source: string;
  amount: number;
};

const formatFavorAmount = (amount: number) =>
  Math.round(amount).toLocaleString();

type AltarTab = 'offerings' | 'devotion' | 'vicar' | 'history';

const TABS: { id: AltarTab; label: string }[] = [
  { id: 'offerings', label: 'Offerings' },
  { id: 'devotion', label: 'Paths of Devotion' },
  { id: 'vicar', label: 'Ecclesiarchy' },
  { id: 'history', label: 'Book of Merit' },
];

const TIER_NUMERALS = ['I', 'II', 'III'];

const noteStyle: CSSProperties = {
  padding: '8px 12px',
  marginBottom: '10px',
  textAlign: 'center',
  color: INK_SOFT,
};

const twoColumnStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'repeat(2, minmax(0, 1fr))',
};

const raisedTileStyle: CSSProperties = {
  background: 'linear-gradient(var(--pm-face-top), var(--pm-face-bottom))',
  boxShadow: 'var(--p-button-raised)',
  border: '1px solid var(--p-button-edge)',
  borderRadius: '2px',
};

export const ChurchAltar = () => {
  const { data } = useBackend<Data>();
  const [tab, setTab] = useState<AltarTab>('offerings');
  const [confirmPath, setConfirmPath] = useState<string | null>(null);
  const [selectedGroup, setSelectedGroup] = useState<string | null>(null);

  return (
    <Window width={700} height={560} theme="parchment" title="The Church Altar">
      <Window.Content scrollable>
        <div className="Parchment Parchment--page" style={pageStyle}>
          <div
            className="Parchment__Sheet"
            style={{ padding: '5px 12px', textAlign: 'center' }}
          >
            Divine Favor:{' '}
            <b style={{ color: SEAL_AMBER }}>{data.divine_favor}</b>
          </div>
          <div style={tabBarStyle}>
            {TABS.map((entry) => (
              <button
                type="button"
                key={entry.id}
                style={tabStyle(tab === entry.id)}
                onClick={() => setTab(entry.id)}
              >
                {entry.label}
              </button>
            ))}
          </div>
          {tab === 'offerings' && <OfferingsTab />}
          {tab === 'devotion' &&
            (data.devotion.selected_path ? (
              <DevotionTree
                selectedGroup={selectedGroup}
                onSelectGroup={setSelectedGroup}
              />
            ) : (
              <PathChoice
                confirmPath={confirmPath}
                onConfirmPath={setConfirmPath}
              />
            ))}
          {tab === 'vicar' && <VicarTab />}
          {tab === 'history' && <MeritTab />}
          <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--phoenix" />
        </div>
      </Window.Content>
    </Window>
  );
};

const OfferingsTab = () => {
  const { data, act } = useBackend<Data>();

  return (
    <>
      <div className="Parchment__Sheet" style={noteStyle}>
        Offer valuables to the Ten by placing them upon the altar.
        <div style={{ fontSize: FONT_SMALL }}>
          The altar passively generates divine favor, increased by offerings.
          <br />
          Raw coins, ingots, and town property are not accepted.
          <br />
          Duplicate offerings generate less favor.
        </div>
      </div>
      {!data.offerings.length && (
        <div className="Parchment__Sheet" style={noteStyle}>
          No offerings have been placed upon the altar.
        </div>
      )}
      <div
        style={{
          display: 'grid',
          gridTemplateColumns: 'repeat(3, minmax(0, 1fr))',
          gap: '10px',
        }}
      >
        {data.offerings.map((offering) => (
          <button
            type="button"
            key={offering.ref}
            style={{
              ...raisedTileStyle,
              padding: '8px 12px',
              textAlign: 'center',
              color: TITLE,
              fontFamily: SERIF,
              fontSize: FONT_BODY,
              cursor: 'pointer',
            }}
            onClick={() => act('remove_offering', { ref: offering.ref })}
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
              Value: {offering.value} mammon
            </div>
          </button>
        ))}
      </div>
    </>
  );
};

const PathChoice = (props: {
  confirmPath: string | null;
  onConfirmPath: (path: string | null) => void;
}) => {
  const { data, act } = useBackend<Data>();
  const { confirmPath, onConfirmPath } = props;
  const canManage = !!data.can_manage_devotion;

  return (
    <>
      <div className="Parchment__Sheet" style={noteStyle}>
        Will the Church of Azuria follow the Holy See&apos;s doctrine or carve
        its own path?
        {!canManage && (
          <div>
            Only the Bishop or Vicar can choose a path and unlock upgrades.
          </div>
        )}
        <div>This choice is permanent for the Church.</div>
      </div>
      <div style={{ display: 'flex', gap: '10px' }}>
        {data.devotion.paths.map((path) => (
          <div
            key={path.id}
            className="Parchment__Sheet Parchment__Card"
            style={{
              flex: '1 1 0',
              display: 'flex',
              flexDirection: 'column',
              textAlign: 'center',
            }}
          >
            <div
              className="Parchment__Header"
              style={{ fontFamily: TITLE_FONT, fontSize: '20px' }}
            >
              {path.name}
            </div>
            <div style={{ color: INK_SOFT, margin: '4px 0 12px' }}>
              {path.description}
            </div>
            {canManage && (
              <div style={{ display: 'flex', gap: '6px', marginTop: 'auto' }}>
                <button
                  type="button"
                  style={{
                    ...inkButtonStyle({
                      color: confirmPath === path.id ? SEAL_RED : SEAL_AMBER,
                    }),
                    flex: '1 1 0',
                    padding: '6px',
                  }}
                  onClick={() =>
                    confirmPath === path.id
                      ? act('select_devotion_path', { path: path.id })
                      : onConfirmPath(path.id)
                  }
                >
                  {confirmPath === path.id ? 'Confirm?' : 'Choose Path'}
                </button>
                {confirmPath === path.id && (
                  <button
                    type="button"
                    style={{
                      ...inkButtonStyle(),
                      flex: '1 1 0',
                      padding: '6px',
                    }}
                    onClick={() => onConfirmPath(null)}
                  >
                    Cancel
                  </button>
                )}
              </div>
            )}
          </div>
        ))}
      </div>
    </>
  );
};

const DevotionTree = (props: {
  selectedGroup: string | null;
  onSelectGroup: (group: string) => void;
}) => {
  const { data } = useBackend<Data>();
  const { selectedGroup, onSelectGroup } = props;
  const { groups, upgrades: allUpgrades } = data.devotion;
  const activeGroup = groups.some((group) => group.id === selectedGroup)
    ? selectedGroup
    : groups[0]?.id;
  const visibleUpgrades = activeGroup
    ? allUpgrades.filter((upgrade) => upgrade.group_id === activeGroup)
    : allUpgrades;
  const branches = new Map<string, DevotionUpgrade[]>();
  for (const upgrade of visibleUpgrades) {
    const branch = upgrade.branch || 'Other Upgrades';
    const upgrades = branches.get(branch) || [];
    upgrades.push(upgrade);
    branches.set(branch, upgrades);
  }
  const orderedBranches = [...branches].map(
    ([name, upgrades]): Branch => [
      name,
      [...upgrades].sort((a, b) => a.tier - b.tier),
    ],
  );
  const branchPairs = orderedBranches
    .filter((_, index) => index % 2 === 0)
    .map((_, index) => orderedBranches.slice(index * 2, index * 2 + 2));

  return (
    <>
      <div
        className="Parchment__Header Parchment__Header--bar"
        style={{
          margin: '0 0 10px',
          textAlign: 'center',
          fontFamily: TITLE_FONT,
          fontSize: '20px',
        }}
      >
        {data.devotion.selected_name}
      </div>
      {(!data.can_manage_devotion || groups.length > 0) && (
        <div className="Parchment__Sheet" style={noteStyle}>
          {!data.can_manage_devotion && (
            <div>
              Only the Bishop or Vicar can choose a path and unlock upgrades.
            </div>
          )}
          {groups.length > 0 && (
            <div>Each deity's upgrades must be unlocked separately.</div>
          )}
        </div>
      )}
      {groups.length > 0 && (
        <div style={{ ...tabBarStyle, flexWrap: 'wrap', margin: '0 0 10px' }}>
          {groups.map((group) => (
            <button
              type="button"
              key={group.id}
              aria-pressed={group.id === activeGroup}
              style={tabStyle(group.id === activeGroup)}
              onClick={() => onSelectGroup(group.id)}
            >
              {group.name}
            </button>
          ))}
        </div>
      )}
      {!visibleUpgrades.length ? (
        <div className="Parchment__Sheet" style={noteStyle}>
          No upgrades are available for this path yet.
        </div>
      ) : (
        <div style={{ display: 'grid', gap: '14px' }}>
          {branchPairs.map((pair) => (
            <BranchPair key={pair[0][0]} pair={pair} />
          ))}
        </div>
      )}
    </>
  );
};

type Branch = [name: string, upgrades: DevotionUpgrade[]];

const branchRows = (pair: Branch[]) => {
  const tiers = [
    ...new Set(
      pair.flatMap(([, upgrades]) => upgrades.map((upgrade) => upgrade.tier)),
    ),
  ].sort((a, b) => a - b);
  return tiers.flatMap((tier) => {
    const perBranch = pair.map(([, upgrades]) =>
      upgrades.filter((upgrade) => upgrade.tier === tier),
    );
    return Array.from(
      { length: Math.max(...perBranch.map((upgrades) => upgrades.length)) },
      (_, index) => ({
        key: `${tier}-${index}`,
        upgrades: perBranch.map((upgrades) => upgrades[index]),
      }),
    );
  });
};

const BranchPair = (props: { pair: Branch[] }) => {
  const { pair } = props;
  const rows = branchRows(pair);

  return (
    <div style={{ position: 'relative' }}>
      <div
        aria-hidden="true"
        style={{
          ...twoColumnStyle,
          position: 'absolute',
          inset: 0,
          gap: '10px',
          pointerEvents: 'none',
        }}
      >
        {pair.map(([name]) => (
          <div key={name} className="Parchment__Sheet" />
        ))}
      </div>
      <div style={{ ...twoColumnStyle, position: 'relative', gap: '10px' }}>
        {pair.map(([name]) => (
          <div
            key={name}
            className="Parchment__Header"
            style={{ margin: '1px 1px 0', borderTopWidth: 0 }}
          >
            {name}
          </div>
        ))}
      </div>
      {rows.map((row, rowIndex) => (
        <div
          key={row.key}
          style={{
            ...twoColumnStyle,
            position: 'relative',
            gap: '34px',
            padding: `0 12px ${rowIndex === rows.length - 1 ? 12 : 0}px`,
          }}
        >
          {pair.map(([branch, upgrades], branchIndex) => {
            const upgrade = row.upgrades[branchIndex];
            if (!upgrade) {
              return <div key={branch} />;
            }
            const index = upgrades.indexOf(upgrade);
            return (
              <UpgradeCard
                key={upgrade.id}
                branch={branch}
                upgrade={upgrade}
                showArrow={rowIndex > 0}
                linked={
                  index > 0 &&
                  upgrade.prerequisite_ids.includes(upgrades[index - 1].id)
                }
              />
            );
          })}
        </div>
      ))}
    </div>
  );
};

const UpgradeCard = (props: {
  branch: string;
  upgrade: DevotionUpgrade;
  showArrow: boolean;
  linked: boolean;
}) => {
  const { data, act } = useBackend<Data>();
  const { branch, upgrade, showArrow, linked } = props;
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

  return (
    <div
      role="group"
      aria-label={`${branch} branch, tier ${upgrade.tier}`}
      style={{ display: 'flex', flexDirection: 'column' }}
    >
      {showArrow && (
        <div
          aria-hidden="true"
          style={{
            textAlign: 'center',
            color: INK_FAINT,
            marginTop: '4px',
            visibility: linked ? 'visible' : 'hidden',
          }}
        >
          ▼
        </div>
      )}
      <div
        style={{ textAlign: 'center', color: INK_SOFT, margin: '6px 0 4px' }}
      >
        Tier {TIER_NUMERALS[upgrade.tier - 1] || upgrade.tier}
      </div>
      <div
        style={{
          flex: 1,
          display: 'flex',
          flexDirection: 'column',
          minHeight: 105,
          padding: '8px 12px',
          background: 'var(--p-row-stripe)',
          border: `1px solid ${canPurchase ? SEAL_AMBER : 'var(--p-button-edge)'}`,
          borderRadius: '2px',
        }}
      >
        <div
          style={{
            display: 'flex',
            alignItems: 'baseline',
            justifyContent: 'space-between',
            gap: '8px',
            fontWeight: 'bold',
          }}
        >
          <span style={{ color: TITLE }}>{upgrade.name}</span>
          <span style={{ flexShrink: 0, color: SEAL_AMBER }}>
            {upgrade.cost.toLocaleString()}
          </span>
        </div>
        {upgrade.requirements.length > 0 && (
          <div style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
            Requires: {upgrade.requirements.join(', ')}
          </div>
        )}
        <div style={{ color: INK, margin: '4px 0 10px' }}>
          {upgrade.description}
        </div>
        <button
          type="button"
          aria-label={`${upgrade.name}: ${status}, ${upgrade.cost} favor`}
          disabled={!canPurchase}
          style={{
            ...inkButtonStyle({
              color: upgrade.purchased ? SEAL_GREEN : SEAL_AMBER,
              disabled: !canPurchase,
            }),
            marginTop: 'auto',
            padding: '4px 10px',
          }}
          onClick={() =>
            act('purchase_devotion_upgrade', { upgrade: upgrade.id })
          }
        >
          {status}
        </button>
      </div>
    </div>
  );
};

const VicarTab = () => {
  const { data, act } = useBackend<Data>();
  const electionOpen = !data.bishop_present && !data.vicar_name;
  const electionActive = data.candidates.length > 0;
  const remainingSeconds = electionActive
    ? Math.ceil(data.election_remaining / 10)
    : 15 * 60;
  const electionTime = `${Math.floor(remainingSeconds / 60)}:${String(
    remainingSeconds % 60,
  ).padStart(2, '0')}`;

  return (
    <div
      className="Parchment__Sheet Parchment__Card"
      style={{ textAlign: 'center' }}
    >
      <div
        className="Parchment__Header"
        style={{ display: 'flex', alignItems: 'center', textAlign: 'left' }}
      >
        <span style={{ flex: 1 }}>Anointment of the Vicar</span>
        <span
          style={{
            ...badgeStyle(electionOpen ? SEAL_GREEN : SEAL_AMBER),
            lineHeight: '18px',
            fontWeight: 'normal',
          }}
        >
          {electionOpen ? (electionActive ? 'Voting' : 'Open') : 'Closed'}
        </span>
      </div>
      <div style={{ color: INK_SOFT }}>
        The Vicar acts as the Church's elected leader while the Bishop is
        absent.
      </div>
      <div
        style={{
          color: SEAL_AMBER,
          fontSize: '20px',
          fontWeight: 'bold',
          marginTop: '8px',
        }}
      >
        {electionTime}
      </div>
      <div style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
        {electionActive ? 'Time Remaining' : 'Election Duration'}
      </div>
      <div style={{ color: INK_SOFT, marginTop: '8px' }}>
        The candidate with the most votes becomes Vicar. Ties are decided by the
        gods.
      </div>
      <div className="Parchment__Header">
        {electionActive ? 'Candidates' : 'Eligible Candidates'}
      </div>
      {electionActive ? (
        <div
          style={{
            display: 'flex',
            flexWrap: 'wrap',
            justifyContent: 'center',
            gap: '10px',
            padding: '4px 0',
          }}
        >
          {data.candidates.map((candidate) => (
            <div
              key={candidate.ref}
              style={{
                width: '150px',
                display: 'flex',
                flexDirection: 'column',
                padding: '8px 10px',
                background: 'var(--p-row-stripe)',
                border: '1px solid var(--p-button-edge)',
                borderRadius: '2px',
              }}
            >
              <div style={{ fontWeight: 'bold' }}>{candidate.name}</div>
              <div style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>
                {candidate.role}
              </div>
              <div style={{ color: SEAL_AMBER, fontSize: FONT_SMALL }}>
                {candidate.patron || 'No patron'}
              </div>
              <div
                style={{
                  color: INK_SOFT,
                  fontSize: FONT_SMALL,
                  margin: '4px 0 8px',
                }}
              >
                {candidate.votes} {candidate.votes === 1 ? 'vote' : 'votes'}
                {data.vote === candidate.ref && ' · Your vote'}
              </div>
              {!!data.eligible_voter && (
                <button
                  type="button"
                  aria-pressed={data.vote === candidate.ref}
                  style={{
                    ...choiceButtonStyle(data.vote === candidate.ref),
                    marginTop: 'auto',
                    marginRight: 0,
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
        <div style={{ color: INK_SOFT }}>Templar · Acolyte · Martyr</div>
      )}
      <div style={{ color: INK_SOFT, marginTop: '8px' }}>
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
            ...inkButtonStyle(),
            width: '100%',
            marginTop: '10px',
            padding: '6px',
          }}
          onClick={() => act('start_vicar_election')}
        >
          Stand for Vicar
        </button>
      )}
    </div>
  );
};

const MeritTab = () => {
  const { data } = useBackend<Data>();

  return (
    <>
      <div className="Parchment__Sheet" style={noteStyle}>
        A record of deeds that have earned the favor of the divine.
        <br />
        Listed from most to least recent.
      </div>
      {!data.favor_history.length ? (
        <div className="Parchment__Sheet" style={noteStyle}>
          No divine favor gains have been recorded.
        </div>
      ) : (
        <div className="Parchment__Sheet Parchment__Rows">
          {data.favor_history.map((gain, index) => (
            <div
              key={`${gain.source}-${index}`}
              style={{
                display: 'flex',
                justifyContent: 'space-between',
                gap: '12px',
                padding: '6px 12px',
              }}
            >
              <span>{gain.source}</span>
              <span
                style={{
                  color: SEAL_GREEN,
                  fontWeight: 'bold',
                  whiteSpace: 'nowrap',
                }}
              >
                +{formatFavorAmount(gain.amount)}
              </span>
            </div>
          ))}
        </div>
      )}
    </>
  );
};
