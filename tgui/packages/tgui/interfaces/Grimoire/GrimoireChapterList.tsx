import { SEAL_RED, tintedInk } from '../common/parchment';
import { cls } from './helpers';
import type { Aspect } from './types';

export const GrimoireChapterList = ({
  aspects,
  attuned,
  locked,
  pendingUnbinds,
  selectedPath,
  onSelect,
}: {
  aspects: Aspect[];
  attuned: string[];
  locked: string[];
  pendingUnbinds: string[];
  selectedPath: string | null;
  onSelect: (path: string) => void;
}) => (
  <>
    {aspects.map((aspect) => {
      const active = attuned.includes(aspect.path);
      const isLocked = locked.includes(aspect.path);
      const isPendingUnbind = pendingUnbinds.includes(aspect.path);
      const viewing = selectedPath === aspect.path;
      return (
        <button
          type="button"
          key={aspect.path}
          className={cls(
            'AspectPicker__chapter-entry',
            viewing && 'AspectPicker__chapter-entry--active',
            active &&
              !isPendingUnbind &&
              'AspectPicker__chapter-entry--attuned',
            isLocked && 'AspectPicker__chapter-entry--locked',
            isPendingUnbind && 'AspectPicker__chapter-entry--unbinding',
          )}
          onClick={() => onSelect(aspect.path)}
        >
          <span
            style={{
              ...(aspect.school_color ? { color: tintedInk(aspect.school_color) } : {}),
              ...(isPendingUnbind
                ? { textDecoration: 'line-through' }
                : {}),
            }}
          >
            {aspect.name}
          </span>
          {isLocked && (
            <span
              className="AspectPicker__spell-desc"
              style={{ marginLeft: '6px' }}
            >
              bound
            </span>
          )}
          {active && !isLocked && !isPendingUnbind && (
            <span
              className="AspectPicker__spell-desc"
              style={{ marginLeft: '6px' }}
            >
              attuned
            </span>
          )}
          {isPendingUnbind && (
            <span
              className="AspectPicker__spell-desc"
              style={{ marginLeft: '6px', color: SEAL_RED }}
            >
              unbinding
            </span>
          )}
        </button>
      );
    })}
  </>
);
