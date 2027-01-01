import { ColorSwatch, PrefRow } from 'pm/components/PrefRow';
import type {
  LoadoutChannel,
  LoadoutItem,
  LoadoutPick,
  LoadoutState,
} from 'pm/tabs/CharacterCreator/data';
import { type ReactNode, useEffect, useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { APMarkdownRichTextInput } from 'tgui/components';
import { Button } from 'tgui-core/components';
import { classes } from 'tgui-core/react';

const CHANNELS: {
  channel: LoadoutChannel;
  label: string;
  field: 'color' | 'detail_color' | 'altdetail_color';
}[] = [
  { channel: 'primary', label: 'Color', field: 'color' },
  { channel: 'detail', label: 'Detail', field: 'detail_color' },
  { channel: 'altdetail', label: 'Alt', field: 'altdetail_color' },
];

type PanelProps = {
  name: string;
  title: ReactNode;
  controls?: ReactNode;
  children: ReactNode;
};

const Panel = (props: PanelProps) => (
  <div
    className={`PreferencesMenu__Loadout__Panel PreferencesMenu__Loadout__Panel--${props.name}`}
  >
    <div className="PreferencesMenu__Loadout__Title">
      <span>{props.title}</span>
      {props.controls}
    </div>
    <div className="PreferencesMenu__Loadout__Content">{props.children}</div>
  </div>
);

type OutfitPanelProps = {
  slot: number;
  loadout: LoadoutState;
  itemsByName: Map<string, LoadoutItem>;
  editing: string | null;
  setEditing: (name: string) => void;
};

export const OutfitPanel = (props: OutfitPanelProps) => {
  const { slot, loadout, itemsByName, editing, setEditing } = props;
  const { selected } = loadout;
  const { act } = useBackendStrict();
  const pick = selected.find((entry) => entry.name === editing) ?? selected[0];

  return (
    <div className="PreferencesMenu__Loadout__Side">
      <Panel name="outfit" title="Your Outfit">
        {selected.map((entry) => (
          <div
            key={entry.name}
            className={classes([
              'PreferencesMenu__Loadout__Pick',
              entry === pick && 'PreferencesMenu__Loadout__Pick--selected',
            ])}
          >
            <button
              type="button"
              data-hint-clipped={entry.name}
              onClick={() => setEditing(entry.name)}
            >
              {entry.name}
            </button>
            {CHANNELS.map(({ channel, field }) =>
              entry[field] ? (
                <ColorSwatch key={channel} color={entry[field]} />
              ) : null,
            )}
            <div className="PreferencesMenu__Row__Extra">
              <Button
                icon="times"
                tooltip="Remove"
                onClick={() => act('loadout_toggle_item', { name: entry.name })}
              />
            </div>
          </div>
        ))}
      </Panel>
      <ItemEditor
        key={`${slot}:${pick?.name}`}
        slot={slot}
        pick={pick}
        channels={
          (pick && itemsByName.get(pick.name)?.color_channels) ?? ['primary']
        }
        brushLoaded={!!loadout.brush_color}
      />
      <MassColor loadout={loadout} itemsByName={itemsByName} />
    </div>
  );
};

type ItemEditorProps = {
  slot: number;
  pick?: LoadoutPick;
  channels: LoadoutChannel[];
  brushLoaded: boolean;
};

const ItemEditor = (props: ItemEditorProps) => {
  const { slot, pick, channels, brushLoaded } = props;
  const { act } = useBackendStrict();
  const [preview, setPreview] = useState(false);
  const savedDesc = pick?.custom_desc ?? '';
  const [desc, setDesc] = useState(savedDesc);

  useEffect(() => {
    setDesc(savedDesc);
  }, [savedDesc]);

  if (!pick) {
    return (
      <Panel name="editor" title="No item selected">
        {null}
      </Panel>
    );
  }
  const { name } = pick;
  const commitDesc = (custom_desc: string) => {
    if (custom_desc !== savedDesc) {
      act('loadout_set_custom_desc', { slot, name, custom_desc });
    }
  };

  return (
    <Panel
      name="editor"
      title={name}
      controls={
        <Button.Checkbox
          checked={preview}
          selected={preview}
          onClick={() => setPreview(!preview)}
        >
          Preview Text
        </Button.Checkbox>
      }
    >
      {CHANNELS.map(({ channel, label, field }) =>
        channels.includes(channel) ? (
          <PrefRow.Color
            key={channel}
            label={label}
            color={pick[field]}
            onClick={() =>
              act(brushLoaded ? 'loadout_paint' : 'loadout_set_color', {
                name,
                channel,
              })
            }
            extra={
              pick[field] ? (
                <Button
                  icon="times"
                  tooltip="Remove"
                  onClick={() =>
                    act('loadout_set_color', { name, channel, clear: true })
                  }
                />
              ) : null
            }
          />
        ) : (
          <PrefRow
            key={channel}
            label={label}
            className="PreferencesMenu__Loadout__Unavailable"
          >
            -
          </PrefRow>
        ),
      )}
      {preview ? (
        <PrefRow label="Name">
          <span
            className="PreferencesMenu__Row__Entry"
            // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
            dangerouslySetInnerHTML={{ __html: pick.custom_name_parsed ?? '' }}
          />
        </PrefRow>
      ) : (
        <PrefRow.Field
          label="Name"
          maxLength={64}
          value={pick.custom_name}
          onCommit={(custom_name) =>
            act('loadout_set_custom_name', { slot, name, custom_name })
          }
        />
      )}
      <div className="PreferencesMenu__Loadout__Label">
        Description (max 1024 chars):
      </div>
      {preview ? (
        <div
          className="PreferencesMenu__Loadout__Preview"
          // biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM
          dangerouslySetInnerHTML={{ __html: pick.custom_desc_parsed ?? '' }}
        />
      ) : (
        <APMarkdownRichTextInput
          maxLength={1024}
          placeholder="Custom description..."
          value={desc}
          onChange={setDesc}
          onBlur={commitDesc}
        />
      )}
    </Panel>
  );
};

type MassColorProps = Pick<OutfitPanelProps, 'loadout' | 'itemsByName'>;

const MassColor = (props: MassColorProps) => {
  const { loadout, itemsByName } = props;
  const { brush_color, can_undo, selected } = loadout;
  const { act } = useBackendStrict();
  const brush = brush_color?.toLowerCase();
  const outfitColors = [
    ...new Set(
      selected
        .flatMap((pick) => CHANNELS.map(({ field }) => pick[field]))
        .filter((color): color is string => !!color)
        .map((color) => color.toLowerCase()),
    ),
  ];

  return (
    <Panel
      name="mass"
      title="Mass Color"
      controls={
        <Button disabled={!can_undo} onClick={() => act('loadout_undo_paint')}>
          Undo
        </Button>
      }
    >
      <PrefRow.Color
        label="Color"
        color={brush_color}
        onClick={() => act('loadout_pick_brush')}
        extra={
          brush_color ? (
            <Button
              icon="times"
              tooltip="Remove"
              onClick={() => act('loadout_clear_brush')}
            />
          ) : null
        }
      />
      <PrefRow label="Outfit">
        <div className="PreferencesMenu__Loadout__Swatches">
          {outfitColors.map((color) => (
            <button
              key={color}
              type="button"
              aria-label={color}
              data-hint={color}
              className={classes([
                'PreferencesMenu__Loadout__Swatch',
                color === brush && 'PreferencesMenu__Loadout__Swatch--selected',
              ])}
              style={{ backgroundColor: color }}
              onClick={() => act('loadout_set_brush', { color })}
            />
          ))}
        </div>
      </PrefRow>
      <div className="PreferencesMenu__Loadout__PaintAll">
        {CHANNELS.map(({ channel, label }) => {
          const names = selected
            .map((pick) => pick.name)
            .filter((name) =>
              itemsByName.get(name)?.color_channels.includes(channel),
            );
          return (
            <Button
              key={channel}
              disabled={!brush_color || !names.length}
              onClick={() => act('loadout_paint_all', { channel, names })}
            >
              {label} ({names.length})
            </Button>
          );
        })}
      </div>
      <div
        className="PreferencesMenu__Loadout__Label"
        style={{ visibility: brush_color ? undefined : 'hidden' }}
      >
        Click a color slot to apply it.
      </div>
    </Panel>
  );
};
