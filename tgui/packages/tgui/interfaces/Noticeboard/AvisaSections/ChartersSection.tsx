import { useState } from 'react';
import { classes } from 'tgui-core/react';

import {
  badgeStyle,
  FONT_BODY,
  INK,
  INK_FAINT,
  INK_SOFT,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
} from '../../common/parchment';
import type { Charter, NoticeboardData } from '../types';

export const ChartersSection = ({ data }: { data: NoticeboardData }) => {
  const charters = (data.charters ?? []).slice().sort((a, b) => {
    if (!!a.active !== !!b.active) {
      return a.active ? -1 : 1;
    }
    return a.name.localeCompare(b.name);
  });
  if (charters.length === 0) {
    return (
      <EmptyMessage text="No Charters have been sealed yet." />
    );
  }
  return (
    <div className="Parchment__Sheet">
      {charters.map((c, i) => (
        <CharterRow key={i} charter={c} odd={i % 2 === 0} />
      ))}
    </div>
  );
};

const CharterRow = ({ charter, odd }: { charter: Charter; odd: boolean }) => {
  const [open, setOpen] = useState(false);
  return (
    <div
      className={classes([odd && 'Parchment__Row--odd'])}
      style={{ padding: '6px 12px', cursor: 'pointer' }}
      onClick={() => setOpen((v) => !v)}
    >
      <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
        <span
          style={{
            color: INK_FAINT,
            fontSize: FONT_BODY,
            width: 10,
          }}
        >
          {open ? '▾' : '▸'}
        </span>
        <span
          style={{
            flex: 1,
            fontSize: FONT_BODY,
            fontWeight: 'bold',
            color: INK,
            fontFamily: SERIF,
          }}
        >
          {charter.name}
          <span
            style={{
              marginLeft: 8,
              color: INK_SOFT,
              fontSize: FONT_BODY,
              fontWeight: 'normal',
            }}
          >
            of {charter.year}
          </span>
        </span>
        {charter.active ? (
          <span style={badgeStyle(SEAL_GREEN)}>IN FORCE</span>
        ) : (
          <span style={badgeStyle(SEAL_RED)}>SUSPENDED</span>
        )}
      </div>
      {open && (
        <div
          style={{
            marginTop: 6,
            paddingLeft: 18,
            whiteSpace: 'pre-wrap',
            color: INK,
            fontSize: FONT_BODY,
          }}
        >
          {charter.flavor_text}
        </div>
      )}
    </div>
  );
};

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
