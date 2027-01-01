import { type CSSProperties, useState } from 'react';

import {
  FONT_BODY,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
} from '../../common/parchment';
import type { ArtifactClass, Encampment, NoticeboardData } from '../types';

const tableStyle = {
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: INK,
};

export const encampmentStatus = (encampment: Encampment) => {
  switch (encampment.report) {
    case 'occupied':
      return { text: encampment.holder, color: SEAL_RED };
    case 'cleared':
      return { text: 'Cleared', color: SEAL_GREEN };
    case 'unstable':
      return { text: 'Unstable', color: SEAL_AMBER };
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
          className="Parchment__Sheet"
          style={{
            color: INK_FAINT,
            textAlign: 'center',
            padding: '24px 0',
          }}
        >
          No encampments known.
        </div>
      ) : (
        <EncampmentTable label="Encampment" encampments={encampments} />
      )}

      {ruptures.length > 0 && <RupturesTable ruptures={ruptures} />}
    </>
  );
};

const EncampmentTable = ({
  label,
  encampments,
}: {
  label: string;
  encampments: Encampment[];
}) => (
  <div className="Parchment__Sheet">
    <table className="Parchment__Table" style={tableStyle}>
      <thead>
        <tr>
          <th>{label}</th>
          <th>Region</th>
          <th>Occupied By</th>
          <th>Threat</th>
          <th>Recommended Fellowship Size</th>
          <th>Threat Cleared</th>
          <th>Rumored Artifact</th>
          <th>Last Report</th>
        </tr>
      </thead>
      <tbody>
        {encampments.map((encampment) => {
          const status = encampmentStatus(encampment);
          return (
            <tr key={encampment.name}>
              <td style={{ fontWeight: 'bold' }}>
                {encampment.name}
                {!!encampment.major && ' (Major)'}
              </td>
              <td>
                {[encampment.region, encampment.location]
                  .filter(Boolean)
                  .join(', ') || '-'}
              </td>
              <td
                style={{
                  color: status.color,
                  fontWeight: 'bold',
                }}
              >
                {status.text}
              </td>
              <td>{encampmentThreat(encampment) || '-'}</td>
              <td>{encampment.size || '-'}</td>
              <td>{encampment.bands ? `${encampment.bands} bands` : '-'}</td>
              <td>{encampment.rumor || '-'}</td>
              <td style={{ color: INK_SOFT }}>{encampment.reported || '-'}</td>
            </tr>
          );
        })}
      </tbody>
    </table>
  </div>
);

const RupturesTable = ({ ruptures }: { ruptures: Encampment[] }) => (
  <>
    <div className="Parchment__Sheet Parchment__Card" style={{ marginTop: 14 }}>
      <div className="Parchment__Header">Leyline Ruptures</div>
      <div style={{ color: INK_SOFT, fontSize: FONT_BODY, marginBottom: 8 }}>
        Occasionally, the leylines in Kingshold can rupture, leading to pockets
        of ruin from the older days of Tarichea, or as some scholars say,
        pockets of ruins from another dimension or time. They are quite
        profitable to dive into.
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
        they lead to, and how many bands of threats they will clear once
        cleared.
      </div>
    </div>
    <EncampmentTable label="Alleged Ruin" encampments={ruptures} />
  </>
);

const HelpPanel = ({ classes }: { classes: ArtifactClass[] }) => (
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
