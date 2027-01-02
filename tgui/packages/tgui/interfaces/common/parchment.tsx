import type { CSSProperties, ReactNode } from 'react';
import { Tooltip } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

export const FONT_TINY = 'var(--p-font-tiny)';
export const FONT_SMALL = 'var(--p-font-small)';
export const FONT_BODY = 'var(--p-font-body)';
export const FONT_LEAD = 'var(--p-font-lead)';
export const FONT_TITLE = 'var(--p-font-title)';
export const FONT_HEAD = 'var(--p-font-head)';

export const INK = 'var(--p-ink)';
export const INK_SOFT = 'var(--p-ink-soft)';
export const INK_FAINT = 'var(--p-ink-faint)';
export const LOOSE_INK = 'var(--p-loose-ink, var(--p-ink-soft))';
export const PARCHMENT_SHADOW = 'var(--p-bg-shadow)';
export const SEAL_RED = 'var(--p-seal-red)';
export const SEAL_RED_SOFT = 'var(--p-seal-red-soft)';
export const SEAL_GREEN = 'var(--p-seal-green)';
export const SEAL_BLUE = 'var(--p-seal-blue)';
export const SEAL_AMBER = 'var(--p-seal-amber)';
export const BUTTON_BG = 'var(--p-button-bg)';
export const TITLE = 'var(--p-title)';
export const TITLE_FONT = 'var(--p-title-font)';

export const tintedInk = (color: string) =>
  `oklch(from ${color} clamp(var(--p-tint-min), l, var(--p-tint-max)) min(c, var(--p-tint-chroma, 0.15)) h)`;

export const PETITION_PURPLE = tintedInk('#a872c4');

export const machineTitle = (name: string) =>
  name.charAt(0).toUpperCase() + name.slice(1).toLowerCase();

export const SERIF = 'var(--p-font-family, "Lora", Georgia, serif)';

export const pageStyle: CSSProperties = {
  position: 'relative',
  minHeight: '100%',
  padding: '18px 28px 28px 28px',
  fontFamily: SERIF,
  color: INK,
  fontSize: FONT_BODY,
  lineHeight: 1.5,
};

type ParchmentPageProps = {
  children: ReactNode;
  className?: string;
  style?: CSSProperties;
};

export const ParchmentPage = (props: ParchmentPageProps) => {
  const { children, className, style } = props;

  return (
    <div
      className={classes(['Parchment__Page', className])}
      style={{ ...pageStyle, ...style }}
    >
      {children}
    </div>
  );
};

export const titleStyle: CSSProperties = {
  textAlign: 'center',
  fontSize: '22px',
  fontWeight: 'bold',
  fontFamily: TITLE_FONT,
  color: 'var(--p-loose-title, var(--p-title))',
  margin: '0 0 4px 0',
};

export const subtitleStyle: CSSProperties = {
  textAlign: 'center',
  color: LOOSE_INK,
  fontStyle: 'italic',
  fontSize: FONT_BODY,
  marginBottom: '10px',
};

export const rulerStyle: CSSProperties = {
  height: '1px',
  background: `linear-gradient(90deg, transparent 0%, var(--p-loose-ink, ${INK_FAINT}) 20%, var(--p-loose-ink, ${INK_FAINT}) 80%, transparent 100%)`,
  border: 'none',
  margin: '8px 0 14px 0',
};

export const sectionHeaderStyle: CSSProperties = {
  fontSize: FONT_TITLE,
  color: TITLE,
  fontWeight: 'bold',
  borderBottom: `1px solid ${INK_FAINT}`,
  paddingBottom: '2px',
  marginTop: '10px',
  marginBottom: '8px',
};

export const tabBarStyle: CSSProperties = {
  display: 'flex',
  gap: '6px',
  justifyContent: 'center',
  margin: '10px 0 6px 0',
};

