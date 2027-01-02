import { type CSSProperties, type PropsWithChildren, useState } from 'react';
import { classes } from 'tgui-core/react';

type NavButtonProps = PropsWithChildren<{
  selected?: boolean;
  sfx?: string;
  variant: 'tab' | 'rail' | 'link';
  width?: string;
  accent?: string;
  mark?: string;
  title?: string;
  onBlur?: () => void;
  onClick: () => void;
}>;

export const NavStrip = (props: PropsWithChildren) => (
  <div className="PreferencesMenu__Strip">{props.children}</div>
);

export const NavButton = (props: NavButtonProps) => {
  const {
    accent,
    children,
    mark,
    selected,
    title,
    variant,
    sfx = variant === 'link' ? undefined : 'none',
    width,
    onBlur,
    onClick,
  } = props;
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
      data-hint={title}
      data-sfx={sfx}
      onBlur={onBlur}
      onClick={onClick}
    >
      {children}
      {mark ? <span className={`${className}__Mark`}>{mark}</span> : null}
    </button>
  );
};

export const NavConfirm = (props: NavButtonProps) => {
  const { children, onClick, ...rest } = props;
  const [armed, setArmed] = useState(false);

  return (
    <NavButton
      {...rest}
      selected={armed}
      onBlur={() => setArmed(false)}
      onClick={() => {
        if (armed) {
          onClick();
        }
        setArmed(!armed);
      }}
    >
      {armed ? 'Confirm?' : children}
    </NavButton>
  );
};
