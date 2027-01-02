import { tabFace } from '../common/parchment';
import { cls } from './helpers';
import type { Tab } from './types';

export const GrimoireTabBar = ({
  tab,
  hasAccess,
  switchTab,
}: {
  tab: Tab;
  hasAccess: (t: Tab) => boolean;
  switchTab: (t: Tab) => void;
}) => (
  <div className="AspectPicker__tab-bar">
    {(['major', 'minor', 'utilities'] as Tab[]).map((t) => {
      const accessible = hasAccess(t);
      const label =
        t === 'major' ? 'Major' : t === 'minor' ? 'Minor' : 'Utilities';
      return (
        <button
          key={t}
          type="button"
          style={tabFace(tab === t)}
          className={cls(
            'AspectPicker__tab',
            tab === t && 'AspectPicker__tab--active',
            !accessible && 'AspectPicker__tab--locked',
          )}
          onClick={() => switchTab(t)}
        >
          {label}
        </button>
      );
    })}
  </div>
);
