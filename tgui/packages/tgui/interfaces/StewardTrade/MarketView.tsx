import { useState } from 'react';

import { useBackend } from '../../backend';
import { DawnForecast } from '../common/DawnForecast';
import { MarketBand } from '../common/MarketBand';
import { MinutesLeft } from '../common/MinutesLeft';
import {
  choiceButtonStyle,
  compactButtonStyle,
  FONT_BODY,
  INK,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  SEAL_AMBER,
  SEAL_BLUE,
  SEAL_GREEN,
  SEAL_RED,
  subTabBarStyle,
  subTabStyle,
} from '../common/parchment';
import { groupByCategory } from './helpers';
import type { Data, MarketRow, MarketSegment } from './types';
import { formatMammon } from '../common/format';

export const MarketView = (props: { data: Data }) => {
  const { market_rows, good_catalog } = props.data;

  const groups = groupByCategory(market_rows, good_catalog);
  const [activeCategory, setActiveCategory] = useState<string>(
    groups[0]?.category ?? '',
  );

  const activeGroup =
    groups.find((g) => g.category === activeCategory) ?? groups[0];

  return (
    <div>
      <MarketDae data={props.data} />
      <div className="Parchment__Card Parchment__Sheet">
        <div className="Parchment__Header">Market</div>
        {market_rows.length === 0 ? (
          <div style={{ textAlign: 'center', color: INK_SOFT }}>
            The stockpile isn&apos;t taking any goods right now.
          </div>
        ) : (
          <>
            <div style={subTabBarStyle}>
              {groups.map((g) => (
                <div
                  key={g.category}
                  style={subTabStyle(g.category === activeGroup?.category)}
                  onClick={() => setActiveCategory(g.category)}
                >
                  {g.label} ({g.rows.length})
                </div>
              ))}
            </div>
            {activeGroup && (
              <div
                className="Parchment__Rows"
                style={{ margin: '6px -12px -10px' }}
              >
                {activeGroup.rows.map((row) => {
                  const good = good_catalog[row.good_id];
                  const name = good?.name ?? row.good_id;
                  return (
                    <div key={row.good_id} style={{ padding: '8px 12px' }}>
                      <div style={{ marginBottom: '4px' }}>
                        <span style={{ fontWeight: 'bold' }}>{name}</span>
                        <span
                          style={{
                            color: INK_SOFT,
                            marginLeft: '8px',
                            fontSize: FONT_BODY,
                          }}
                        >
                          Royal stock:{' '}
                          <span style={{ color: INK, fontWeight: 'bold' }}>
                            {row.stock}
                          </span>
                        </span>
                      </div>
                      <StockpileStrip row={row} />
                    </div>
                  );
                })}
              </div>
            )}
          </>
        )}
      </div>
    </div>
  );
};

