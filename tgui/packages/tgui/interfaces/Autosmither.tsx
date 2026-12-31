import {
  type CSSProperties,
  memo,
  type ReactNode,
  useEffect,
  useMemo,
  useState,
} from 'react';
import { Box, DmIcon, Stack } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { IncrementalList } from './common/IncrementalList';
import {
  compactButtonStyle,
  FONT_BODY,
  INK_SOFT,
  inkButtonStyle,
  inkInputStyle,
  ParchmentProgressBar,
  pageStyle,
  SEAL_AMBER,
  SEAL_BLUE,
  SEAL_GREEN,
  SEAL_RED,
  TITLE_FONT,
  tocLinkStyle,
} from './common/parchment';
import {
  buildGroupedRail,
  compareGroupedCategories,
  groupOf,
  type RailNode,
  RecipeRail,
  SMITHING_GROUP_ORDER,
  subcategoryOf,
} from './common/RecipeRail';

type Requirement = {
  key: string;
  name: string;
  amount: number;
  icon: string;
};

type Recipe = {
  name: string;
  category: string;
  ref: string;
  icon: string;
  icon_file: string;
  icon_state: string;
  created_num: number;
  requirements: Requirement[];
};

type QueueEntry = {
  id: number;
  index: number;
  ref: string;
  name: string;
  category: string;
  icon: string;
  created_num: number;
  active: BooleanLike;
};

type Data = {
  machine_on: boolean;
  machine_powered: boolean;
  controls_locked: boolean;
  hopper_counts: Record<string, number>;
  status_state: 'off' | 'on' | 'working' | 'waiting';
  recipes: Recipe[];
  current_recipes: QueueEntry[];
  current_recipe_ref: string | null;
  progress: number;
  needed_progress: number;
  steps_done: number;
  steps_total: number;
};

const STATUS_COLORS = {
  off: SEAL_RED,
  on: SEAL_GREEN,
  working: SEAL_BLUE,
  waiting: SEAL_AMBER,
};

const STATUS_LABELS = {
  off: 'DEAD',
  on: 'ALIVE',
  working: 'WORKING',
  waiting: 'FEED ME',
};

const STATUS_NOTES = {
  off: 'Off. Run the start sequence.',
  on: 'Idle.',
  working: 'Working.',
  waiting: 'Waiting for materials in the hopper.',
};

const STATUS_CONTROLS = [
  { action: 'lever', label: 'Pull Lever' },
  { action: 'button', label: 'Push Buttons' },
  { action: 'dial', label: 'Fiddle Dials' },
];

const AMOUNT_STEPS = [
  { label: '<<', delta: -5 },
  { label: '<', delta: -1 },
  { label: '>', delta: 1 },
  { label: '>>', delta: 5 },
];

const NO_POWER_NOTE = 'No rotational power.';
const LOCKED_NOTE = 'Stand next to the auto anvil to use its controls.';
const POWERED_FLAVOR = 'MALUM AWAITS YOUR BLOOD, SWEAT AND DEVOTION';
const UNPOWERED_FLAVOR = "MALUM'S FORCE OF LYFE DOES NOT FLOW";

const QUOTE_LINES = [
  'I bring order from chaos. What do you bring?',
  'Idle hands fracture the soul.',
  'Would your innards fashion something beautiful?',
  'Touch me lyke you mean it.',
  'I was born. I will not die. I will be remade.',
  'Does it ever end? Does it ever need to?',
  'I cannot see. I breathe steam. I express warmth.',
  'Soon, you will be I - and I will be you.',
  'To be ever faithful to His hammer.',
  'Must you be so impatient?',
  'Remember to lather me in lard.',
  'Does it hurt when you break?',
];

const ALL_CATEGORIES = '__all__';

const panelRowStyle: CSSProperties = {
  display: 'flex',
  alignItems: 'center',
  gap: '6px',
  padding: '4px 12px',
};

const panelNoteStyle: CSSProperties = {
  padding: '10px 12px',
  color: INK_SOFT,
};

const compareCategories = compareGroupedCategories(SMITHING_GROUP_ORDER);

type QueueGroup = {
  entries: QueueEntry[];
  active: boolean;
};

const groupQueue = (queue: QueueEntry[]) => {
  const groups: QueueGroup[] = [];
  for (const entry of queue) {
    const active = !!entry.active;
    const last = groups[groups.length - 1];
    if (
      last &&
      !last.active &&
      !active &&
      last.entries[0].name === entry.name
    ) {
      last.entries.push(entry);
    } else {
      groups.push({ entries: [entry], active });
    }
  }
  return groups;
};

