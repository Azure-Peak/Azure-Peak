import { type CSSProperties, useState } from 'react';
import { DmIcon, Tooltip } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  FONT_BODY,
  FONT_SMALL,
  glyphButtonStyle,
  INK,
  INK_FAINT,
  INK_SOFT,
  inkButtonStyle,
  pageStyle,
  SEAL_AMBER,
  SEAL_GREEN,
  SERIF,
  tocLinkStyle,
} from './common/parchment';
import { recipeEmptyStyle } from './common/RecipeRail';

type Recipe = {
  name: string;
  path: string;
  catalyst: string;
  input_text: string;
  output_text: string;
  materia_reqs: Record<string, string>;
  craftingdifficulty: string;
};

type Craftability = [string, number][];

type ActFn = (action: string, params?: Record<string, unknown>) => void;

type Data = {
  showonlycraftable: number;
  craftability: Record<string, number>;
  catalysts: Record<string, string>;
  transmutation_recipes: Record<string, Recipe>;
  selectedcatalyst: string;
};

const isCraftable = (craftability: Craftability, name: string): boolean =>
  craftability.some((entry) => entry[0] === name && entry[1] === 1);

const labelStyle: CSSProperties = {
  flex: '0 0 105px',
  color: SEAL_AMBER,
  fontWeight: 500,
};

const detailRowStyle: CSSProperties = {
  display: 'flex',
  padding: '3px 0',
  fontSize: FONT_BODY,
  lineHeight: 1.4,
};

const RecipeDetail = (props: { label: string; children: React.ReactNode }) => (
  <div style={detailRowStyle}>
    <div style={labelStyle}>{props.label}</div>
    <div style={{ flex: 1, color: INK }}>{props.children}</div>
  </div>
);

const CRAFT_AMOUNTS: { label: string; params: Record<string, unknown> }[] = [
  { label: '1x', params: {} },
  { label: '2x', params: { amount: 2 } },
  { label: '3x', params: { amount: 3 } },
  { label: '5x', params: { amount: 5 } },
  { label: '∞', params: { auto: true } },
];

const TransRecipe = (props: {
  recipe: Recipe;
  craftable: boolean;
  act: ActFn;
}) => {
  const { recipe, craftable, act } = props;
  const [open, setOpen] = useState(false);
  const opacity = craftable ? 1 : 0.55;

  const craft = (extra: Record<string, unknown>) =>
    act('craft', { item: recipe.path, ...extra });

  return (
    <div>
      <div
        style={{
          opacity,
          display: 'flex',
          alignItems: 'center',
          gap: '8px',
          padding: '5px 12px',
        }}
      >
        <button
          type="button"
          style={{
            ...glyphButtonStyle(craftable ? SEAL_GREEN : INK_FAINT),
            ...(craftable && { borderColor: SEAL_GREEN }),
          }}
          title="Craft one"
          onClick={() => craft({})}
        >
          &#128296;
        </button>
        <button
          type="button"
          style={{
            flex: 1,
            textAlign: 'left',
            background: 'transparent',
            border: 'none',
            fontFamily: SERIF,
            fontSize: FONT_BODY,
            color: INK,
            cursor: 'pointer',
            padding: '2px 0',
          }}
          onClick={() => setOpen(!open)}
        >
          <span style={{ color: INK_SOFT, marginRight: '6px' }}>
            {open ? '▼' : '▶'}
          </span>
          {recipe.name}
          {!craftable && (
            <span style={{ color: INK_FAINT, fontSize: FONT_SMALL }}>
              {' '}
              - missing materials
            </span>
          )}
        </button>
      </div>
      {open && (
        <div
          style={{
            opacity,
            padding: '2px 12px 8px',
          }}
        >
          <RecipeDetail label="Needs:">{recipe.input_text}</RecipeDetail>
          <RecipeDetail label="Makes:">{recipe.output_text}</RecipeDetail>
          <RecipeDetail label="Materia:">
            {recipe.materia_reqs &&
              Object.entries(recipe.materia_reqs).map((m) => (
                <Tooltip key={m[0]} content={m[1]}>
                  {m[0]}
                </Tooltip>
              ))}
          </RecipeDetail>
          <RecipeDetail label="Skill required:">
            {recipe.craftingdifficulty}
          </RecipeDetail>
          <div
            style={{
              display: 'flex',
              gap: '5px',
              marginTop: '6px',
              flexWrap: 'wrap',
            }}
          >
            {CRAFT_AMOUNTS.map((amt) => (
              <button
                key={amt.label}
                type="button"
                style={inkButtonStyle()}
                onClick={() => craft(amt.params)}
              >
                {amt.label}
              </button>
            ))}
          </div>
        </div>
      )}
    </div>
  );
};

export const TransCraft = () => {
  const { act, data } = useBackend<Data>();
  const craftability: Craftability | null = data.craftability
    ? Object.entries(data.craftability)
    : null;
  const selectedCatalyst: string = data.selectedcatalyst;
  const recipes = Object.entries(data.transmutation_recipes || {}).filter(
    (entry) => entry[1].catalyst === selectedCatalyst,
  );

  return (
    <Window width={600} height={760} theme="parchment" title="Transmutation">
      <Window.Content>
        <div
          className="Parchment"
          style={{
            ...pageStyle,
            height: '100%',
            padding: '8px 12px',
            display: 'flex',
            gap: '10px',
          }}
        >
          <div className="Parchment__Rail">
            <div className="Parchment__Sheet Parchment__Scroll">
              {Object.entries(data.catalysts || {}).map(
                ([name, iconState], index) => (
                  <button
                    type="button"
                    key={name}
                    className={classes([
                      'toc-link',
                      index % 2 === 0 && 'Parchment__Row--odd',
                    ])}
                    style={{
                      ...tocLinkStyle(name === selectedCatalyst),
                      display: 'flex',
                      alignItems: 'center',
                      gap: '8px',
                      fontSize: FONT_BODY,
                      padding: '4px 10px',
                    }}
                    onClick={() => act('setcatalyst', { catalyst: name })}
                  >
                    <DmIcon
                      icon="icons/roguetown/items/magic_resources.dmi"
                      icon_state={iconState}
                      width="32px"
                      height="32px"
                      style={{ flexShrink: 0 }}
                    />
                    {name}
                  </button>
                ),
              )}
            </div>
            <div className="Parchment__Figure Parchment__Figure--druggist" />
          </div>
          <div
            key={selectedCatalyst}
            className="Parchment__Sheet"
            style={{ flex: 1, minWidth: 0, overflowY: 'auto' }}
          >
            {!data.transmutation_recipes || !selectedCatalyst ? (
              <div style={recipeEmptyStyle}>
                Select a catalyst to view recipes.
              </div>
            ) : (
              <div className="Parchment__Rows">
                {recipes.map(([path, recipe]) => (
                  <TransRecipe
                    key={path}
                    recipe={recipe}
                    craftable={
                      craftability == null
                        ? true
                        : isCraftable(craftability, recipe.name)
                    }
                    act={act}
                  />
                ))}
              </div>
            )}
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