const MarketDae = (props: { data: Data }) => {
  const { act } = useBackend<Data>();
  const {
    market_dae: dae,
    rental_pay,
    rental_rate,
    market_day_base_rate,
    market_day_surplus_mult,
    market_day_floor,
    is_steward_role,
  } = props.data;
  const midday = dae.rate - 100;
  const surplusRate = Math.min(100, dae.rate * market_day_surplus_mult);
  const tradeHover = `Every dae, traders will come in and replenish stock toward the target, or remove excessive stock and move it toward the market target. A minimum of ${market_day_floor}% movement will be done, but otherwise, ${market_day_base_rate}% of the gap between the target and the current stock will be adjusted. Excess stock will be removed ${market_day_surplus_mult}x as fast. Every rented caravan increases this by ${rental_rate}%, and if it exceeds 100%, then there will be a midday trade too.`;
  const rentBlocker = !is_steward_role
    ? 'Only Crown officials can rent out caravans.'
    : dae.rent_blocker;
  const returnBlocker = !is_steward_role
    ? 'Only Crown officials can take back caravans.'
    : dae.returnable <= 0
      ? dae.rented > 0
        ? "A caravan rented today can't be taken back before dawn."
        : 'No caravans are rented.'
      : '';
  return (
    <div className="Parchment__Card Parchment__Sheet">
      <div className="Parchment__Header">Market Dae</div>
      <div style={{ color: INK, marginBottom: '4px' }}>
        Next market dae in <MinutesLeft seconds={dae.next_seconds} />.{' '}
        <span title={tradeHover} style={{ cursor: 'help' }}>
          Trade {dae.rate}%, excess {surplusRate}%
          {midday > 0 ? `, then ${midday}% more at midday` : ''}.
        </span>
        {dae.midday_rate > 0 &&
          ` A ${dae.midday_rate}% midday trade is due today.`}
      </div>
      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          alignItems: 'baseline',
          gap: '4px 12px',
          color: INK_SOFT,
        }}
      >
        <span>
          {dae.rented} caravan{dae.rented === 1 ? '' : 's'} rented, paying{' '}
          {formatMammon(dae.rented * rental_pay)}m at dawn.
        </span>
        <span style={{ display: 'flex', gap: '4px', marginLeft: 'auto' }}>
          <button
            type="button"
            disabled={!!rentBlocker}
            title={
              rentBlocker ||
              `${rental_pay}m at each dawn and +${rental_rate}% trade. It stays out until taken back, at least until dawn.`
            }
            onClick={() => act('rent_caravan')}
            style={compactButtonStyle({ disabled: !!rentBlocker })}
          >
            Rent out
          </button>
          <button
            type="button"
            disabled={!!returnBlocker}
            title={returnBlocker || undefined}
            onClick={() => act('return_rental')}
            style={compactButtonStyle({ disabled: !!returnBlocker })}
          >
            Take back
          </button>
        </span>
      </div>
    </div>
  );
};

const stripStyle: React.CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'center',
  gap: '8px',
  fontSize: FONT_BODY,
  color: INK_SOFT,
};

const stripCellStyle: React.CSSProperties = {
  display: 'inline-flex',
  alignItems: 'center',
  gap: '3px',
};

const stripValueStyle: React.CSSProperties = {
  color: INK,
  fontWeight: 'bold',
};

type TradeMode = 'buy' | 'sell';

const TRADE_PRESETS = [1, 5, 10, 25];

const segmentAt = (segments: MarketSegment[], stock: number) => {
  let found = segments[0];
  for (const seg of segments) {
    if (seg.from <= stock) {
      found = seg;
    }
  }
  return found;
};

const quoteTrade = (row: MarketRow, mode: TradeMode, units: number) => {
  const segments = row.segments || [];
  const dir = mode === 'buy' ? -1 : 1;
  let total = 0;
  let first = 0;
  let last = 0;
  if (!segments.length) {
    return { total, first, last, label: row.market_label };
  }
  for (let i = 1; i <= units; i++) {
    const seg = segmentAt(segments, row.market_stock + dir * i);
    last = mode === 'buy' ? seg.price : seg.bid;
    if (i === 1) {
      first = last;
    }
    total += last;
  }
  return {
    total: Math.round(total * 100) / 100,
    first,
    last,
    label: segmentAt(segments, row.market_stock + dir * units).label,
  };
};

const tradePanelStyle: React.CSSProperties = {
  display: 'flex',
  flexWrap: 'wrap',
  alignItems: 'center',
  gap: '6px 10px',
  marginTop: '6px',
  padding: '6px 8px',
  border: '1px solid var(--p-button-edge)',
  background: 'var(--pm-sheet)',
  fontSize: FONT_BODY,
  color: INK_SOFT,
};

