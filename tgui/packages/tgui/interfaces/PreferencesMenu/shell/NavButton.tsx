import type { PropsWithChildren } from 'react';
import { classes } from 'tgui-core/react';

type NavButtonProps = PropsWithChildren<{
  selected?: boolean;
  variant: 'tab' | 'rail' | 'link';
  width?: string;
  onClick: () => void;
}>;

export const NavButton = (props: NavButtonProps) => {
  const { children, selected, variant, width, onClick } = props;
  const className = 'PreferencesMenu__Nav';

  return (
    <button
      type="button"
      className={classes([
        className,
        `${className}--${variant}`,
        selected && `${className}--selected`,
      ])}
      style={{ width }}
      onClick={onClick}
    >
      {children}
    </button>
  );
};
