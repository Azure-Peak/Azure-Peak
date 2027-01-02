import { FONT_SMALL, INK_FAINT, SEAL_AMBER, SEAL_GREEN } from '../common/parchment';
import { cls, stripHtml } from './helpers';
import type { Aspect, Spell } from './types';

export const GrimoireChoiceSection = ({
  aspect,
  stagedChoices,
  liveChosen,
  isPendingUnbind = false,
  initialSetup = true,
  resetBudget = 0,
  swapCost = 2,
  allSelectedSpells,
  claimedGroups,
  act,
  readOnly = false,
  variantOverride,
  userTier = 0,
}: {
  aspect: Aspect;
  stagedChoices: Record<string, string>;
  liveChosen?: string;
  isPendingUnbind?: boolean;
  initialSetup?: boolean;
  resetBudget?: number;
  swapCost?: number;
  allSelectedSpells: string[];
  claimedGroups: Record<string, string>;
  act: (action: string, params: Record<string, unknown>) => void;
  readOnly?: boolean;
  variantOverride?: string;
  userTier?: number;
}) => {
  const currentChoice = stagedChoices[aspect.path] || null;
  const hasChosen = currentChoice !== null;
  const swapMode =
    !readOnly && !initialSetup && !!liveChosen && !isPendingUnbind;
  const stagedSwap = swapMode && currentChoice !== liveChosen;
  const swapAvailable = resetBudget + (stagedSwap ? swapCost : 0);

  const activeVariant = variantOverride
    ? aspect.variants?.find((v) => v.name === variantOverride)
    : undefined;
  const swapMap: Record<string, Spell> = {};
  if (activeVariant) {
    for (const swap of activeVariant.swaps) {
      if (swap.from) {
        swapMap[swap.from] = swap.to;
      }
    }
  }

  return (
    <div>
      <div className="AspectPicker__divider" />
      {!hasChosen && (
        <div
          className="AspectPicker__section-label"
          style={{ color: SEAL_AMBER }}
        >
          Choose One
          <span style={{ fontSize: FONT_SMALL, marginLeft: '6px' }}>
            - click to select
          </span>
        </div>
      )}
      {hasChosen && swapMode && (
        <div className="AspectPicker__section-label">
          Choice
          <span style={{ fontSize: FONT_SMALL, marginLeft: '6px' }}>
            - swap the inscribed spell for {swapCost} reshaping
          </span>
        </div>
      )}
      {aspect.choice_spells.map((spell) => {
        if (spell.mastery_only && userTier < 4) {
          return null;
        }
        const display = swapMap[spell.path] || spell;
        const isSwapped = display !== spell;
        const isSelected = currentChoice === spell.path;
        const isLiveChosen = swapMode && spell.path === liveChosen;
        const selectedElsewhere =
          !isSelected &&
          !isLiveChosen &&
          allSelectedSpells.includes(spell.path);
        const claimedBy = spell.exclusive_group
          ? claimedGroups[spell.exclusive_group]
          : undefined;
        const conflictsElsewhere =
          !isSelected &&
          !selectedElsewhere &&
          claimedBy !== undefined &&
          claimedBy !== aspect.path;
        const wouldCostSwap = swapMode && !isSelected && !isLiveChosen;
        const cantAffordSwap = wouldCostSwap && swapAvailable < swapCost;
        const disabled =
          isPendingUnbind ||
          selectedElsewhere ||
          conflictsElsewhere ||
          cantAffordSwap;
        return (
          <button
            type="button"
 aria-disabled={disabled}
            key={spell.path}
            className={cls(
              'AspectPicker__pointbuy-entry',
              isSelected && 'AspectPicker__pointbuy-entry--selected',
              disabled && 'AspectPicker__pointbuy-entry--disabled',
            )}
            title={
              display.fluff_desc ? stripHtml(display.fluff_desc) : undefined
            }
            style={{
              cursor: disabled ? 'default' : 'pointer',
            }}
            onClick={() =>
              !disabled &&
              act('choice_toggle', {
                aspect_path: aspect.path,
                spell_path: spell.path,
              })
            }
          >
            <div style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
              <span
                style={{
                  display: 'inline-block',
                  width: '12px',
                  flexShrink: 0,
                  fontSize: FONT_SMALL,
                  color: isSelected
                    ? SEAL_GREEN
                    : INK_FAINT,
                }}
              >
                {isSelected ? '✓' : '–'}
              </span>
              <span className="AspectPicker__spell-name">{display.name}</span>
              {isSwapped && (
                <span
                  style={{
                    fontSize: FONT_SMALL,
                    fontStyle: 'italic',
                  }}
                >
                  - tradition
                </span>
              )}
              {spell.mastery_only && (
                <span
                  style={{
                    fontSize: FONT_SMALL,
                    fontStyle: 'italic',
                    color: SEAL_AMBER,
                  }}
                >
                  - mastery
                </span>
              )}
              {isLiveChosen && (
                <span
                  style={{
                    fontSize: FONT_SMALL,
                    fontStyle: 'italic',
                  }}
                >
                  {stagedSwap ? '- inscribed, click to keep' : '- inscribed'}
                </span>
              )}
              {isSelected && stagedSwap && (
                <span
                  style={{
                    fontSize: FONT_SMALL,
                    fontStyle: 'italic',
                    color: SEAL_AMBER,
                  }}
                >
                  - swap staged: {swapCost} reshaping
                </span>
              )}
              {wouldCostSwap && !cantAffordSwap && (
                <span
                  style={{
                    fontSize: FONT_SMALL,
                    fontStyle: 'italic',
                  }}
                >
                  - swap: {swapCost} reshaping
                </span>
              )}
            </div>
            {selectedElsewhere && (
              <span
                className="AspectPicker__spell-desc"
                style={{ marginLeft: '18px' }}
              >
                already inscribed
              </span>
            )}
            {conflictsElsewhere && (
              <span
                className="AspectPicker__spell-desc"
                style={{ marginLeft: '18px' }}
              >
                conflicts with a chosen spell
              </span>
            )}
            {cantAffordSwap && (
              <span
                className="AspectPicker__spell-desc"
                style={{ marginLeft: '18px' }}
              >
                needs {swapCost} reshaping
              </span>
            )}
            {display.desc && (
              <div
                className="AspectPicker__spell-desc"
                style={{ marginLeft: '18px' }}
                // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
                dangerouslySetInnerHTML={{ __html: display.desc }}
              />
            )}
            {readOnly && display.fluff_desc && (
              <div
                className="AspectPicker__spell-fluff"
                style={{ marginLeft: '18px' }}
                // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
                dangerouslySetInnerHTML={{ __html: display.fluff_desc }}
              />
            )}
          </button>
        );
      })}
    </div>
  );
};
