import { INK_FAINT, tintedInk } from '../common/parchment';
import { CenteredEmpty, frameInk, TabHeading } from './shared';
import type { WhispersSnapshot } from './types';

const WhisperColumn = (props: {
  title: string;
  accent: string;
  textColor: string;
  background: string;
  entries: string[];
  empty: string;
}) => {
  const { title, accent, textColor, background, entries, empty } = props;
  return (
    <div style={{ flex: 1, minWidth: 0, padding: '0 15px' }}>
      <TabHeading color={accent}>{title}</TabHeading>
      {entries.length === 0 && (
        <CenteredEmpty>{empty}</CenteredEmpty>
      )}
      {entries.map((entry, index) => (
        <div
          key={index}
          style={{
            color: tintedInk(textColor),
            background,
            borderLeft: `3px solid ${frameInk(accent)}`,
            borderRadius: '0 3px 3px 0',
            marginBottom: '12px',
            padding: '8px',
            overflowWrap: 'anywhere',
          }}
        >
          {entry}
        </div>
      ))}
    </div>
  );
};

export const WhispersTab = (props: { whispers: WhispersSnapshot }) => (
  <div style={{ display: 'flex' }}>
    <WhisperColumn
      title="Last Words"
      accent="#bd1717"
      textColor="#ff6b6b"
      background="rgba(189, 23, 23, 0.08)"
      entries={props.whispers.last_words}
      empty="No last words told"
    />
    <div style={{ width: '1px', background: INK_FAINT }} />
    <WhisperColumn
      title="Prayers"
      accent="#e6b327"
      textColor="#dbd9d9"
      background="rgba(230, 179, 39, 0.08)"
      entries={props.whispers.prayers}
      empty="No prayers made"
    />
  </div>
);
