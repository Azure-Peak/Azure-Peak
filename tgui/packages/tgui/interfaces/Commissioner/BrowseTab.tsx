import { useEffect, useMemo, useState } from 'react';
import { Input } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import {
  FONT_BODY,
  INK,
  INK_SOFT,
  inkButtonStyle,
  SEAL_AMBER,
  SERIF,
  tocLinkStyle,
} from '../common/parchment';
import { recipeEmptyStyle } from '../common/RecipeRail';
import type { ActFn, CommissionerData } from './types';

const ALL = '__all__';
const PAGE_SIZE = 40;

const DEFAULT_GROUP_ORDER = [
  'Armor',
  'Weapons',
  'Tools',
  'Valuables',
  'Decoration',
  'Engineering',
  'Other',
];

const groupFor = (category: string, order: string[]): string => {
  const paren = category.indexOf(' (');
  if (paren === -1) {
    return order.includes(category) ? category : 'Other';
  }
  const head = category.slice(0, paren);
  return order.includes(head) ? head : 'Other';
};

const starsIf = (text: string, canRead: boolean) =>
  canRead ? text : text.replace(/[A-Za-z0-9]/g, '*');

const RailRow = (props: {
  label: string;
  odd: boolean;
  active?: boolean;
  indent?: boolean;
  onClick: () => void;
}) => (
  <button
    type="button"
    className={classes(['toc-link', props.odd && 'Parchment__Row--odd'])}
    style={{
      ...tocLinkStyle(!!props.active),
      fontSize: FONT_BODY,
      lineHeight: '17px',
      padding: props.indent ? '3px 12px 3px 24px' : '4px 12px',
    }}
    onClick={props.onClick}
  >
    {props.label}
  </button>
);