export const tabFace = (active: boolean): CSSProperties =>
  active
    ? {
        background: 'var(--p-tab-pressed, var(--p-tab-active-bg))',
        boxShadow: 'var(--p-tab-pressed-shadow, none)',
      }
    : {
        background: 'var(--p-button-face, transparent)',
        boxShadow: 'var(--p-button-raised, none)',
      };

export const tabStyle = (active: boolean): CSSProperties => ({
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  padding: '4px 18px',
  color: active ? INK : `var(--p-tab-ink, ${INK_FAINT})`,
  ...tabFace(active),
  border: `1px solid var(--p-button-edge, ${active ? INK_SOFT : 'transparent'})`,
  borderRadius: '2px',
  cursor: 'pointer',
  fontWeight: active ? 'var(--p-active-weight, bold)' : 'normal',
});

export const subTabBarStyle: CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  gap: '4px',
  justifyContent: 'flex-start',
  margin: '6px 0',
};

export const subTabStyle = (active: boolean): CSSProperties => ({
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  padding: '3px 10px',
  color: active ? INK : `var(--p-tab-ink, ${INK_FAINT})`,
  ...tabFace(active),
  border: `1px solid var(--p-button-edge, ${active ? INK_SOFT : INK_FAINT})`,
  borderRadius: '2px',
  cursor: 'pointer',
  fontWeight: active ? 'var(--p-active-weight, bold)' : 'normal',
  whiteSpace: 'nowrap',
});

/// Wiki-style table-of-contents link. Renders as plain text with a dashed separator
/// between rows, a subtle background tint when selected, and a hover underline.
/// Apply via `style={tocLinkStyle(active)} className="toc-link"` on a button or anchor.
/// Hover style lives in parchment.scss (and variants) keyed off the .toc-link class.
export const tocLinkStyle = (active: boolean): CSSProperties => ({
  display: 'block',
  width: '100%',
  textAlign: 'left',
  background: active
    ? 'var(--p-tab-pressed, var(--p-tab-active-bg))'
    : 'var(--p-toc-face, transparent)',
  boxShadow: active ? 'var(--p-toc-pressed-shadow, none)' : undefined,
  border: 'none',
  borderBottom: `var(--p-toc-line, 1px dashed ${INK_FAINT})`,
  padding: '4px 12px',
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: active ? INK : INK_SOFT,
  fontWeight: active ? 'var(--p-active-weight, bold)' : 'normal',
  cursor: 'pointer',
  whiteSpace: 'normal',
  lineHeight: 1.3,
});

export const cardStyle: CSSProperties = {
  background: 'var(--p-card-face, var(--p-card-bg))',
  border: `1px solid var(--p-button-edge, ${INK_FAINT})`,
  borderRadius: '2px',
  padding: '8px 12px',
  marginBottom: '10px',
  boxShadow: 'var(--p-field-sunken, 1px 1px 4px var(--p-card-shadow))',
};

export const dashedFrameStyle: CSSProperties = {
  padding: '8px 10px',
  border: `1px dashed ${INK_FAINT}`,
  textAlign: 'left',
  fontSize: FONT_BODY,
  lineHeight: 1.4,
  color: INK_SOFT,
};

export const stickyLeftCellStyle: CSSProperties = {
  position: 'sticky',
  left: 0,
  background: 'var(--p-card-face, var(--p-card-bg))',
};

export const badgeStyle = (color: string): CSSProperties => ({
  display: 'inline-block',
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  padding: '1px 7px',
  marginLeft: '6px',
  color: 'var(--p-badge-text)',
  textShadow: 'none',
  background: color,
  border: `1px solid ${color}`,
  borderRadius: '2px',
  verticalAlign: 'middle',
});

export const swatchStyle = (
  color: string | undefined,
  size: number,
  selected = false,
): CSSProperties => ({
  boxSizing: 'border-box',
  flexShrink: 0,
  width: `${size}px`,
  height: `${size}px`,
  border: color && '1px solid var(--p-edge)',
  borderRadius: '2px',
  outline: selected ? '2px solid var(--p-link)' : undefined,
  background: color,
});

