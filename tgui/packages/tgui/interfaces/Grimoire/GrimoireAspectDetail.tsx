import { FONT_SMALL, SEAL_RED, tintedInk } from '../common/parchment';
import { GrimoireChoiceSection } from './GrimoireChoiceSection';
import { GrimoirePointBuySection } from './GrimoirePointBuySection';
import { GrimoireSpellEntry } from './GrimoireSpellEntry';
import { GrimoireVariantSection } from './GrimoireVariantSection';
import type { Aspect, ResetCosts, Tab } from './types';

export const GrimoireAspectDetail = ({
  aspect,
  isAttuned,
  isLocked,
  isPendingUnbind,
  slotsFull,
  tab,
  userTier,
  initialSetup,
  resetBudget,
  resetCosts,
  stagedChoices,
  liveChoices,
  pointbuySelections,
  allSelectedSpells,
  claimedGroups,
  getPointbuyUsed,
  act,
  readOnly = false,
  variantOverride,
}: {
  aspect: Aspect;
  isAttuned: boolean;
  isLocked: boolean;
  isPendingUnbind: boolean;
  slotsFull: boolean;
  tab: Tab;
  userTier: number;
  initialSetup: boolean;
  resetBudget: number;
  resetCosts: ResetCosts;
  stagedChoices: Record<string, string>;
  liveChoices: Record<string, string>;
  pointbuySelections: Record<string, string[]>;
  allSelectedSpells: string[];
  claimedGroups: Record<string, string>;
  getPointbuyUsed: (a: Aspect) => number;
  act: (action: string, params: Record<string, unknown>) => void;
  readOnly?: boolean;
  variantOverride?: string;
}) => {
  const isMajor = aspect.aspect_type === 'major';
  const unbindCost = isMajor ? resetCosts.major : resetCosts.minor;
  const canUnbind = !isLocked && resetBudget >= unbindCost;

  return (
    <>
      <div style={{ flex: 1, overflowY: 'auto' }}>
        <div className="AspectPicker__heading">
          <span
            style={
              aspect.school_color ? { color: tintedInk(aspect.school_color) } : undefined
            }
          >
            {aspect.name}
          </span>
          {isPendingUnbind && (
            <span
              style={{
                fontSize: FONT_SMALL,
                marginLeft: '10px',
                color: SEAL_RED,
              }}
            >
              - will be unbound
            </span>
          )}
        </div>

        {aspect.latin_name && (
          <div
            style={{
              fontStyle: 'italic',
              fontSize: FONT_SMALL,
              marginTop: '-2px',
              marginBottom: '4px',
            }}
          >
            {aspect.latin_name}
          </div>
        )}

        {aspect.desc && aspect.desc !== 'TODO' && (
          <div
            className="AspectPicker__desc"
            // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
            dangerouslySetInnerHTML={{ __html: aspect.desc }}
          />
        )}

        {aspect.attuned_name && (
          <div className="AspectPicker__attunement">
            Implement attunement: &ldquo;{aspect.attuned_name}&rdquo;
          </div>
        )}

        <div className="AspectPicker__divider" />

        {aspect.choice_spells && aspect.choice_spells.length > 0 && (
          <GrimoireChoiceSection
            aspect={aspect}
            stagedChoices={stagedChoices}
            liveChosen={liveChoices[aspect.path]}
            isPendingUnbind={isPendingUnbind}
            initialSetup={initialSetup}
            resetBudget={resetBudget}
            swapCost={resetCosts.choice}
            allSelectedSpells={allSelectedSpells}
            claimedGroups={claimedGroups}
            act={act}
            readOnly={readOnly}
            variantOverride={variantOverride}
            userTier={userTier}
          />
        )}

        {aspect.fixed_spells.length > 0 && (
          <div>
            <div className="AspectPicker__section-label">Spells</div>
            {aspect.fixed_spells.map((spell) => (
              <GrimoireSpellEntry key={spell.path} spell={spell} />
            ))}
          </div>
        )}

        {aspect.variants && aspect.variants.length > 0 && (
          <GrimoireVariantSection
            variants={aspect.variants}
            fixedSpells={aspect.fixed_spells}
            choiceSpells={aspect.choice_spells}
            userTier={userTier}
            variantOverride={variantOverride}
          />
        )}

        {aspect.pointbuy_spells.length > 0 && (
          <GrimoirePointBuySection
            aspect={aspect}
            pointbuySelections={pointbuySelections}
            allSelectedSpells={allSelectedSpells}
            claimedGroups={claimedGroups}
            getPointbuyUsed={getPointbuyUsed}
            act={act}
            readOnly={readOnly}
            isPendingUnbind={isPendingUnbind}
          />
        )}
      </div>

      {!readOnly && (
        <div style={{ marginTop: '8px', flexShrink: 0 }}>
          {isPendingUnbind ? (
            <button
              type="button"
              className="AspectPicker__action-btn AspectPicker__action-btn--caution"
              onClick={() => act('undo_unbind', { path: aspect.path })}
            >
              Cancel Unbind
            </button>
          ) : isAttuned ? (
            isLocked ? (
              <div
                className="AspectPicker__attunement"
                style={{ textAlign: 'center', padding: '8px' }}
              >
                Innately bound.
              </div>
            ) : initialSetup ? (
              <button
                type="button"
                className="AspectPicker__action-btn AspectPicker__action-btn--remove"
                onClick={() => act('remove', { path: aspect.path })}
              >
                Unbind {aspect.name}
              </button>
            ) : canUnbind ? (
              <button
                type="button"
                className="AspectPicker__action-btn AspectPicker__action-btn--remove"
                onClick={() => act('remove', { path: aspect.path })}
              >
                Unbind {aspect.name} (cost: {unbindCost})
              </button>
            ) : (
              <div
                className="AspectPicker__attunement"
                style={{ textAlign: 'center', padding: '8px' }}
              >
                {resetBudget < unbindCost
                  ? 'Not enough reshaping budget.'
                  : 'Currently attuned.'}
              </div>
            )
          ) : slotsFull ? (
            <div
              className="AspectPicker__attunement"
              style={{ textAlign: 'center', padding: '8px' }}
            >
              No {tab} aspect slots remaining.
            </div>
          ) : (
            <button
              type="button"
              className="AspectPicker__action-btn AspectPicker__action-btn--confirm"
              onClick={() => act('attune', { path: aspect.path })}
            >
              Bind {aspect.name}
            </button>
          )}
        </div>
      )}
    </>
  );
};
