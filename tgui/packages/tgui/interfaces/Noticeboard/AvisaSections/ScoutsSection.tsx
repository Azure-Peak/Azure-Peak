import { useState } from 'react';

import {
  badgeStyle,
  FONT_BODY,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SEAL_RED,
  SERIF,
  tintedInk,
} from '../../common/parchment';
import type { NoticeboardData, ScoutBlockade, ScoutRegion } from '../types';

const tableStyle = {
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: INK,
};

export const ScoutsSection = ({ data }: { data: NoticeboardData }) => {
  const regions = data.scout_regions ?? [];
  const [helpOpen, setHelpOpen] = useState(false);

  return (
    <>
      <div style={{ marginBottom: 10 }}>
        <button
          type="button"
          style={{
            ...inkButtonStyle({}),
            fontSize: FONT_BODY,
            padding: '2px 6px',
          }}
          onClick={() => setHelpOpen((v) => !v)}
        >
          {helpOpen ? 'Hide About Scout Reports' : 'About Scout Reports'}
        </button>
        {helpOpen && <HelpPanel />}
      </div>

      {regions.length === 0 ? (
        <EmptyMessage text="No scout reports yet." />
      ) : (
        <div className="Parchment__Sheet">
          <table className="Parchment__Table" style={tableStyle}>
            <thead>
              <tr>
                <th>Region</th>
                <th>Danger</th>
                <th>Blockade</th>
                <th>Wardens' Word</th>
              </tr>
            </thead>
            <tbody>
              {regions.map((r) => (
                <RegionRow key={r.region_name} region={r} />
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
};

const RegionRow = ({ region }: { region: ScoutRegion }) => {
  return (
    <tr>
      <td>
        <div style={{ fontWeight: 'bold' }}>{region.region_name}</div>
      </td>
      <td>
        <span
          style={{
            color: tintedInk(region.danger_color),
            fontWeight: 'bold',
          }}
        >
          {region.danger_level}
        </span>
      </td>
      <td>
        {region.blockaded ? (
          region.blockades.map((b, i) => (
            <BlockadeEntry key={i} blockade={b} first={i === 0} />
          ))
        ) : (
          <span style={{ color: INK_FAINT }}>-</span>
        )}
      </td>
      <td style={{ fontStyle: 'italic', color: INK_SOFT }}>
        {region.ic_descriptions.length > 0
          ? region.ic_descriptions.join('; ')
          : '- the wardens have nothing to add -'}
      </td>
    </tr>
  );
};

const BlockadeEntry = ({
  blockade,
  first,
}: {
  blockade: ScoutBlockade;
  first: boolean;
}) => (
  <div style={{ marginTop: first ? 0 : 6 }}>
    <div
      style={{
        fontSize: FONT_BODY,
        color: SEAL_RED,
        fontWeight: 'bold',
      }}
    >
      {blockade.faction_label || 'unknown raiders'}
      {!blockade.gathering && (
        <span
          style={{
            marginLeft: 6,
            color: INK_SOFT,
            fontSize: FONT_BODY,
            fontWeight: 'normal',
          }}
        >
          {blockade.days_active}d
        </span>
      )}
    </div>
    {!!blockade.region_label && (
      <div
        style={{
          color: INK_SOFT,
          fontSize: FONT_BODY,
          marginTop: 1,
        }}
      >
        {blockade.gathering ? 'massing on the road to' : 'blocking'}{' '}
        {blockade.region_label}
      </div>
    )}
    {blockade.gathering ? (
      <div style={{ marginTop: 3, marginLeft: -6 }}>
        <span style={badgeStyle(SEAL_RED)}>STRIKES AT DAWN</span>
      </div>
    ) : blockade.writ_out ? (
      <div style={{ marginTop: 3, marginLeft: -6 }}>
        <span style={badgeStyle(SEAL_AMBER)}>SCROLL OUT</span>
      </div>
    ) : (
      <div
        style={{
          marginTop: 3,
          color: SEAL_AMBER,
          fontSize: FONT_BODY,
        }}
      >
        Awaiting scroll
      </div>
    )}
  </div>
);

const EmptyMessage = ({ text }: { text: string }) => (
  <div
    className="Parchment__Sheet"
    style={{
      color: INK_FAINT,
      textAlign: 'center',
      padding: '24px 0',
    }}
  >
    {text}
  </div>
);

const HelpPanel = () => (
  <div
    style={{
      marginTop: 8,
      padding: '8px 12px',
      background: 'var(--p-card-face)',
      border: `1px solid ${INK_FAINT}`,
      color: INK_SOFT,
      fontSize: FONT_BODY,
      lineHeight: 1.5,
    }}
  >
    <p style={{ margin: '0 0 6px 0' }}>
      Scouts rate how dangerous a region is from <b>Safe</b> to <b>Low</b> to{' '}
      <b>Moderate</b> to <b>Dangerous</b> to <b>Bleak</b>.
    </p>
    <p style={{ margin: '0 0 6px 0' }}>
      Ambushes from common creechurs and brigands are unlikely in a safe region.
      A region with low threat may yield lone foes. Only Azure Basin, Azure
      Grove, and the Terrorbog can be made fully safe. Regions not listed are
      outside the wardens' charge and stay dangerous.
    </p>
    <p style={{ margin: '0 0 6px 0' }}>
      You lower a region's danger by drawing out villains and creechurs and
      killing them when they ambush. Groups draw larger ambushes. Each extra
      companion counts for less than a lone traveler.
    </p>
    <p style={{ margin: 0 }}>
      A warden's signal horn provokes a sizeable fight matched to the region's
      danger. It is the fastest way to make a region safer. Brigands and
      creechurs return over time, mostly overnight. Bring friends when you use
      the horn.
    </p>
  </div>
);