export const BrowseTab = (props: {
  data: CommissionerData;
  act: ActFn;
  canRead: boolean;
}) => {
  const { data, act, canRead } = props;
  const [category, setCategory] = useState<string>(ALL);
  const [ingot, setIngot] = useState<string>(ALL);
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(0);
  const [openGroups, setOpenGroups] = useState<Record<string, boolean>>({});

  const groupOrder =
    data.group_order && data.group_order.length > 0
      ? data.group_order
      : DEFAULT_GROUP_ORDER;

  const grouped = useMemo(() => {
    const byGroup: Record<string, string[]> = {};
    for (const cat of data.categories) {
      const g = groupFor(cat, groupOrder);
      if (!byGroup[g]) byGroup[g] = [];
      byGroup[g].push(cat);
    }
    for (const g of Object.keys(byGroup)) byGroup[g].sort();
    return byGroup;
  }, [data.categories, groupOrder]);

  const activeGroup = category === ALL ? null : groupFor(category, groupOrder);

  useEffect(() => {
    if (activeGroup && !openGroups[activeGroup]) {
      setOpenGroups((prev) => ({ ...prev, [activeGroup]: true }));
    }
  }, [activeGroup, openGroups]);

  const toggleGroup = (g: string) => {
    setOpenGroups((prev) => ({ ...prev, [g]: !prev[g] }));
  };

  const filtered = useMemo(() => {
    const needle = search.toLowerCase();
    return data.catalog.filter((entry) => {
      if (category !== ALL && entry.category !== category) return false;
      if (ingot !== ALL && entry.ingot !== ingot) return false;
      if (needle && !entry.name.toLowerCase().includes(needle)) return false;
      return true;
    });
  }, [data.catalog, category, ingot, search]);

  useEffect(() => {
    setPage(0);
  }, [category, ingot, search]);

  const manifestQty: Record<string, number> = useMemo(() => {
    const m: Record<string, number> = {};
    for (const line of data.manifest) m[line.ref] = line.qty;
    return m;
  }, [data.manifest]);

  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
  const safePage = Math.min(page, totalPages - 1);
  const start = safePage * PAGE_SIZE;
  const displayed = filtered.slice(start, start + PAGE_SIZE);

  let railIndex = 0;

  return (
    <div style={{ flex: '1 0 auto', display: 'flex', gap: '10px' }}>
      <div className="Parchment__Rail">
        <div className="Parchment__Sheet" style={{ flexShrink: 0 }}>
          <div className="Parchment__Header">Category</div>
          <RailRow
            label={`All (${data.catalog.length})`}
            odd={railIndex++ % 2 === 0}
            active={category === ALL}
            onClick={() => setCategory(ALL)}
          />
          {groupOrder.map((g) => {
            const cats = grouped[g];
            if (!cats || cats.length === 0) return null;
            const expanded = !!openGroups[g];
            return (
              <div key={g}>
                <RailRow
                  label={`${expanded ? '▾' : '▸'} ${g}`}
                  odd={railIndex++ % 2 === 0}
                  onClick={() => toggleGroup(g)}
                />
                {expanded &&
                  cats.map((cat) => (
                    <RailRow
                      key={cat}
                      label={
                        cat.includes(' (')
                          ? cat.slice(cat.indexOf('(') + 1, -1)
                          : cat
                      }
                      odd={railIndex++ % 2 === 0}
                      active={category === cat}
                      indent
                      onClick={() => setCategory(cat)}
                    />
                  ))}
              </div>
            );
          })}
        </div>

        {data.ingots.length > 0 && (
          <div
            className="Parchment__Sheet"
            style={{ flexShrink: 0, marginTop: '10px' }}
          >
            <div className="Parchment__Header">Material</div>
            <RailRow
              label="Any"
              odd
              active={ingot === ALL}
              onClick={() => setIngot(ALL)}
            />
            {data.ingots.map((ing, index) => (
              <RailRow
                key={ing}
                label={ing}
                odd={index % 2 === 1}
                active={ingot === ing}
                onClick={() => setIngot(ing)}
              />
            ))}
          </div>
        )}
        <div
          className="Parchment__Figure Parchment__Figure--tailor"
          style={{ flex: '0 0 230px', margin: '14px 0 0' }}
        />
      </div>

      <div
        className="Parchment__Sheet"
        style={{ flex: 1, minWidth: 0, alignSelf: 'flex-start' }}
      >
        <div
          className="Parchment__Header"
          style={{
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
            fontWeight: 'normal',
          }}
        >
          <span
            style={{
              fontFamily: SERIF,
              fontSize: FONT_BODY,
              color: INK_SOFT,
            }}
          >
            Search:
          </span>
          <Input
            value={search}
            onChange={setSearch}
            placeholder="Filter by name..."
            width="100%"
          />
          <button
            type="button"
            style={{
              ...inkButtonStyle(),
              visibility: search ? 'visible' : 'hidden',
            }}
            onClick={() => setSearch('')}
          >
            Clear
          </button>
        </div>

        {displayed.length === 0 ? (
          <div style={recipeEmptyStyle}>
            {data.catalog.length === 0
              ? 'No recipes available.'
              : 'No recipes match the filter.'}
          </div>
        ) : (
          <>
            <div
              className="Parchment__Columns Parchment__Rows"
              style={{ columnCount: 2 }}
            >
              {displayed.map((entry) => {
                const inManifest = manifestQty[entry.ref] || 0;
                return (
                  <div
                    key={entry.ref}
                    style={{
                      display: 'flex',
                      alignItems: 'center',
                      gap: '8px',
                      padding: '4px 12px',
                      fontFamily: SERIF,
                    }}
                  >
                    <div style={{ flex: 1, minWidth: 0 }}>
                      <div
                        style={{
                          fontSize: FONT_BODY,
                          color: INK,
                          overflow: 'hidden',
                          textOverflow: 'ellipsis',
                        }}
                      >
                        {!!entry.has_stats && canRead ? (
                          <span
                            style={{
                              cursor: 'pointer',
                              textDecoration: 'underline dotted',
                              textUnderlineOffset: '3px',
                            }}
                            title={`${entry.name} - click to view properties`}
                            onClick={() => act('preview', { ref: entry.ref })}
                          >
                            {entry.name}
                          </span>
                        ) : (
                          starsIf(entry.name, canRead)
                        )}
                      </div>
                      {category === ALL && (
                        <div
                          style={{
                            fontSize: FONT_BODY,
                            color: INK_SOFT,
                          }}
                        >
                          {entry.category}
                        </div>
                      )}
                    </div>
                    <div
                      style={{
                        flex: '0 0 auto',
                        textAlign: 'right',
                        fontSize: FONT_BODY,
                        color: SEAL_AMBER,
                        fontWeight: 'bold',
                      }}
                    >
                      {entry.price}m
                    </div>
                    {inManifest > 0 && (
                      <div
                        style={{
                          flex: '0 0 auto',
                          fontSize: FONT_BODY,
                          color: INK_SOFT,
                        }}
                      >
                        x{inManifest}
                      </div>
                    )}
                    <button
                      type="button"
                      style={inkButtonStyle()}
                      onClick={() =>
                        act('manifest_inc', { ref: entry.ref, delta: 1 })
                      }
                    >
                      +
                    </button>
                  </div>
                );
              })}
            </div>
            {totalPages > 1 && (
              <div
                className="Parchment__Header"
                style={{
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                  gap: '8px',
                  borderBottomWidth: 0,
                  fontWeight: 'normal',
                  fontFamily: SERIF,
                  fontSize: FONT_BODY,
                  color: INK_SOFT,
                }}
              >
                <button
                  type="button"
                  style={inkButtonStyle({ disabled: safePage <= 0 })}
                  disabled={safePage <= 0}
                  onClick={() => setPage(safePage - 1)}
                >
                  Prev
                </button>
                <span>
                  Page {safePage + 1} of {totalPages} ({filtered.length} wares)
                </span>
                <button
                  type="button"
                  style={inkButtonStyle({
                    disabled: safePage >= totalPages - 1,
                  })}
                  disabled={safePage >= totalPages - 1}
                  onClick={() => setPage(safePage + 1)}
                >
                  Next
                </button>
              </div>
            )}
          </>
        )}
      </div>
    </div>
  );
};
