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

const SKIN_THEMES: Record<string, string> = {
  vellum: 'parchment-vellum',
  parchment: 'parchment',
  leatherbound: 'parchment-leatherbound',
  classic_black: 'parchment-classic-black',
  azurite: 'parchment-azurite',
  azure_green: 'parchment-oaken',
  azure_purple: 'parchment-raneshen',
  azure_gilbranze: 'parchment-gilbranze',
  azure_psydonic: 'parchment-psydonic',
  azure_lingyue: 'parchment-lingyue',
};
const SKIN_PREFIX = 'skin_';

const resolveTheme = (theme: string, config: any) => {
  if (theme === 'parchment') {
    return SKIN_THEMES[config?.window?.parchment_skin] ?? 'parchment';
  }
  if (theme.startsWith(SKIN_PREFIX)) {
    return SKIN_THEMES[theme.slice(SKIN_PREFIX.length)] ?? 'parchment';
  }
  return theme;
};

export function Layout(props: Props) {
  const { className, theme = 'skin_classic_black', children, ...rest } = props;
  const { config } = useBackend();

  const themeClass = classes([
    `theme-${resolveTheme(theme, config)}`,
    config?.window?.textures === 0 && 'textures-off',
  ]);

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
