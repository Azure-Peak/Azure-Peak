import type { PropsWithChildren } from 'react';
import { Icon } from 'tgui-core/components';

const KIND_ICONS = {
  statpack: 'chart-simple',
  virtue: 'star',
  quirk: 'masks-theater',
  vice: 'skull',
  explicit: 'triangle-exclamation',
};

type Props = PropsWithChildren<{ kind: keyof typeof KIND_ICONS }>;

export const KindTitle = (props: Props) => {
  const { kind, children } = props;

  return (
    <span className={`PreferencesMenu__Kind PreferencesMenu__Kind--${kind}`}>
      <Icon name={KIND_ICONS[kind]} />
      {children}
    </span>
  );
};
