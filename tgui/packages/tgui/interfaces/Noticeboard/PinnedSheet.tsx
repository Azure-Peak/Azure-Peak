import type { PropsWithChildren } from 'react';

export const PinnedSheet = ({ children }: PropsWithChildren) => (
  <div className="Parchment__Paper Parchment__Paper--pinned">
    <div className="Parchment__Pin Parchment__Pin--left" />
    <div className="Parchment__Pin Parchment__Pin--right" />
    {children}
  </div>
);
