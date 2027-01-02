import type { CSSProperties } from 'react';

import { FONT_SMALL, INK_SOFT, inkButtonStyle } from '../common/parchment';

const barStyle: CSSProperties = {
  display: 'grid',
  gridTemplateColumns: 'minmax(0, 1fr) auto minmax(0, 1fr)',
  alignItems: 'center',
  gap: '8px',
  padding: '5px 8px',
};

const sideStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '8px',
};

const subStyle: CSSProperties = {
  color: INK_SOFT,
  fontStyle: 'italic',
  fontSize: FONT_SMALL,
  fontWeight: 'normal',
};

type NavProps = {
  monthName: string;
  year: number;
  seasonLine: string;
  showReturn: boolean;
  onPrev: () => void;
  onNext: () => void;
  onReturn: () => void;
};

export const Nav = (props: NavProps) => {
  const { monthName, year, seasonLine, showReturn, onPrev, onNext, onReturn } =
    props;
  return (
    <div className="Parchment__Header" style={barStyle}>
      <div style={sideStyle}>
        <button type="button" style={inkButtonStyle({})} onClick={onPrev}>
          {'< Prev'}
        </button>
        <span style={subStyle}>Year {year} AP</span>
      </div>
      <div style={{ textAlign: 'center' }}>
        <div>{monthName}</div>
        <div style={subStyle}>{seasonLine}</div>
      </div>
      <div style={{ ...sideStyle, justifyContent: 'flex-end' }}>
        <button
          type="button"
          style={{
            ...inkButtonStyle({}),
            visibility: showReturn ? undefined : 'hidden',
          }}
          onClick={onReturn}
        >
          Return to Today
        </button>
        <button type="button" style={inkButtonStyle({})} onClick={onNext}>
          {'Next >'}
        </button>
      </div>
    </div>
  );
};