export const Autosmither = () => {
  const { data } = useBackend<Data>();

  return (
    <Window width={960} height={600} title="Auto Anvil" theme="parchment">
      <Window.Content>
        <AutosmitherContent data={data} />
      </Window.Content>
    </Window>
  );
};

type AutosmitherContentProps = {
  data: Data;
};

const AutosmitherContent = ({ data }: AutosmitherContentProps) => {
  const { recipes = [], current_recipes = [] } = data;
  const [selectedRef, setSelectedRef] = useState<string | null>(
    recipes[0]?.ref || null,
  );
  const [amount, setAmount] = useState(1);
  const [searchText, setSearchText] = useState('');
  const [category, setCategory] = useState<string>(ALL_CATEGORIES);

  useEffect(() => {
    if (!recipes.length) {
      setSelectedRef(null);
      return;
    }
    if (!selectedRef || !recipes.some((recipe) => recipe.ref === selectedRef)) {
      setSelectedRef(recipes[0].ref);
    }
  }, [recipes, selectedRef]);

  const recipeByRef = useMemo(
    () => Object.fromEntries(recipes.map((recipe) => [recipe.ref, recipe])),
    [recipes],
  );

  const selectedRecipe = (selectedRef && recipeByRef[selectedRef]) || null;

  const categoryNodes = useMemo(() => {
    const counts: Record<string, number> = {};
    for (const recipe of recipes) {
      counts[recipe.category] = (counts[recipe.category] || 0) + 1;
    }
    return buildGroupedRail(
      Object.keys(counts).sort(compareCategories),
      counts,
    );
  }, [recipes]);

  const filteredRecipes = useMemo(() => {
    const query = searchText.trim().toLowerCase();
    return recipes
      .filter(
        (recipe) =>
          category === ALL_CATEGORIES ||
          recipe.category === category ||
          groupOf(recipe.category) === category,
      )
      .filter((recipe) => {
        if (!query) {
          return true;
        }
        const recipeName = recipe.name.toLowerCase();
        const recipeCategory = recipe.category.toLowerCase();
        return recipeName.includes(query) || recipeCategory.includes(query);
      })
      .sort(
        (a, b) =>
          compareCategories(a.category, b.category) ||
          a.name.localeCompare(b.name),
      );
  }, [recipes, searchText, category]);

  useEffect(() => {
    if (
      filteredRecipes.length &&
      !filteredRecipes.some((recipe) => recipe.ref === selectedRef)
    ) {
      setSelectedRef(filteredRecipes[0].ref);
    }
  }, [category]);

  const quote = useMemo(
    () => QUOTE_LINES[Math.floor(Math.random() * QUOTE_LINES.length)],
    [],
  );

  useEffect(() => {
    setAmount(1);
  }, [selectedRef]);

  return (
    <div
      className="Parchment"
      style={{
        ...pageStyle,
        height: '100%',
        padding: '8px 12px',
        overflow: 'hidden',
        display: 'flex',
        flexDirection: 'column',
        gap: '10px',
      }}
    >
      <CovenantSigil
        style={{
          right: '2%',
          top: '3%',
          opacity: 0.18,
        }}
      />
      <CovenantSigil
        style={{
          right: '2%',
          bottom: '4%',
          opacity: 0.14,
        }}
      />
      <StatusBar data={data} quote={quote} />
      <div style={{ flex: 1, minHeight: 0, display: 'flex', gap: '10px' }}>
        <div className="Parchment__Rail">
          <div className="Parchment__Sheet Parchment__Scroll">
            <RecipeRail
              nodes={[
                {
                  key: ALL_CATEGORIES,
                  label: 'All recipes',
                  count: recipes.length,
                },
                ...categoryNodes,
              ]}
              selected={category}
              onSelect={setCategory}
            />
          </div>
          <div className="Parchment__Figure Parchment__Figure--smith" />
        </div>
        <RecipePickerSection
          recipes={filteredRecipes}
          selectedRef={selectedRef}
          onSelect={setSelectedRef}
          searchText={searchText}
          onSearch={setSearchText}
          category={category}
        />
        <div
          style={{
            flex: '1 1 0',
            minWidth: 0,
            display: 'flex',
            flexDirection: 'column',
            gap: '10px',
          }}
        >
          <RecipeDetailSection
            recipe={selectedRecipe}
            hopperCounts={data.hopper_counts}
            amount={amount}
            setAmount={setAmount}
          />
          <QueueSection
            queue={current_recipes}
            recipeByRef={recipeByRef}
            hopperCounts={data.hopper_counts}
            onSelect={setSelectedRef}
            progress={data.progress}
            neededProgress={data.needed_progress}
          />
        </div>
      </div>
    </div>
  );
};

