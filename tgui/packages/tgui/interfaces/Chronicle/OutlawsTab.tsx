import type { CSSProperties } from 'react';

import { CenteredEmpty, SealedNote, TabHeading } from './shared';
import type { OutlawPoster, OutlawsSnapshot } from './types';

const posterStyle: CSSProperties = {
  background: '#f5e7d0',
  border: '3px double #5c2c0f',
  boxShadow: '3px 3px 5px rgba(0, 0, 0, 0.3)',
  boxSizing: 'border-box',
  display: 'flex',
  flexDirection: 'column',
  fontFamily: "'Times New Roman', serif",
  fontWeight: 'bold',
  lineHeight: 1.2,
  minHeight: '250px',
  padding: '8px',
  textAlign: 'center',
  width: '197px',
};

const portraitStyle: CSSProperties = {
  background: '#ccac74',
  border: '2px solid #5c2c0f',
  boxSizing: 'border-box',
  height: '95px',
  margin: '0 auto',
  padding: '3px',
  width: '130px',
};

const posterNameStyle: CSSProperties = {
  alignItems: 'center',
  color: '#000000',
  display: 'flex',
  flex: 1,
  fontSize: '18px',
  justifyContent: 'center',
  marginTop: '5px',
  overflowWrap: 'anywhere',
  textTransform: 'uppercase',
};

const WantedPoster = (props: { poster: OutlawPoster }) => {
  const { name, portrait } = props.poster;
  return (
    <div style={posterStyle}>
      <div style={{ color: '#c70404', fontSize: '28px' }}>WANTED</div>
      <div style={{ borderBottom: '2px solid #8b0000', margin: '5px 0' }} />
      <div style={{ color: '#8b0000', fontSize: '16px', marginBottom: '8px' }}>
        DEAD OR ALIVE
      </div>
      <div style={portraitStyle}>
        {!!portrait && (
          <img
            src={`data:image/png;base64,${portrait}`}
            style={{
              display: 'block',
              height: '100%',
              imageRendering: 'pixelated',
              objectFit: 'cover',
              width: '100%',
            }}
          />
        )}
      </div>
      <div style={posterNameStyle}>{name}</div>
    </div>
  );
};

export const OutlawsTab = (props: { outlaws: OutlawsSnapshot }) => {
  const { sealed, posters } = props.outlaws;
  return (
    <>
      <TabHeading color="#ffd494">Wanted Outlaws</TabHeading>
      {posters.length === 0 && (
        <CenteredEmpty>
          The Realm is peaceful, its inhabitants kind
        </CenteredEmpty>
      )}
      {!!sealed && posters.length > 0 && <SealedNote />}
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          gap: '20px',
          justifyContent: 'center',
          margin: '0 auto',
          maxWidth: '850px',
        }}
      >
        {posters.map((poster) => (
          <WantedPoster key={poster.name} poster={poster} />
        ))}
      </div>
    </>
  );
};