export const inkButtonStyle = (
  opts: { color?: string; disabled?: boolean } = {},
): CSSProperties => {
  const col = opts.color || INK;
  return {
    fontFamily: SERIF,
    fontSize: FONT_BODY,
    fontWeight: 'bold',
    padding: '2px 10px',
    color: col,
    background: opts.disabled
      ? 'transparent'
      : `var(--p-button-face, ${BUTTON_BG})`,
    border: opts.disabled
      ? `1px dashed ${INK_FAINT}`
      : `1px solid var(--p-button-edge, ${col})`,
    boxShadow: opts.disabled ? undefined : 'var(--p-button-raised, none)',
    borderRadius: '2px',
    cursor: opts.disabled ? 'default' : 'pointer',
    opacity: opts.disabled ? 0.7 : 1,
    transition: 'background-color 80ms linear',
  };
};

export const choiceButtonStyle = (active: boolean): CSSProperties => ({
  ...inkButtonStyle(),
  background: active
    ? 'var(--p-tab-pressed, var(--p-tab-active-bg))'
    : `var(--p-button-face, ${BUTTON_BG})`,
  boxShadow: active
    ? 'var(--p-tab-pressed-shadow, none)'
    : 'var(--p-button-raised, none)',
  fontWeight: active ? 'var(--p-active-weight, bold)' : 'normal',
  marginRight: '4px',
});

export const glyphButtonStyle = (color: string): CSSProperties => ({
  ...inkButtonStyle({ color }),
  flex: '0 0 40px',
  width: '40px',
  height: '24px',
  boxSizing: 'border-box',
  padding: 0,
  lineHeight: 1,
  textAlign: 'center',
  overflow: 'hidden',
});

export const inkInputStyle: CSSProperties = {
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: INK,
  background: BUTTON_BG,
  border: `1px solid ${INK_FAINT}`,
  borderRadius: '2px',
  padding: '2px 6px',
  outline: 'none',
  boxShadow: 'var(--p-field-sunken, none)',
};

export const fieldRowStyle: CSSProperties = {
  display: 'flex',
  padding: '5px 0',
  borderBottom: `var(--p-row-line, 1px dashed ${PARCHMENT_SHADOW})`,
  fontSize: FONT_BODY,
};

export const fieldLabelStyle: CSSProperties = {
  flex: '0 0 145px',
  fontWeight: 500,
  color: SEAL_AMBER,
};

export const fieldValueStyle: CSSProperties = {
  color: INK,
  flex: 1,
  fontFamily: SERIF,
  fontSize: FONT_BODY,
};

export const bannerStyle = (
  color: string,
  soft: boolean = false,
): CSSProperties => ({
  background: soft ? 'var(--p-banner-bg-soft)' : 'var(--p-banner-bg)',
  border: `1px solid ${color}`,
  color: color,
  padding: '6px 12px',
  marginBottom: '10px',
  textAlign: 'center',
  fontWeight: 'bold',
});

export const denseRowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '4px 6px',
  borderBottom: `var(--p-row-line, 1px dashed ${PARCHMENT_SHADOW})`,
  fontFamily: SERIF,
  lineHeight: 1.3,
};

export const ellipsisCellStyle: CSSProperties = {
  flex: 1,
  minWidth: 0,
  overflow: 'hidden',
  textOverflow: 'ellipsis',
  whiteSpace: 'nowrap',
};

export const compactButtonStyle = (
  opts: { color?: string; disabled?: boolean } = {},
): CSSProperties => ({
  ...inkButtonStyle(opts),
  padding: '1px 7px',
  fontSize: FONT_LEAD,
});

export type InkButtonProps = {
  children: ReactNode;
  className?: string;
  disabled?: boolean;
  style?: CSSProperties;
  tooltip?: string | null;
  onClick: () => void;
};

