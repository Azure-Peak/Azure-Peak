import { DmIcon } from 'tgui-core/components';

const SIZE = '32px';

export const WareIcon = (props: {
  icon?: string | null;
  icon_state?: string | null;
}) => {
  const { icon, icon_state } = props;
  const blank = <span style={{ flex: `0 0 ${SIZE}` }} />;
  if (!icon || !icon_state) {
    return blank;
  }
  return (
    <DmIcon
      icon={icon}
      icon_state={icon_state}
      width={SIZE}
      height={SIZE}
      style={{ flex: 'none' }}
      fallback={blank}
    />
  );
};