const TradePanel = (props: {
  row: MarketRow;
  mode: TradeMode;
  onClose: () => void;
}) => {
  const { act, data } = useBackend<Data>();
  const { row, mode, onClose } = props;
  const [text, setText] = useState('1');
  const buying = mode === 'buy';
  const color = buying ? SEAL_BLUE : SEAL_GREEN;

  const stockMax = Math.min(
    buying ? row.market_left : row.stock,
    data.trade_max_bulk_units,
  );
  let max = stockMax;
  if (buying) {
    while (max > 0 && quoteTrade(row, mode, max).total > data.treasury) {
      max--;
    }
  }
  const wanted = Math.max(0, parseInt(text, 10) || 0);
  const units = Math.min(wanted, stockMax);
  const quote = quoteTrade(row, mode, units);
  const tooDear = buying && quote.total > data.treasury;
  const blocked = units <= 0 || tooDear;

  const confirm = () => {
    if (blocked) return;
    act(buying ? 'buy_from_market' : 'sell_to_market', {
      good_id: row.good_id,
      quantity: units,
    });
    onClose();
  };

  return (
    <div style={tradePanelStyle}>
      <span style={{ color, fontWeight: 'bold' }}>
        {buying ? 'Buy from Market' : 'Sell to Market'}
      </span>
      <span style={stripCellStyle}>
        <button
          type="button"
          style={compactButtonStyle({ disabled: units <= 1 })}
          disabled={units <= 1}
          onClick={() => setText(String(units - 1))}
        >
          -
        </button>
        <input
          type="number"
          autoFocus
          min={1}
          max={stockMax}
          step={1}
          value={text}
          onChange={(e) => setText(e.target.value)}
          onFocus={(e) => e.currentTarget.select()}
          onKeyDown={(e) => {
            if (e.key === 'Enter') {
              confirm();
            } else if (e.key === 'Escape') {
              onClose();
            }
          }}
          style={{ ...inkInputStyle, width: 56, textAlign: 'right' }}
        />
        <button
          type="button"
          style={compactButtonStyle({ disabled: units >= stockMax })}
          disabled={units >= stockMax}
          onClick={() => setText(String(units + 1))}
        >
          +
        </button>
      </span>
      <span style={stripCellStyle}>
        {TRADE_PRESETS.filter((n) => n < max).map((n) => (
          <button
            key={n}
            type="button"
            style={compactButtonStyle()}
            onClick={() => setText(String(n))}
          >
            {n}
          </button>
        ))}
        <button
          type="button"
          style={compactButtonStyle({ disabled: max <= 0 })}
          disabled={max <= 0}
          onClick={() => setText(String(max))}
          title={
            buying
              ? 'The most the market has left and the Treasury can pay for.'
              : 'All the royal stock.'
          }
        >
          Max {max}
        </button>
      </span>
      <span style={stripCellStyle}>
        {buying ? 'Cost:' : 'Revenue:'}{' '}
        <span style={{ ...stripValueStyle, color: tooDear ? SEAL_RED : INK }}>
          {formatMammon(quote.total)}m
        </span>
      </span>
      <span style={stripCellStyle}>
        Each:{' '}
        <span style={stripValueStyle}>
          {formatMammon(quote.first)}m
          {quote.last !== quote.first && ` to ${formatMammon(quote.last)}m`}
        </span>
      </span>
      <span style={stripCellStyle}>
        Average:{' '}
        <span style={stripValueStyle}>
          {formatMammon(
            units > 0 ? Math.round((quote.total / units) * 100) / 100 : 0,
          )}
          m
        </span>
      </span>
      <div style={{ flex: '1 0 100%', height: 0 }} />
      <span style={stripCellStyle}>
        Market after: <MarketBand label={quote.label} />
      </span>
      <span style={stripCellStyle}>
        Treasury after:{' '}
        <span style={{ ...stripValueStyle, color: tooDear ? SEAL_RED : INK }}>
          {formatMammon(
            buying ? data.treasury - quote.total : data.treasury + quote.total,
          )}
          m
        </span>
      </span>
      <span style={{ display: 'flex', gap: '4px', marginLeft: 'auto' }}>
        <button
          type="button"
          style={inkButtonStyle({ color, disabled: blocked })}
          disabled={blocked}
          onClick={confirm}
          title={tooDear ? "The Treasury can't afford this." : undefined}
        >
          {buying ? 'Buy' : 'Sell'} {units}
        </button>
        <button type="button" style={inkButtonStyle()} onClick={onClose}>
          Cancel
        </button>
      </span>
    </div>
  );
};

