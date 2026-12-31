import {
  type CSSProperties,
  memo,
  type ReactNode,
  useMemo,
  useState,
} from 'react';
import { Box, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { IncrementalList } from './common/IncrementalList';
import {
  FONT_TITLE,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  SERIF,
  TITLE,
  tocLinkStyle,
} from './common/parchment';

type RecipeEntry = {
  name: string;
  path: string;
  category: string;
};

type Props = {
  recipes: RecipeEntry[];
  categories: string[];
  category: string;
  selectedRecipe: string | null;
  onCategoryChange: (value: string) => void;
  onSelectRecipe: (path: string) => void;
  onBack: () => void;
};

const rowStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  lineHeight: '18px',
  padding: '4px 12px',
});

const SidebarList = (props: {
  title: string;
  fill?: boolean;
  children: ReactNode;
}) => (
  <div
    className={classes([
      'Parchment__Sheet',
      'Parchment__Sheet--list',
      props.fill && 'Parchment__Sheet--fill',
    ])}
  >
    <div
      className="Parchment__Header"
      style={{ color: TITLE, fontFamily: SERIF, fontSize: FONT_TITLE }}
    >
      {props.title}
    </div>
    <div className="Parchment__Scroll">{props.children}</div>
  </div>
);

const SidebarEntry = memo(
  (props: {
    recipe: RecipeEntry;
    active: boolean;
    odd: boolean;
    onSelect: (path: string) => void;
  }) => (
    <button
      type="button"
      className={classes(['toc-link', props.odd && 'Parchment__Row--odd'])}
      style={rowStyle(props.active)}
      onClick={() => props.onSelect(props.recipe.path)}
    >
      {props.recipe.name}
    </button>
  ),
);

export const RecipeBookSidebar = memo((props: Props) => {
  const {
    recipes,
    categories,
    category,
    selectedRecipe,
    onCategoryChange,
    onSelectRecipe,
    onBack,
  } = props;

  const [search, setSearch] = useState('');

  const filtered = useMemo(() => {
    const query = search.toLowerCase();
    const seen = new Set<string>();
    return recipes.filter((r) => {
      const matchCat = category === 'All' || r.category === category;
      const matchSearch = !query || r.name?.toLowerCase().includes(query);
      if (!matchCat || !matchSearch) return false;
      if (category === 'All') {
        if (seen.has(r.path)) return false;
        seen.add(r.path);
      }
      return true;
    });
  }, [recipes, search, category]);

  const hasCategories = categories.length > 1;

  return (
    <Stack fill>
      {hasCategories && (
        <Stack.Item style={{ flexShrink: 0, minWidth: '140px', width: '140px' }}>
          <Stack vertical fill>
            <Stack.Item grow basis={0} style={{ overflow: 'hidden' }}>
              <SidebarList title="Filter">
                {categories.map((cat, index) => {
                  const active = category === cat;
                  return (
                    <button
                      key={cat}
                      type="button"
                      className={classes([
                        'toc-link',
                        index % 2 === 0 && 'Parchment__Row--odd',
                      ])}
                      style={rowStyle(active)}
                      onClick={() => onCategoryChange(cat)}
                    >
                      {cat}
                    </button>
                  );
                })}
              </SidebarList>
            </Stack.Item>
            <Stack.Item
              style={{ flexShrink: 0, marginTop: '6px', marginBottom: '6px' }}
            >
              <button
                type="button"
                style={{
                  ...inkButtonStyle(),
                  width: '100%',
                  textAlign: 'center',
                }}
                onClick={onBack}
              >
                &larr; Library
              </button>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      )}
      <Stack.Item grow basis={0}>
        <Stack vertical fill>
          <Stack.Item grow basis={0} style={{ overflow: 'hidden' }}>
            <SidebarList title="Entries" fill>
              {filtered.length === 0 ? (
                <Box textAlign="center" style={{ color: INK_SOFT }}>
                  No matching entries found.
                </Box>
              ) : (
                <IncrementalList key={category}>
                  {filtered.map((recipe, index) => (
                    <SidebarEntry
                      key={recipe.path}
                      recipe={recipe}
                      active={selectedRecipe === recipe.path}
                      odd={index % 2 === 0}
                      onSelect={onSelectRecipe}
                    />
                  ))}
                </IncrementalList>
              )}
            </SidebarList>
          </Stack.Item>
          <Stack.Item
            style={{ flexShrink: 0, marginTop: '6px', marginBottom: '6px' }}
          >
            <input
              type="text"
              placeholder="Search..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              style={{
                ...inkInputStyle,
                width: '100%',
                boxSizing: 'border-box',
                padding: '6px 8px',
              }}
            />
          </Stack.Item>
          {!hasCategories && (
            <Stack.Item
              style={{ flexShrink: 0, marginTop: '6px', marginBottom: '6px' }}
            >
              <button
                type="button"
                style={{
                  ...inkButtonStyle(),
                  width: '100%',
                  textAlign: 'center',
                }}
                onClick={onBack}
              >
                &larr; Back to Library
              </button>
            </Stack.Item>
          )}
        </Stack>
      </Stack.Item>
    </Stack>
  );
});
