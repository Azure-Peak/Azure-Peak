import { type CSSProperties, useState } from 'react';

import {
  FONT_BODY,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  PARCHMENT_SHADOW,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
  sectionHeaderStyle,
} from '../../common/parchment';
import type {
  ArtifactClass,
  Encampment,
  LeylineRupture,
  NoticeboardData,
} from '../types';

const tableStyle: CSSProperties = {
  width: '100%',
  borderCollapse: 'collapse',
  fontFamily: SERIF,
  fontSize: FONT_BODY,
};

const headerCellStyle: CSSProperties = {
  textAlign: 'left',
  padding: '4px 8px 6px 8px',
  color: SEAL_AMBER,
  borderBottom: `1px solid ${INK_FAINT}`,
};

const headerCellWithDivider: CSSProperties = {
  ...headerCellStyle,
  borderLeft: `1px dashed ${PARCHMENT_SHADOW}`,
};

const cellStyle: CSSProperties = {
  padding: '6px 8px',
  borderBottom: `1px dashed ${PARCHMENT_SHADOW}`,
  verticalAlign: 'top',
  color: INK,
};

const cellWithDivider: CSSProperties = {
  ...cellStyle,
  borderLeft: `1px dashed ${PARCHMENT_SHADOW}`,
};

export const encampmentStatus = (encampment: Encampment) => {
  switch (encampment.report) {
    case 'occupied':
      return { text: encampment.holder, color: SEAL_RED };
    case 'cleared':
      return { text: 'Cleared', color: SEAL_GREEN };
    case 'empty':
      return { text: 'Abandoned', color: INK_FAINT };
    default:
      return { text: 'Unknown', color: INK_FAINT };
  }
};

export const encampmentThreat = (encampment: Encampment) =>
  encampment.report === 'occupied' ? encampment.threat : '';

export const EncampmentsSection = ({ data }: { data: NoticeboardData }) => {
  const encampments = data.encampments ?? [];
  const ruptures = data.ruptures ?? [];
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
          ?
        </button>
        {helpOpen && <HelpPanel classes={data.artifact_classes ?? []} />}
      </div>

      {encampments.length === 0 ? (
        <div
          style={{
            color: INK_FAINT,
            textAlign: 'center',
            padding: '24px 0',
          }}
        >
          No encampments known.
        </div>
      ) : (
        <table style={tableStyle}>
          <thead>
            <tr>
              <th style={headerCellStyle}>Encampment</th>
              <th style={headerCellWithDivider}>Region</th>
              <th style={headerCellWithDivider}>Occupied By</th>
              <th style={headerCellWithDivider}>Threat</th>
              <th style={headerCellWithDivider}>Threat Cleared</th>
              <th style={headerCellWithDivider}>Rumored Artifact</th>
              <th style={headerCellWithDivider}>Last Report</th>
            </tr>
          </thead>
          <tbody>
            {encampments.map((encampment) => {
              const status = encampmentStatus(encampment);
              return (
                <tr key={encampment.name}>
                  <td style={{ ...cellStyle, fontWeight: 'bold' }}>
                    {encampment.name}
                    {!!encampment.major && ' (Major)'}
                  </td>
                  <td style={cellWithDivider}>
                    {[encampment.region, encampment.location]
                      .filter(Boolean)
                      .join(', ') || '-'}
                  </td>
                  <td
                    style={{
                      ...cellWithDivider,
                      color: status.color,
                      fontWeight: 'bold',
                    }}
                  >
                    {status.text}
                  </td>
                  <td style={cellWithDivider}>
                    {encampmentThreat(encampment) || '-'}
                  </td>
                  <td style={cellWithDivider}>
                    {encampment.bands ? `${encampment.bands} bands` : '-'}
                  </td>
                  <td style={cellWithDivider}>{encampment.rumor || '-'}</td>
                  <td style={{ ...cellWithDivider, color: INK_SOFT }}>
                    {encampment.reported || '-'}
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      )}

      {ruptures.length > 0 && <RupturesTable ruptures={ruptures} />}
    </>
  );
};

const RupturesTable = ({ ruptures }: { ruptures: LeylineRupture[] }) => (
  <div style={{ marginTop: 20 }}>
    <div style={sectionHeaderStyle}>Leyline Ruptures</div>
    <div style={{ color: INK_SOFT, fontSize: FONT_BODY, marginBottom: 8 }}>
      Occasionally, the leylines in Kingshold can rupture, leading to pockets of
      ruin from the older days of Tarichea, or as some scholars say, pockets of
      ruins from another dimension or time. They are quite profitable to dive
      into.
    </div>
    <div
      style={{
        color: INK_SOFT,
        fontStyle: 'italic',
        fontSize: FONT_BODY,
        marginBottom: 8,
      }}
    >
      These are the rumors of leyline ruptures in Kingshold, the alleged ruins
      they lead to, and how many bands of threats they will clear once cleared.
    </div>
    <table style={tableStyle}>
      <thead>
        <tr>
          <th style={headerCellStyle}>Alleged Ruin</th>
          <th style={headerCellWithDivider}>Region</th>
          <th style={headerCellWithDivider}>Rumored Artifact</th>
          <th style={headerCellWithDivider}>Threat Cleared</th>
        </tr>
      </thead>
      <tbody>
        {ruptures.map((rupture) => (
          <tr key={rupture.name}>
            <td style={{ ...cellStyle, fontWeight: 'bold' }}>{rupture.name}</td>
            <td style={cellWithDivider}>
              {[rupture.region, rupture.location].filter(Boolean).join(', ') ||
                '-'}
            </td>
            <td style={cellWithDivider}>{rupture.rumor || '-'}</td>
            <td style={cellWithDivider}>
              {rupture.bands ? `${rupture.bands} bands` : '-'}
            </td>
          </tr>
        ))}
      </tbody>
    </table>
  </div>
);

const HelpPanel = ({ classes }: { classes: ArtifactClass[] }) => (
  <div
    style={{
      marginTop: 8,
      padding: '8px 12px',
      background: 'var(--p-card-bg)',
      border: `1px solid ${INK_FAINT}`,
      color: INK_SOFT,
      fontSize: FONT_BODY,
      lineHeight: 1.5,
    }}
  >
    Also known as a dungeon, these will repopulate once every hour and may
    contain random factions and certain rewards. A blockade can be alternatively
    cleared by clearing a major encampment or ruin in the region.
    {classes.length > 0 && (
      <div style={{ marginTop: 8 }}>
        Artifacts can be classified as a regalia, sacred, or sacred regalia:
        <ul style={{ margin: '4px 0 0 0', paddingLeft: 20 }}>
          {classes.map((entry) => (
            <li key={entry.name}>
              <b>{entry.name}:</b> {entry.text}
            </li>
          ))}
        </ul>
      </div>
    )}
  </div>
);
