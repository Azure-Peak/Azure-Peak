import type { CSSProperties } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { SKINS } from 'tgui/layouts/skins';
import { Button, Dropdown, Tooltip } from 'tgui-core/components';
import { type BooleanLike, classes } from 'tgui-core/react';

import {
  FONT_SMALL,
  INK_SOFT,
  inkButtonStyle,
  swatchStyle,
  tocLinkStyle,
} from './common/parchment';

type Theme = {
  key: string;
  name: string;
};

type ThemePickerData = {
  themes: Theme[];
  textures: Theme[];
  parchment_skin: string;
  ui_textures: BooleanLike;
  tgui_texture: string;
  ui_drawings: BooleanLike;
  examine_theme: string;
  examine_texture: string;
  textured_flavortext: BooleanLike;
  textured_ooc_notes: BooleanLike;
};

const columnStyle: CSSProperties = {
  display: 'flex',
  flex: '1 1 0',
  flexDirection: 'column',
  gap: '8px',
  minWidth: 0,
};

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
    <div
      className="Parchment__Sheet"
      style={{ flexShrink: 0, overflow: 'hidden' }}
    >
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
          <span style={swatchStyle(SKINS[theme.key]?.swatch, 16)} />
          {theme.name}
        </button>
      ))}
    </div>
  );
};

type TextureRowProps = {
  textures: Theme[];
  selected: string;
  disabled: boolean;
  onPick: (key: string) => void;
};

const TextureRow = (props: TextureRowProps) => {
  const { textures, selected, disabled, onPick } = props;

  return (
    <div
      style={{
        display: 'flex',
        alignItems: 'center',
        gap: '8px',
        padding: '2px 4px 4px',
      }}
    >
      <span>Texture</span>
      <div style={{ flex: '1 1 0', minWidth: 0 }}>
        <Dropdown
          width="100%"
          disabled={disabled}
          options={textures.map((texture) => ({
            value: texture.key,
            displayText: texture.name,
          }))}
          selected={selected}
          displayText={
            textures.find((texture) => texture.key === selected)?.name
          }
          onSelected={onPick}
        />
      </div>
    </div>
  );
};

export const ThemePicker = () => {
  const { act, data } = useBackend<ThemePickerData>();
  const {
    themes = [],
    textures = [],
    parchment_skin,
    ui_textures,
    tgui_texture,
    ui_drawings,
    examine_theme,
    examine_texture,
    textured_flavortext,
    textured_ooc_notes,
  } = data;

  return (
    <Window title="Themes" width={500} height={640}>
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
              title="TGUI Theme"
              hint="UI Theme to use for all UI windows"
              themes={themes}
              selected={parchment_skin}
              onPick={(theme) => act('parchment_skin', { theme })}
            />
            <div
              className="Parchment__Sheet"
              style={{ flexShrink: 0, padding: '4px 8px' }}
            >
              <TextureRow
                textures={textures}
                selected={tgui_texture}
                disabled={!ui_textures}
                onPick={(texture) => act('tgui_texture', { texture })}
              />
              <Button.Checkbox
                fluid
                color="transparent"
                checked={!!ui_textures}
                onClick={() => act('ui_textures')}
              >
                UI Textures
              </Button.Checkbox>
              <Button.Checkbox
                fluid
                color="transparent"
                checked={!!ui_drawings}
                onClick={() => act('ui_drawings')}
              >
                UI Drawings
              </Button.Checkbox>
            </div>
            <div
              className="Parchment__Figure"
              style={
                {
                  '--figure': 'var(--p-marginalia)',
                  flex: '0 1 230px',
                } as CSSProperties
              }
            />
          </div>
          <div style={columnStyle}>
            <ThemeList
              title="Examine Theme"
              hint="Choose the theme others see on your examine panel. Saved with your character."
              themes={themes}
              selected={examine_theme}
              onPick={(theme) => act('examine_theme', { theme })}
            />
            <div
              className={classes([
                'Parchment__Sheet',
                !ui_textures && 'Parchment__Inert',
              ])}
              style={{ padding: '4px 8px' }}
            >
              <TextureRow
                textures={textures}
                selected={examine_texture}
                disabled={!ui_textures}
                onPick={(texture) => act('examine_texture', { texture })}
              />
              <Button.Checkbox
                fluid
                color="transparent"
                disabled={!ui_textures}
                tooltip={!ui_textures && 'UI Textures is off'}
                checked={!!textured_flavortext}
                onClick={() => act('textured_flavortext')}
              >
                Textured Flavor Text
              </Button.Checkbox>
              <Button.Checkbox
                fluid
                color="transparent"
                disabled={!ui_textures}
                tooltip={!ui_textures && 'UI Textures is off'}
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