const Panel = (props: {
  title: ReactNode;
  extra?: ReactNode;
  children: ReactNode;
}) => (
  <div
    className="Parchment__Sheet"
    style={{
      flex: '1 1 0',
      minHeight: 0,
      display: 'flex',
      flexDirection: 'column',
    }}
  >
    <div className="Parchment__Header" style={{ display: 'flex' }}>
      <span style={{ flex: 1 }}>{props.title}</span>
      {props.extra}
    </div>
    <div style={{ flex: 1, minHeight: 0, overflowY: 'auto' }}>
      {props.children}
    </div>
  </div>
);

const ConfirmButton = (props: {
  style: CSSProperties;
  confirmContent?: string;
  title?: string;
  onClick: () => void;
  children: ReactNode;
}) => {
  const {
    style,
    confirmContent = 'Confirm?',
    title,
    onClick,
    children,
  } = props;
  const [asking, setAsking] = useState(false);

  return (
    <button
      type="button"
      title={title}
      style={{ ...style, ...(asking && { color: SEAL_RED }) }}
      onBlur={() => setAsking(false)}
      onClick={() => {
        if (asking) {
          onClick();
        }
        setAsking(!asking);
      }}
    >
      {asking ? confirmContent : children}
    </button>
  );
};

type CovenantSigilProps = {
  style: Record<string, string | number>;
};

const CovenantSigil = ({ style }: CovenantSigilProps) => {
  return (
    <Box
      style={{
        position: 'absolute',
        pointerEvents: 'none',
        zIndex: 0,
        ...style,
      }}
    >
      <DmIcon
        icon="icons/roguetown/items/malummiracles.dmi"
        icon_state="craftercovenant"
        width="48px"
        height="48px"
      />
    </Box>
  );
};

type StatusBarProps = {
  data: Data;
  quote: string;
};

const StatusBar = ({ data, quote }: StatusBarProps) => {
  const { act } = useBackend<Data>();
  const { status_state, machine_on, machine_powered } = data;
  const isLocked = Boolean(data.controls_locked);

  let note = STATUS_NOTES[status_state];
  if (!machine_on && !machine_powered) {
    note = NO_POWER_NOTE;
  }

  let flavor = quote;
  if (!machine_on) {
    flavor = machine_powered ? POWERED_FLAVOR : UNPOWERED_FLAVOR;
  }
  if (isLocked) {
    flavor = LOCKED_NOTE;
  }

  return (
    <div
      className="Parchment__Sheet"
      style={{
        flexShrink: 0,
        display: 'flex',
        alignItems: 'center',
        gap: '10px',
        padding: '6px 12px',
      }}
    >
      <Box
        bold
        fontSize={1.6}
        style={{
          color: STATUS_COLORS[status_state],
          fontFamily: TITLE_FONT,
        }}
      >
        {STATUS_LABELS[status_state]}
      </Box>
      <div style={{ flex: 1, minWidth: 0 }}>
        <Box bold>{note}</Box>
        <Box italic color="label">
          {flavor}
        </Box>
      </div>
      <Box color="label">
        {machine_on ? 'Stop ' : 'Start '}
        {Array.from({ length: data.steps_total || 0 }, (_, step) =>
          step < data.steps_done ? '●' : '○',
        ).join('')}
      </Box>
      {STATUS_CONTROLS.map((control) => (
        <button
          type="button"
          key={control.action}
          disabled={isLocked}
          style={inkButtonStyle({ disabled: isLocked })}
          onClick={() => act(control.action)}
        >
          {control.label}
        </button>
      ))}
    </div>
  );
};

type RecipeDetailSectionProps = {
  recipe: Recipe | null;
  hopperCounts: Record<string, number>;
  amount: number;
  setAmount: (amount: number) => void;
};

