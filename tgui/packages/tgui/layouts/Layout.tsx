/**
 * @file
 * @copyright 2020 Aleksej Komarov
 * @license MIT
 */

import { useEffect, useRef } from 'react';
import { useBackend } from 'tgui/backend';
import type { Box } from 'tgui-core/components';
import { addScrollableNode, removeScrollableNode } from 'tgui-core/events';
import { classes } from 'tgui-core/react';
import { computeBoxClassName, computeBoxProps } from 'tgui-core/ui';

type BoxProps = React.ComponentProps<typeof Box>;

type Props = Partial<{
  theme: string;
}> &
  BoxProps;

const PARCHMENT_VARIANTS: Record<string, (cfg: any) => string> = {
  parchment: (cfg) => {
    const skin = cfg?.window?.parchment_skin;
    if (skin === 'leatherbound') return 'parchment-leatherbound';
    if (skin === 'classic_black') return 'parchment-classic-black';
    if (skin === 'azurite') return 'parchment-azurite';
    if (skin === 'vellum') return 'parchment-vellum';
    return 'parchment';
  },
};

export function Layout(props: Props) {
  const { className, theme = 'azure_default', children, ...rest } = props;
  const { config } = useBackend();

  const resolveVariant = PARCHMENT_VARIANTS[theme];
  const resolvedTheme = resolveVariant ? resolveVariant(config) : theme;

  const themeClass = `theme-${resolvedTheme}`;

  useEffect(() => {
    document.documentElement.className = themeClass;
    // workaround for https://www.byond.com/forum/post/2964419 to make it less eye-blinding when browser flashes
    const computed_bg = window
      .getComputedStyle(document.body)
      .getPropertyValue('--color-base');
    Byond.winset(Byond.windowId, { 'background-color': computed_bg });
  }, [themeClass]);

  return (
    <div className={themeClass}>
      <div
        className={classes(['Layout', className, computeBoxClassName(rest)])}
        {...computeBoxProps(rest)}
      >
        {children}
      </div>
    </div>
  );
}

type ContentProps = Partial<{
  scrollable: boolean;
}> &
  BoxProps;

function LayoutContent(props: ContentProps) {
  const { className, scrollable, children, ...rest } = props;
  const node = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const self = node.current;

    if (self && scrollable) {
      addScrollableNode(self);
    }
    return () => {
      if (self && scrollable) {
        removeScrollableNode(self);
      }
    };
  }, []);

  return (
    <div
      className={classes([
        'Layout__content',
        scrollable && 'Layout__content--scrollable',
        className,
        computeBoxClassName(rest),
      ])}
      ref={node}
      {...computeBoxProps(rest)}
    >
      {children}
    </div>
  );
}

Layout.Content = LayoutContent;