export const InkButton = (props: InkButtonProps) => {
  const { children, className, disabled, style, tooltip, onClick } = props;
  const button = (
    <button
      type="button"
      className={className}
      aria-disabled={disabled}
      style={{ ...inkButtonStyle({ disabled }), ...style }}
      onClick={disabled ? undefined : onClick}
    >
      {children}
    </button>
  );
  return tooltip ? <Tooltip content={tooltip}>{button}</Tooltip> : button;
};

export const ParchmentProgressBar = (props: {
  value: number;
  max: number;
  color: string;
}) => {
  const { value, max, color } = props;
  const pct = max > 0 ? Math.min((value / max) * 100, 100) : 0;
  return (
    <div
      style={{
        background: PARCHMENT_SHADOW,
        height: '6px',
        borderRadius: '2px',
        margin: '2px 0',
      }}
    >
      <div
        style={{
          background: color,
          width: `${pct}%`,
          height: '100%',
          borderRadius: '2px',
        }}
      />
    </div>
  );
};

export const PriceTag = (props: {
  price: number;
  tariff?: number;
  cantAfford?: boolean;
  title?: string;
  strikethrough?: number;
}) => {
  const { price, tariff, cantAfford, title, strikethrough } = props;
  const hasTariff = !!tariff && tariff > 0;
  const hasStrike = !!strikethrough && strikethrough > price;
  return (
    <div
      style={{
        fontSize: FONT_LEAD,
        color: cantAfford ? INK_FAINT : INK,
        flexShrink: 0,
        whiteSpace: 'nowrap',
      }}
      title={title}
    >
      {hasStrike && (
        <span
          style={{
            color: INK_FAINT,
            textDecoration: 'line-through',
            marginRight: '4px',
            fontSize: FONT_BODY,
          }}
        >
          {strikethrough}m
        </span>
      )}
      <span style={{ color: hasStrike ? SEAL_GREEN : 'inherit' }}>{price}</span>
      <span style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>m</span>
      {hasTariff && (
        <span
          style={{ color: INK_SOFT, fontSize: FONT_SMALL, marginLeft: '3px' }}
        >
          (incl.
          <span style={{ color: SEAL_AMBER, marginLeft: '2px' }}>{tariff}</span>
          )
        </span>
      )}
    </div>
  );
};

export type RateSeal = {
  label: string;
  value: string;
  color: string;
  struck?: boolean;
  note?: string;
  noteColor?: string;
  title?: string;
};

export const RateSeals = (props: { seals: RateSeal[] }) => {
  const { seals } = props;
  return (
    <div
      style={{
        display: 'grid',
        gridTemplateColumns: `repeat(${seals.length}, minmax(0, 1fr))`,
        gap: '8px',
        marginBottom: '10px',
      }}
    >
      {seals.map((seal) => (
        <div
          key={seal.label}
          title={seal.title}
          style={{
            border: `1px solid ${seal.color}`,
            borderRadius: '2px',
            background: 'var(--p-card-face, var(--p-card-bg))',
            padding: '4px 8px',
            textAlign: 'center',
            fontFamily: SERIF,
          }}
        >
          <div
            style={{
              fontSize: FONT_SMALL,
              color: INK_SOFT,
            }}
          >
            {seal.label}
          </div>
          <div
            style={{
              fontSize: '20px',
              fontWeight: 'bold',
              lineHeight: 1.25,
              color: seal.struck ? INK_FAINT : seal.color,
              textDecoration: seal.struck ? 'line-through' : undefined,
            }}
          >
            {seal.value}
          </div>
          {!!seal.note && (
            <div
              style={{
                fontSize: FONT_SMALL,
                fontWeight: 'bold',
                color: seal.noteColor || seal.color,
              }}
            >
              {seal.note}
            </div>
          )}
        </div>
      ))}
    </div>
  );
};
