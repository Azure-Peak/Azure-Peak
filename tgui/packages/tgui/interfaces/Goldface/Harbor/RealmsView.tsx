import { cardStyle, FONT_BODY, INK_SOFT, SERIF } from '../../common/parchment';
import type { HarborRealm } from '../types';
import { REALM_GRID_COLUMNS, RealmRow } from './RealmRow';

const HeaderStrip = () => (
  <div
    style={{
      display: 'grid',
      gridTemplateColumns: REALM_GRID_COLUMNS,
      alignItems: 'baseline',
      columnGap: '8px',
      padding: '4px 12px',
      borderBottom: '1px solid var(--pm-edge)',
      fontFamily: SERIF,
      fontSize: FONT_BODY,
      color: INK_SOFT,
    }}
  >
    <div>&nbsp;</div>
    <div>Realm / Conditions</div>
    <div>Demand / Buys / Sells</div>
  </div>
);

export const RealmsView = (props: { realms: HarborRealm[] }) => {
  const { realms } = props;
  if (realms.length === 0) {
    return (
      <div
        style={{
          ...cardStyle,
          textAlign: 'center',
          color: INK_SOFT,
        }}
      >
        No foreign realms recorded.
      </div>
    );
  }
  return (
    <div className="Parchment__Sheet">
      <div className="Parchment__Header">Foreign Realms ({realms.length})</div>
      <HeaderStrip />
      <div className="Parchment__Rows">
        {realms.map((r) => (
          <RealmRow key={r.id} realm={r} />
        ))}
      </div>
    </div>
  );
};
