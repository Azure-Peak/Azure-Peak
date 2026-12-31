import {
  type CSSProperties,
  useCallback,
  useEffect,
  useMemo,
  useState,
} from 'react';
import { Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import type { ItemStatCardData } from './common/ItemStatCard';
import {
  INK,
  INK_SOFT,
  rulerStyle,
  SERIF,
  titleStyle,
} from './common/parchment';
import { RecipeBookEntry, type RecipeEntryData } from './RecipeBookEntry';
import { RecipeBookSidebar } from './RecipeBookSidebar';

const ROMAN = [
  '',
  'I',
  'II',
  'III',
  'IV',
  'V',
  'VI',
  'VII',
  'VIII',
  'IX',
  'X',
  'XI',
  'XII',
  'XIII',
  'XIV',
  'XV',
  'XVI',
  'XVII',
  'XVIII',
  'XIX',
  'XX',
];

const chapterRowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'baseline',
  gap: '14px',
  width: '100%',
  textAlign: 'left',
  background: 'var(--p-toc-face, transparent)',
  border: 'none',
  padding: '8px 12px',
  fontFamily: SERIF,
  fontSize: '17px',
  color: INK,
  cursor: 'pointer',
  whiteSpace: 'normal',
  lineHeight: 1.35,
};

const chapterNumeralStyle: CSSProperties = {
  color: INK_SOFT,
  minWidth: '48px',
  textAlign: 'right',
  flexShrink: 0,
};

type BookEntry = {
  wiki_name: string;
  path: string;
  section: string;
};

type RecipeEntry = {
  name: string;
  path: string;
  category: string;
};

export type RecipeBookData = {
  books: BookEntry[];
  book_recipes: Record<string, RecipeEntry[]>;
  page: 'library' | 'book';
  current_book: string | null;
  current_book_title: string;
  current_recipe: string | null;
  recipe_detail_html: string;
  recipe_entry_data?: RecipeEntryData | null;
  recipe_stat_card?: ItemStatCardData | null;
  initial_category?: string;
};

export const RecipeBook = () => {
  const { data } = useBackend<RecipeBookData>();

  return (
    <Window
      width={1150}
      height={810}
      theme="parchment"
      title={
        data.page === 'book' && data.current_book_title
          ? `Encyclopedia - ${data.current_book_title}`
          : 'Encyclopedia'
      }
    >
      <Window.Content>
        {data.page === 'book' && data.current_book ? (
          <BookPage />
        ) : (
          <LibraryPage />
        )}
      </Window.Content>
    </Window>
  );
};

const LibraryShelf = (props: { title: string; books: BookEntry[] }) => {
  const { act } = useBackend();
  const { title, books } = props;
  if (!books.length) {
    return null;
  }
  return (
    <div className="Parchment__Sheet" style={{ marginBottom: '14px' }}>
      <div className="Parchment__Header">{title}</div>
      <div className="Parchment__Books">
        {books.map((book, idx) => (
          <button
            key={book.path}
            type="button"
            className={classes([
              'toc-link',
              Math.floor(idx / 2) % 2 === 0 && 'Parchment__Row--odd',
            ])}
            style={chapterRowStyle}
            onClick={() => act('open_book', { path: book.path })}
          >
            <span style={chapterNumeralStyle}>{ROMAN[idx + 1]}.</span>
            <span>{book.wiki_name}</span>
          </button>
        ))}
        {books.length % 2 === 1 && (
          <div
            className={classes([
              Math.floor(books.length / 2) % 2 === 0 && 'Parchment__Row--odd',
            ])}
          />
        )}
      </div>
    </div>
  );
};

const LibraryPage = () => {
  const { data } = useBackend<RecipeBookData>();
  const { books = [] } = data;

  const guides = useMemo(
    () => books.filter((b) => b.section === 'Guides'),
    [books],
  );
  const recipes = useMemo(
    () => books.filter((b) => b.section !== 'Guides'),
    [books],
  );

  return (
    <div
      className="Parchment Parchment--page Parchment__Library"
      style={{ fontFamily: SERIF }}
    >
      <div style={titleStyle}>Encyclop&aelig;dia Azurea</div>
      <hr style={{ ...rulerStyle, width: '100%' }} />
      <LibraryShelf title="Guides" books={guides} />
      <LibraryShelf title="Crafting Recipes" books={recipes} />
      <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--fox" />
    </div>
  );
};

const BookPage = () => {
  const { data, act } = useBackend<RecipeBookData>();
  const [category, setCategory] = useState(data.initial_category || 'All');

  useEffect(() => {
    setCategory(data.initial_category || 'All');
  }, [data.current_book, data.initial_category]);

  const recipes = data.current_book
    ? data.book_recipes[data.current_book] || []
    : [];

  const categories = useMemo(() => {
    const cats = new Set<string>();
    cats.add('All');
    for (const r of recipes) {
      if (r.category) {
        cats.add(r.category);
      }
    }
    const arr = Array.from(cats);
    const rank = (c: string) =>
      c === 'Instructions' ? -3 : c === 'Cuisines' ? -2 : c === 'All' ? -1 : 0;
    arr.sort((a, b) => {
      const diff = rank(a) - rank(b);
      if (diff !== 0) return diff;
      return a.localeCompare(b);
    });
    return arr;
  }, [recipes]);

  const onSelectRecipe = useCallback(
    (path: string) => act('view_recipe', { path }),
    [act],
  );
  const onBack = useCallback(() => act('back_to_library'), [act]);

  return (
    <Stack fill className="Parchment">
      <Stack.Item basis="32%">
        <RecipeBookSidebar
          recipes={recipes}
          categories={categories}
          category={category}
          selectedRecipe={data.current_recipe}
          onCategoryChange={setCategory}
          onSelectRecipe={onSelectRecipe}
          onBack={onBack}
        />
      </Stack.Item>
      <Stack.Item grow basis={0}>
        <RecipeBookEntry
          html={data.recipe_detail_html}
          entryData={data.recipe_entry_data}
          statCard={data.recipe_stat_card}
        />
      </Stack.Item>
    </Stack>
  );
};