const RoyalBuyPanel = (props: { row: MarketRow; onClose: () => void }) => {
  const { act, data } = useBackend<Data>();
  const { row, onClose } = props;
  const active = row.royal_buy_units > 0;
  const toStep = (n: number) => Math.round(n * 10) / 10;
  const [priceText, setPriceText] = useState(
    String(
      active
        ? row.royal_buy_price
        : toStep(row.market_sell + data.royal_buy_default_premium),
    ),
  );
  const [text, setText] = useState(String(row.royal_buy_units || 10));
  const units = Math.min(
    Math.max(0, parseInt(text, 10) || 0),
    data.royal_buy_max_units,
  );
  const price = Math.min(
    Math.max(row.market_sell, toStep(parseFloat(priceText) || 0)),
    toStep(row.market_sell * data.royal_buy_max_price_mult),
  );
  const premium = toStep(price - row.market_sell);
  const outbid = active && row.royal_buy_price < row.market_sell;
  const cost = Math.round(price * units * 100) / 100;
  const pctPrice = (pct: number) => toStep(row.market_sell * (1 + pct / 100));
  const onKey = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter' && units > 0) {
      send(units);
    } else if (e.key === 'Escape') {
      onClose();
    }
  };
  const tooDear = cost > data.treasury;

  const send = (amount: number) => {
    act('set_royal_buy', {
      good_id: row.good_id,
      units: amount,
      price,
    });
    onClose();
  };

  return (
    <div style={tradePanelStyle}>
      <span style={{ color: SEAL_AMBER, fontWeight: 'bold' }}>Royal Buy</span>
      <span style={stripCellStyle}>
        Price:
        <input
          type="number"
          autoFocus
          min={row.market_sell}
          step={0.1}
          value={priceText}
          onChange={(e) => setPriceText(e.target.value)}
          onBlur={() => setPriceText(String(price))}
          onFocus={(e) => e.currentTarget.select()}
          onKeyDown={onKey}
          style={{ ...inkInputStyle, width: 64, textAlign: 'right' }}
          title={`What the Crown pays for each. It can't go below the market's ${formatMammon(row.market_sell)}m.`}
        />
        m
      </span>
      <span style={stripCellStyle}>
        {[0, ...data.royal_buy_percents].map((pct) => (
          <button
            key={pct}
            type="button"
            style={{
              ...choiceButtonStyle(pctPrice(pct) === price),
              marginRight: 0,
              padding: '1px 7px',
            }}
            onClick={() => setPriceText(String(pctPrice(pct)))}
            title={
              pct
                ? `Pay ${pct}% over what the market pays.`
                : 'Pay what the market pays.'
            }
          >
            {pct ? `+${pct}%` : 'Market'}
          </button>
        ))}
      </span>
      <span style={stripCellStyle}>
        Units:
        <input
          type="number"
          min={1}
          max={data.royal_buy_max_units}
          step={1}
          value={text}
          onChange={(e) => setText(e.target.value)}
          onFocus={(e) => e.currentTarget.select()}
          onKeyDown={onKey}
          style={{ ...inkInputStyle, width: 56, textAlign: 'right' }}
        />
      </span>
      <span style={stripCellStyle}>
        Over market:{' '}
        <span style={stripValueStyle}>+{formatMammon(premium)}m</span>
      </span>
      <div style={{ flex: '1 0 100%', height: 0 }} />
      <span
        style={stripCellStyle}
        title="The price is fixed. If the market comes to pay more, sales go to the market until it drops again. Goods bought go straight into the royal stockpile and are paid for by the Treasury as they come in."
      >
        Cost at this price:{' '}
        <span style={{ ...stripValueStyle, color: tooDear ? SEAL_RED : INK }}>
          {formatMammon(cost)}m
        </span>
      </span>
      {active && (
        <span style={stripCellStyle}>
          Buying now:{' '}
          <span style={stripValueStyle}>
            {row.royal_buy_units} at {formatMammon(row.royal_buy_price)}m
            {outbid && ' (the market pays more)'}
          </span>
        </span>
      )}
      <span style={{ display: 'flex', gap: '4px', marginLeft: 'auto' }}>
        <button
          type="button"
          style={inkButtonStyle({ color: SEAL_AMBER, disabled: units <= 0 })}
          disabled={units <= 0}
          onClick={() => send(units)}
        >
          Buy {units}
        </button>
        {active && (
          <button
            type="button"
            style={inkButtonStyle({ color: SEAL_RED })}
            onClick={() => send(0)}
          >
            Stop Buying
          </button>
        )}
        <button type="button" style={inkButtonStyle()} onClick={onClose}>
          Cancel
        </button>
      </span>
    </div>
  );
};

