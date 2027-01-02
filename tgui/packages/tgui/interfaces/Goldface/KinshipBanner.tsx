import type { ReactNode } from 'react';

import {
  cardStyle,
  FONT_BODY,
  INK_SOFT,
  SEAL_GREEN,
  SERIF,
} from '../common/parchment';

export const KinshipBanner = (props: {
  title: ReactNode;
  children: ReactNode;
}) => (
  <div
    style={{
      ...cardStyle,
      border: `1px solid ${SEAL_GREEN}`,
      fontFamily: SERIF,
      fontSize: FONT_BODY,
      lineHeight: 1.4,
    }}
  >
    <span style={{ color: SEAL_GREEN, fontWeight: 'bold', marginRight: '6px' }}>
      {props.title}
    </span>
    <span style={{ color: INK_SOFT }}>{props.children}</span>
  </div>
);
