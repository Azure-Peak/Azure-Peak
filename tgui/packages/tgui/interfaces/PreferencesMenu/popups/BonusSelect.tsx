import { KindTitle, PrefPopupGuard } from 'pm/components';
import type { Path } from 'pm/data';
import {
  type PopupData,
  registerPopup,
  usePopupBackend,
  usePopupContext,
} from 'pm/popups';
import { useSearch } from 'pm/search';
import { Box, Icon, Input, Section, Stack } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

type BonusOption = {
  name: string;
  tooltip: string | null;
  picked: BooleanLike;
};

type BonusSource = {
  name: string;
  max_choices: number;
  costs: number[];
  options: BonusOption[];
};

type PopupBonusSelectData = {
  bonus_virtues: BonusSource[];
  bonus_vices: Record<Path, BonusSource>;
} & PopupData;

export type PopupBonusSelectContext = { virtue: number } | { flaw: Path };

const PopupBonusSelect = () => {
  const [context] = usePopupContext<PopupBonusSelectContext>();
  const { data } = usePopupBackend<PopupBonusSelectData>();
  const { bonus_virtues, bonus_vices, popup_data_ready } = data;

  const isVirtue = !!context && 'virtue' in context;
  const source = !context
    ? undefined
    : 'virtue' in context
      ? bonus_virtues?.[context.virtue - 1]
      : bonus_vices?.[context.flaw];

  return (
    <PrefPopupGuard
      title={
        <KindTitle kind={isVirtue ? 'virtue' : 'vice'}>
          {source?.name ?? ''} {isVirtue ? 'Bonuses' : 'Options'}
        </KindTitle>
      }
      disableScroll
      loadingScreenText="Loading..."
      width="80vw"
      height="80vh"
      dependencies={[context, source, popup_data_ready]}
    >
      <PopupBonusSelectInner context={context!} source={source!} />
    </PrefPopupGuard>
  );
};

declare module 'pm/popups' {
  interface PopupRegistry {
    BonusSelect: 'bonus_select';
  }
  interface PopupContextRegistry {
    BonusSelect: PopupBonusSelectContext;
  }
}
registerPopup('BonusSelect', 'bonus_select', PopupBonusSelect);

const PopupBonusSelectInner = (props: {
  context: PopupBonusSelectContext;
  source: BonusSource;
}) => {
  const { context, source } = props;
  const { max_choices, costs, options } = source;
  const { act } = usePopupBackend();
  const { query, setQuery, results } = useSearch({
    items: options,
    getName: (option) => option.name,
    getDetails: (option) => [option.tooltip],
  });

  const pickedCount = options.filter((option) => option.picked).length;
  const full = pickedCount >= max_choices;
  const total = costs
    .slice(0, pickedCount)
    .reduce((sum, cost) => sum + cost, 0);
  const hasTooltips = options.some((option) => option.tooltip);

  const toggle = (option: BonusOption) => {
    const params = {
      task: option.picked ? 'remove' : 'add',
      value: option.name,
    };
    if ('virtue' in context) {
      act('subvirtue', { id: context.virtue, ...params });
    } else {
      act('charflaw_subchoice', { flaw: context.flaw, ...params });
    }
  };

  return (
    <Stack fill vertical p={1}>
      <Stack.Item>
        <Box className="PreferencesMenu__Bonus__Summary">
          <span>
            {pickedCount} / {max_choices} picked
          </span>
          {costs.length ? (
            <>
              <span>Total: {total} TRI</span>
              <span>
                {full
                  ? 'No picks left'
                  : `Next pick: ${costs[pickedCount] > 0 ? `${costs[pickedCount]} TRI` : 'Free'}`}
              </span>
            </>
          ) : null}
        </Box>
      </Stack.Item>
      <Stack.Item>
        <Input
          fluid
          placeholder="Search..."
          onChange={setQuery}
          value={query}
        />
      </Stack.Item>
      <Stack.Item grow>
        <Section fill scrollable>
          <Box
            className={classes([
              'PreferencesMenu__Bonus__List',
              !hasTooltips && 'PreferencesMenu__Bonus__List--columns',
            ])}
          >
            {results.map((option) => (
              <button
                key={option.name}
                type="button"
                aria-pressed={!!option.picked}
                disabled={full && !option.picked}
                className={classes([
                  'PreferencesMenu__Bonus__Option',
                  option.picked && 'PreferencesMenu__Bonus__Option--picked',
                ])}
                onClick={() => toggle(option)}
              >
                <Icon name={option.picked ? 'check-square' : 'square-o'} />
                <span>{option.name}</span>
                {option.tooltip ? (
                  <span
                    // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
                    dangerouslySetInnerHTML={{ __html: option.tooltip }}
                  />
                ) : null}
              </button>
            ))}
          </Box>
        </Section>
      </Stack.Item>
    </Stack>
  );
};