const RecipeDetailSection = ({
  recipe,
  hopperCounts,
  amount,
  setAmount,
}: RecipeDetailSectionProps) => {
  const { act } = useBackend<Data>();

  if (!recipe) {
    return (
      <Panel title="No Recipe Selected">
        <div style={panelNoteStyle}>
          Select a recipe from the list to preview its inputs.
        </div>
      </Panel>
    );
  }

  const stepButton = (step: (typeof AMOUNT_STEPS)[number]) => (
    <button
      type="button"
      key={step.label}
      style={inkButtonStyle()}
      onClick={() => setAmount(Math.min(25, Math.max(1, amount + step.delta)))}
    >
      {step.label}
    </button>
  );

  return (
    <Panel title={recipe.name}>
      <div style={panelRowStyle}>
        <DmIcon
          icon={recipe.icon_file}
          icon_state={recipe.icon_state}
          width={2}
          height={2}
        />
        <Box color="label">
          {recipe.category}
          {recipe.created_num > 1 ? ` x${recipe.created_num}` : ''}
        </Box>
      </div>
      <Box bold px="12px" mb={0.5}>
        Required Materials
      </Box>
      <div className="Parchment__Rows">
        {recipe.requirements.map((requirement) => {
          const availableCount = hopperCounts[requirement.key] || 0;
          const hasEnough = availableCount >= requirement.amount;

          return (
            <div
              key={`${requirement.key}-${requirement.amount}`}
              style={panelRowStyle}
            >
              <Box className={requirement.icon} inline />
              <div style={{ flex: 1, minWidth: 0 }}>
                {requirement.amount}x {requirement.name}
              </div>
              <div style={{ color: hasEnough ? SEAL_GREEN : SEAL_RED }}>
                {hasEnough ? '✓' : '✗'} {availableCount} in hopper
              </div>
            </div>
          );
        })}
      </div>
      <div style={{ ...panelRowStyle, padding: '10px 12px' }}>
        {AMOUNT_STEPS.slice(0, 2).map(stepButton)}
        <Box textAlign="center" bold fontSize={1.3} width="2.5em">
          {amount}
        </Box>
        {AMOUNT_STEPS.slice(2).map(stepButton)}
        <ConfirmButton
          style={{ ...inkButtonStyle(), flex: 1 }}
          onClick={() => act('add_recipe', { ref: recipe.ref, amount })}
        >
          Add {amount} To Queue
        </ConfirmButton>
      </div>
    </Panel>
  );
};

const CraftProgress = (props: { percent: number }) => (
  <Stack align="center">
    <Stack.Item grow>
      <ParchmentProgressBar
        value={props.percent}
        max={100}
        color={SEAL_AMBER}
      />
    </Stack.Item>
    <Stack.Item color="label">{props.percent}%</Stack.Item>
  </Stack>
);

type QueueNeed = {
  name: string;
  icon: string;
  amount: number;
};

const queueNeeds = (
  queue: QueueEntry[],
  recipeByRef: Record<string, Recipe>,
) => {
  const needs: Record<string, QueueNeed> = {};
  for (const entry of queue) {
    const recipe = recipeByRef[entry.ref];
    if (entry.active || !recipe) {
      continue;
    }
    for (const requirement of recipe.requirements) {
      if (!needs[requirement.key]) {
        needs[requirement.key] = {
          name: requirement.name,
          icon: requirement.icon,
          amount: 0,
        };
      }
      needs[requirement.key].amount += requirement.amount;
    }
  }
  return needs;
};

type QueueSectionProps = {
  queue: QueueEntry[];
  recipeByRef: Record<string, Recipe>;
  hopperCounts: Record<string, number>;
  progress: number;
  neededProgress: number;
  onSelect: (ref: string) => void;
};

