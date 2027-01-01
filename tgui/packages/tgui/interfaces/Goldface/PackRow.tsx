import {
  compactButtonStyle,
  denseRowStyle,
  FONT_SMALL,
  INK,
  INK_FAINT,
  INK_SOFT,
  PriceTag,
} from '../common/parchment';
import { WareIcon } from '../common/WareIcon';
import type { ActFn, VendingPack } from './types';
import { starsIfIlliterate } from './util';

type Props = {
  pack: VendingPack;
  budget: number;
  canRead: boolean;
  showCategory: boolean;
  browseOnly: boolean;
  act: ActFn;
};

export const PackRow = (props: Props) => {
  const { pack, budget, canRead, showCategory, browseOnly, act } = props;
  const cantAfford = budget < pack.price;
  const hasTariff = pack.price_tariff > 0;
  const hasStats = !!pack.has_stats && canRead;
  const priceTitle = hasTariff
    ? `${pack.price_base}m + ${pack.price_tariff}m tariff = ${pack.price}m`
    : `${pack.price}m`;
  return (
    <div style={{ ...denseRowStyle, padding: '2px 8px', lineHeight: 1.2 }}>
      <WareIcon icon={pack.icon} icon_state={pack.icon_state} />
      <div
        style={{
          flex: 1,
          minWidth: 0,
          overflowWrap: 'anywhere',
          color: INK,
        }}
        title={
          hasStats
            ? `${pack.name} - click to view properties`
            : showCategory
              ? `${pack.name} - ${pack.category}`
              : pack.name
        }
      >
        {pack.qty > 1 && (
          <span
            style={{
              color: INK_SOFT,
              marginRight: '4px',
            }}
          >
            x{pack.qty}
          </span>
        )}
        {hasStats ? (
          <span
            style={{
              cursor: 'pointer',
              textDecoration: 'underline dotted',
              textUnderlineOffset: '3px',
            }}
            onClick={() => act('preview', { ref: pack.ref })}
          >
            {pack.name}
          </span>
        ) : (
          starsIfIlliterate(pack.name, canRead)
        )}
      </div>
      <PriceTag
        price={pack.price}
        tariff={pack.price_tariff}
        cantAfford={cantAfford}
        title={priceTitle}
      />
      <div style={{ flexShrink: 0 }}>
        {browseOnly ? (
          <span
            style={{
              color: INK_FAINT,
              fontSize: FONT_SMALL,
            }}
          >
            browse
          </span>
        ) : (
          <button
            type="button"
            style={compactButtonStyle({ disabled: cantAfford })}
            disabled={cantAfford}
            onClick={() => act('buy', { ref: pack.ref })}
            title={`Buy ${pack.name} for ${pack.price}m`}
          >
            Buy
          </button>
        )}
      </div>
    </div>
  );
};
