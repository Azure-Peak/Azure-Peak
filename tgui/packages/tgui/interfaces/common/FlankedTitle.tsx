import type { ReactNode } from 'react';

type Props = {
  figures: [string, string];
  children: ReactNode;
};

export const FlankedTitle = (props: Props) => {
  const { children, figures } = props;
  const [left, right] = figures;

  return (
    <div className="Parchment__Flanked">
      <div
        className={`Parchment__Figure Parchment__Figure--side Parchment__Figure--${left}`}
      />
      <div>{children}</div>
      <div
        className={`Parchment__Figure Parchment__Figure--side Parchment__Figure--${right}`}
      />
    </div>
  );
};
