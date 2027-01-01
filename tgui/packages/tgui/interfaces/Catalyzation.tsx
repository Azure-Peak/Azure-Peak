import type { CSSProperties } from 'react';
import { ImageButton } from 'tgui-core/components';
import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  ParchmentPage,
  SEAL_AMBER,
  SEAL_GREEN,
  SEAL_RED,
} from './common/parchment';

type Data = {
  recipe: string;
  current_steps: number[];
  history: number[];
  answer: number[];
};

const STEP_ICON: string = 'icons/roguetown/misc/alchemy.dmi';
const STEP_NAMES: string[] = [
  'Harmonize',
  'Sanguinate',
  'Raefy',
  'Platonize',
  'Distill',
];
const STEP_DESCS: string[] = [
  "Adjust the item's essence. Pull it apart at the asymptote of existence.",
  'Imbue the object with (im)mortal quintessence. Add to its composition.',
  'Make it less. Consign components to nothing, remove, resculpt.',
  'Make it more. Pluck meaning from nothing. Add, enhance.',
  'Remove the excess. Bring out inner beauty. Focus only on what matters.',
];
const STEP_ICONSTATES: string[] = [
  'harmonize',
  'sanguinate',
  'raefy',
  'platonize',
  'distill',
];

const MAIN_STEPBOX_STYLE: CSSProperties = {
  width: '74px',
  height: '74px',
  margin: 4,
  border: '1px solid var(--p-button-edge)',
  borderRadius: '2px',
};

const STEP_BUTTON_STYLE: CSSProperties = {
  ...MAIN_STEPBOX_STYLE,
  background: 'var(--p-button-face)',
  boxShadow: 'var(--p-button-raised)',
};

const EMPTY_SLOT_STYLE: CSSProperties = {
  ...MAIN_STEPBOX_STYLE,
  boxSizing: 'border-box',
  background: 'var(--p-row-stripe)',
  boxShadow: 'var(--p-field-sunken)',
};

const HISTORY_STEPBOX_STYLE: CSSProperties = {
  width: '38px',
  height: '38px',
  margin: 2,
};

const check_answer = (data: Data, idx: number, val: number) => {
  if (data.answer[idx] === val) return 1;
  if (!data.answer.find((_) => _ === val)) return -1;
  return 0;
};

const answer_check_str = (val: number) => {
  switch (val) {
    case 1:
      return 'correct';
    case -1:
      return 'invalid step';
    case 0:
      return 'valid step, wrong position';
  }
};

const answer_check_color = (val: number) => {
  switch (val) {
    case 1:
      return SEAL_GREEN;
    case -1:
      return SEAL_RED;
    case 0:
      return SEAL_AMBER;
  }
};

export const Catalyzation = () => {
  const { act, data } = useBackend<Data>();

  if (!data.answer || !data.current_steps || !data.history || !data.recipe)
    // we're still initializing so chill out
    return (
      <Window width={760} height={780} theme="parchment" title="Catalyzation" />
    );

  return (
    <Window width={760} height={780} theme="parchment" title="Catalyzation">
      <Window.Content scrollable>
        <ParchmentPage>
          <div className="Parchment__Sheet Parchment__Card">
            <div className="Parchment__Header" style={{ textAlign: 'center' }}>
              Experiment: create a {data.recipe}.
            </div>
            <div style={{ display: 'flex', gap: '12px' }}>
              <div
                style={{
                  flex: '0 0 auto',
                  display: 'flex',
                  flexDirection: 'column',
                }}
              >
                {STEP_NAMES.map((name, idx) => (
                  <ImageButton
                    key={name}
                    tooltip={name}
                    style={STEP_BUTTON_STYLE}
                    onClick={() => act('add_step', { id: idx + 1 })}
                    dmIcon={STEP_ICON}
                    dmIconState={STEP_ICONSTATES[idx]}
                  />
                ))}
              </div>
              <div
                style={{
                  flex: 1,
                  minWidth: 0,
                  display: 'flex',
                  flexDirection: 'column',
                }}
              >
                <div style={{ display: 'flex', justifyContent: 'center' }}>
                  {data.current_steps.map((val, idx) =>
                    val === 0 ? (
                      <div key={idx} style={EMPTY_SLOT_STYLE} />
                    ) : (
                      <ImageButton
                        key={idx}
                        dmIcon={STEP_ICON}
                        dmIconState={STEP_ICONSTATES[val - 1]}
                        imageSize={64}
                        assetSize={32}
                        style={STEP_BUTTON_STYLE}
                        onClick={() => act('del_step', { id: idx + 1 })}
                      />
                    ),
                  )}
                </div>
                <div
                  style={{
                    display: 'flex',
                    justifyContent: 'center',
                    height: '46px',
                    marginTop: '6px',
                  }}
                >
                  {data.history.map((val, idx) => {
                    if (val === 0) {
                      return <div key={idx} style={HISTORY_STEPBOX_STYLE} />;
                    }
                    const result = check_answer(data, idx, val);
                    return (
                      <ImageButton
                        key={idx}
                        dmIcon={STEP_ICON}
                        dmIconState={STEP_ICONSTATES[val - 1]}
                        assetSize={32}
                        imageSize={32}
                        style={{
                          margin: 2,
                          borderColor: 'var(--p-button-edge)',
                          backgroundColor: answer_check_color(result),
                        }}
                        tooltip={`${STEP_NAMES[val - 1]} (${answer_check_str(result)})`}
                      />
                    );
                  })}
                </div>
                <div
                  className="Parchment__Figure Parchment__Figure--druggist"
                  style={{ flex: '1 1 0', marginTop: '12px' }}
                />
              </div>
            </div>
          </div>
          <div className="Parchment__Sheet Parchment__Card">
            <div>
              The creation of catalysts is a multi-step process, but the
              specific steps for any given catalyst are unknown. Click the icons
              on the left to input a series of guesses (click the icons in the
              center to clear a step), then click the table with a handful of
              catalyzing reagent (which you can make with normal crafting, in
              the alchemy section, or more efficiently with an albedo catalyst)
              to see if you were right. If you were, you'll get your catalyst;
              otherwise, a section beneath the input slots will show you your
              last guess and how correct you were. Green-tinted icons are fully
              correct; yellow-tinted icons are in the wrong spot, but that step
              is in the recipe; red-tinted icons are a step that isn't in the
              recipe at all. This information is also displayed as text when
              history icons are hovered. Use that information to narrow down the
              steps and complete the recipe.
            </div>
            <div style={{ margin: '10px 0 6px' }}>
              The processes used in catalyzation are as follows:
            </div>
            <div className="Parchment__Rows" style={{ margin: '0 -12px' }}>
              {STEP_NAMES.map((name, idx) => (
                <div key={name} style={{ padding: '4px 12px' }}>
                  {name}: {STEP_DESCS[idx]}
                </div>
              ))}
            </div>
          </div>
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};
