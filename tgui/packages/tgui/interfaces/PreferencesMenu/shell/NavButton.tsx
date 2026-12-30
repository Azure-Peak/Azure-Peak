import type { PropsWithChildren } from 'react';
import { classes } from 'tgui-core/react';

type NavButtonProps = PropsWithChildren<{
  selected?: boolean;
  variant: 'tab' | 'rail' | 'link';
  onClick: () => void;
}>;

export const NavButton = (props: NavButtonProps) => {
  const { children, selected, variant, onClick } = props;
  const className = 'PreferencesMenu__Nav';

  return (
    <button
      type="button"
      className={classes([
        className,
        `${className}--${variant}`,
        selected && `${className}--selected`,
      ])}
      onClick={onClick}
    >
      {children}
    </button>
  );
};
