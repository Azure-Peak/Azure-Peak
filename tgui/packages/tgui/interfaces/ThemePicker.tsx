import type { CSSProperties } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { Button, Tooltip } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

import {
  FONT_SMALL,
  INK_SOFT,
  inkButtonStyle,
  tocLinkStyle,
} from './common/parchment';

type Theme = {
  key: string;
  name: string;
};

type ThemePickerData = {
  parchment_skins: Theme[];
  tgui_themes: Theme[];
  examine_themes: Theme[];
  parchment_skin: string;
  tgui_theme: string;
  examine_theme: string;
  textured_flavortext: BooleanLike;
  textured_ooc_notes: BooleanLike;
};

const SWATCHES: Record<string, string> = {
  vellum: '#f5e9c9',
  parchment: '#c6af7c',
  leatherbound: '#5a432a',
  classic_black: '#1a0b0b',
  azurite: '#2f4b7e',
  azure_green: '#2c4a2c',
  azure_purple: '#4b2f63',
  azure_gilbranze: '#8a6a2c',
  azure_psydonic: '#7d8894',
  azure_lingyue: '#8f2f2f',
  trey_liam: '#3f6f8f',
};

const columnStyle: CSSProperties = {
  display: 'flex',
  flex: '1 1 0',
  flexDirection: 'column',
  gap: '8px',
  minWidth: 0,
};

const swatchStyle = (key: string): CSSProperties => ({
  display: 'inline-block',
  boxSizing: 'border-box',
  flexShrink: 0,
  width: '16px',
  height: '16px',
  border: SWATCHES[key] && '1px solid var(--pm-edge)',
  borderRadius: '2px',
  background: SWATCHES[key],
});

type ThemeListProps = {
  title: string;
  hint: string;
  themes: Theme[];
  selected: string;
  onPick: (key: string) => void;
};

const ThemeList = (props: ThemeListProps) => {
  const { title, hint, themes, selected, onPick } = props;

  return (
    <div className="Parchment__Sheet" style={{ overflow: 'hidden' }}>
      <div className="Parchment__Header">
        {title}{' '}
        <Tooltip content={hint} position="bottom">
          <span style={{ color: INK_SOFT, fontSize: FONT_SMALL }}>(?)</span>
        </Tooltip>
      </div>
      {themes.map((theme, index) => (
        <button
          key={theme.key}
          type="button"
          aria-pressed={theme.key === selected}
          className={classes([
            'toc-link',
            index % 2 === 0 && 'Parchment__Row--odd',
          ])}
          style={{
            ...tocLinkStyle(theme.key === selected),
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
          }}
          onClick={() => onPick(theme.key)}
        >
          <span style={swatchStyle(theme.key)} />
          {theme.name}
        </button>
      ))}
    </div>
  );
};

export const ThemePicker = () => {
  const { act, data } = useBackend<ThemePickerData>();
  const {
    parchment_skins = [],
    tgui_themes = [],
    examine_themes = [],
    parchment_skin,
    tgui_theme,
    examine_theme,
    textured_flavortext,
    textured_ooc_notes,
  } = data;

  return (
    <Window title="Themes" width={740} height={490} theme="parchment">
      <Window.Content>
        <div
          style={{
            display: 'flex',
            gap: '10px',
            boxSizing: 'border-box',
            height: '100%',
            padding: '8px 12px',
          }}
        >
          <div style={columnStyle}>
            <ThemeList
              title="Parchment Theme"
              hint="UI Theme to use for paper-themed UI windows"
              themes={parchment_skins}
              selected={parchment_skin}
              onPick={(theme) => act('parchment_skin', { theme })}
            />
            <div
              className="Parchment__Figure"
              style={
                {
                  '--figure': 'var(--pm-marginalia)',
                  flex: '0 1 230px',
                } as CSSProperties
              }
            />
          </div>
          <div style={columnStyle}>
            <ThemeList
              title="TGUI Theme"
              hint="UI Theme to use by default for generic UI windows"
              themes={tgui_themes}
              selected={tgui_theme}
              onPick={(theme) => act('tgui_theme', { theme })}
            />
          </div>
          <div style={columnStyle}>
            <ThemeList
              title="Examine Theme"
              hint="Choose the theme others see on your examine panel. Saved with your character."
              themes={examine_themes}
              selected={examine_theme}
              onPick={(theme) => act('examine_theme', { theme })}
            />
            <div className="Parchment__Sheet" style={{ padding: '4px 8px' }}>
              <Button.Checkbox
                fluid
                color="transparent"
                checked={!!textured_flavortext}
                onClick={() => act('textured_flavortext')}
              >
                Textured Flavor Text
              </Button.Checkbox>
              <Button.Checkbox
                fluid
                color="transparent"
                checked={!!textured_ooc_notes}
                onClick={() => act('textured_ooc_notes')}
              >
                Textured OOC Notes
              </Button.Checkbox>
            </div>
            <button
              type="button"
              style={inkButtonStyle()}
              onClick={() => act('preview_examine')}
            >
              Preview Full Examine
            </button>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
