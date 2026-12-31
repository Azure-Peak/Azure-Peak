import { tabBarStyle, tabStyle } from '../common/parchment';
import type { TabKey } from './types';

const TABS: { key: TabKey; label: string }[] = [
  { key: 'caravans', label: 'Caravans' },
  { key: 'commissions', label: 'Commission' },
  { key: 'market', label: 'Market' },
  { key: 'regions', label: 'Regions' },
  { key: 'petition', label: 'Petition' },
];

export const TabBar = (props: {
  tab: TabKey;
  onSwitch: (t: TabKey) => void;
}) => {
  const { tab, onSwitch } = props;
  return (
    <div style={{ ...tabBarStyle, margin: '0 0 10px 0' }}>
      {TABS.map((t) => (
        <div
          key={t.key}
          style={tabStyle(tab === t.key)}
          onClick={() => onSwitch(t.key)}
        >
          {t.label}
        </div>
      ))}
    </div>
  );
};