const StockpileStrip = (props: { row: MarketRow }) => {
  const { row } = props;
  const [mode, setMode] = useState<TradeMode | 'royal' | null>(null);
  const cannotSell = !!row.never_supplied || row.stock <= 0;
  const cannotBuy = !!row.never_supplied || !!row.sold_out;
  const cannotRoyalBuy = !!row.never_bought;
  const openMode =
    (mode === 'buy' && cannotBuy) ||
    (mode === 'sell' && cannotSell) ||
    (mode === 'royal' && cannotRoyalBuy)
      ? null
      : mode;

  const sellToMarket = () => setMode(openMode === 'sell' ? null : 'sell');
  const buyFromMarket = () => setMode(openMode === 'buy' ? null : 'buy');

  return (
    <>
      <div style={stripStyle}>
        <span style={stripCellStyle}>
          Market: <MarketBand label={row.market_label} />
          <span style={stripValueStyle}>
            {row.market_stock}/{row.market_target}
          </span>
        </span>
        <span style={stripCellStyle}>
          Buy:{' '}
          <span style={stripValueStyle}>{formatMammon(row.market_buy)}m</span>
        </span>
        <span style={stripCellStyle}>
          Sell:{' '}
          <span style={stripValueStyle}>{formatMammon(row.market_sell)}m</span>
        </span>
        <DawnForecast row={row} />
        <button
          type="button"
          style={inkButtonStyle({ color: SEAL_GREEN, disabled: cannotSell })}
          disabled={cannotSell}
          onClick={sellToMarket}
          title={
            row.never_supplied
              ? 'The market is closed.'
              : `Sell royal stock to the market. The first sells for ${formatMammon(row.market_sell)}m.`
          }
        >
          Sell to Market
        </button>
        <button
          type="button"
          style={inkButtonStyle({ color: SEAL_BLUE, disabled: cannotBuy })}
          disabled={cannotBuy}
          onClick={buyFromMarket}
          title={
            row.never_supplied
              ? 'The market is closed.'
              : row.sold_out
                ? 'The market is out of stock.'
                : `Buy from the market into royal stock, paid by the Treasury. The first costs ${formatMammon(row.market_buy)}m.`
          }
        >
          Buy from Market
        </button>
        <button
          type="button"
          style={inkButtonStyle({
            color: SEAL_AMBER,
            disabled: cannotRoyalBuy,
          })}
          disabled={cannotRoyalBuy}
          onClick={() => setMode(openMode === 'royal' ? null : 'royal')}
          title={
            cannotRoyalBuy
              ? 'The stockpile does not take this.'
              : row.royal_buy_units > 0
                ? row.royal_buy_price < row.market_sell
                  ? `The royal stockpile wants ${row.royal_buy_units} more at ${formatMammon(row.royal_buy_price)}m, but the market pays more. Sales go to the market.`
                  : `The royal stockpile is buying ${row.royal_buy_units} more at ${formatMammon(row.royal_buy_price)}m.`
                : 'Outbid the market for goods sold at the stockpile. They go straight into the royal stockpile.'
          }
        >
          Royal Buy{row.royal_buy_units > 0 && ` (${row.royal_buy_units})`}
        </button>
      </div>
      {openMode === 'royal' && (
        <RoyalBuyPanel row={row} onClose={() => setMode(null)} />
      )}
      {openMode && openMode !== 'royal' && (
        <TradePanel
          key={openMode}
          row={row}
          mode={openMode}
          onClose={() => setMode(null)}
        />
      )}
    </>
  );
};
