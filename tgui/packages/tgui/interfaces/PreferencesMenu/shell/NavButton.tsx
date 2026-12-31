import type { CSSProperties, PropsWithChildren } from 'react';
import { classes } from 'tgui-core/react';

type NavButtonProps = PropsWithChildren<{
  selected?: boolean;
  variant: 'tab' | 'rail' | 'link';
  width?: string;
  accent?: string;
  mark?: string;
  title?: string;
  onClick: () => void;
}>;

export const NavStrip = (props: PropsWithChildren) => (
  <div className="PreferencesMenu__Strip">{props.children}</div>
);

export const NavButton = (props: NavButtonProps) => {
  const { accent, children, mark, selected, title, variant, width, onClick } =
    props;
  const className = 'PreferencesMenu__Nav';

  return (
    <button
      type="button"
      className={classes([
        className,
        `${className}--${variant}`,
        selected && `${className}--selected`,
      ])}
      style={{ width, '--pm-tab-accent': accent } as CSSProperties}
      title={title}
      onClick={onClick}
    >
      {children}
      {mark ? <span className={`${className}__Mark`}>{mark}</span> : null}
    </button>
  );
};