const QueueSection = ({
  queue,
  recipeByRef,
  hopperCounts,
  progress,
  neededProgress,
  onSelect,
}: QueueSectionProps) => {
  const { act } = useBackend<Data>();
  const progressPercent =
    neededProgress > 0
      ? Math.min(100, Math.round((progress / neededProgress) * 100))
      : 0;
  const needs = queueNeeds(queue, recipeByRef);
  const needKeys = Object.keys(needs);

  return (
    <Panel
      title="What Churns Inside"
      extra={<Box color="label">{queue.length}</Box>}
    >
      {!queue.length && (
        <div style={{ ...panelNoteStyle, textAlign: 'center' }}>
          Malum holds you in His cradle. Do not kick Him in the guts.
        </div>
      )}
      <div className="Parchment__Rows">
        {groupQueue(queue).map((group) => {
          const first = group.entries[0];
          const last = group.entries[group.entries.length - 1];
          const count = group.entries.length;

          return (
            <div key={first.id} style={panelRowStyle}>
              <Box className={first.icon} inline />
              <div style={{ flex: 1, minWidth: 0 }}>
                <Box
                  bold
                  className="toc-link"
                  style={{
                    color: group.active ? SEAL_AMBER : undefined,
                    cursor: 'pointer',
                  }}
                  onClick={() => onSelect(first.ref)}
                >
                  {first.name}
                  {count > 1 ? ` x${count}` : ''}
                </Box>
                {group.active && <CraftProgress percent={progressPercent} />}
              </div>
              {group.active ? (
                <ConfirmButton
                  style={compactButtonStyle()}
                  title="Cancel"
                  confirmContent="Materials are lost. Cancel?"
                  onClick={() =>
                    act('remove_recipe', { id: first.id, cancel_active: true })
                  }
                >
                  ×
                </ConfirmButton>
              ) : (
                <button
                  type="button"
                  style={compactButtonStyle()}
                  title="Remove one"
                  onClick={() => act('remove_recipe', { id: last.id })}
                >
                  ×
                </button>
              )}
            </div>
          );
        })}
      </div>
      {needKeys.length > 0 && (
        <>
          <div
            className="Parchment__Header"
            style={{ marginTop: '10px', fontSize: FONT_BODY }}
          >
            Queue needs
          </div>
          <div className="Parchment__Rows">
            {needKeys.map((key) => {
              const need = needs[key];
              const have = hopperCounts[key] || 0;
              const hasEnough = have >= need.amount;
              return (
                <div key={key} style={panelRowStyle}>
                  <Box className={need.icon} inline />
                  <div style={{ flex: 1, minWidth: 0 }}>{need.name}</div>
                  <div style={{ color: hasEnough ? SEAL_GREEN : SEAL_RED }}>
                    {hasEnough ? '✓' : '✗'} {have}/{need.amount}
                  </div>
                </div>
              );
            })}
          </div>
        </>
      )}
    </Panel>
  );
};

type RecipePickerSectionProps = {
  recipes: Recipe[];
  selectedRef: string | null;
  onSelect: (ref: string) => void;
  searchText: string;
  onSearch: (value: string) => void;
  category: string;
};

const RecipePickerSection = ({
  recipes,
  selectedRef,
  onSelect,
  searchText,
  onSearch,
  category,
}: RecipePickerSectionProps) => {
  const showCategory = !recipes.some((recipe) => recipe.category === category);

  return (
    <div
      style={{
        flex: '0 0 320px',
        display: 'flex',
        flexDirection: 'column',
        gap: '8px',
      }}
    >
      <input
        style={inkInputStyle}
        placeholder="Search recipes..."
        value={searchText}
        onChange={(e) => onSearch(e.target.value)}
      />
      <Panel key={category} title="What I Can Provide">
        {!recipes.length && (
          <div style={panelNoteStyle}>No matching recipes.</div>
        )}
        <IncrementalList>
          {recipes.map((recipe, index) => (
            <RecipePickerRow
              key={recipe.ref}
              recipe={recipe}
              selected={recipe.ref === selectedRef}
              odd={index % 2 === 0}
              showCategory={showCategory}
              onSelect={onSelect}
            />
          ))}
        </IncrementalList>
      </Panel>
    </div>
  );
};

type RecipePickerRowProps = {
  recipe: Recipe;
  selected: boolean;
  odd: boolean;
  showCategory: boolean;
  onSelect: (ref: string) => void;
};

const RecipePickerRow = memo(
  ({ recipe, selected, odd, showCategory, onSelect }: RecipePickerRowProps) => (
    <button
      type="button"
      className={classes(['toc-link', odd && 'Parchment__Row--odd'])}
      style={{
        ...tocLinkStyle(selected),
        display: 'flex',
        alignItems: 'center',
        gap: '6px',
        fontSize: FONT_BODY,
        padding: '3px 12px',
      }}
      onClick={() => onSelect(recipe.ref)}
    >
      <Box className={recipe.icon} inline />
      <span
        style={{
          flex: 1,
          minWidth: 0,
          overflow: 'hidden',
          textOverflow: 'ellipsis',
          whiteSpace: 'nowrap',
        }}
      >
        {recipe.name}
        {recipe.created_num > 1 ? ` x${recipe.created_num}` : ''}
      </span>
      {showCategory && (
        <Box as="span" color="label">
          {subcategoryOf(recipe.category)}
        </Box>
      )}
    </button>
  ),
);
