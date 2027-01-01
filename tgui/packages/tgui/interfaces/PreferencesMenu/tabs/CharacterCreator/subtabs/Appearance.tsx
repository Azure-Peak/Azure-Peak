import {
  ColorButton,
  ColorSwatch,
  ensureColorHash,
  PrefRow,
} from 'pm/components';
import { SubtabAppearanceDownstream } from 'pm/downstream/tabs/CharacterCreator/subtabs/Appearance';
import type { Path } from 'pm/data';
import { usePopupId } from 'pm/popups';
import { useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Section, Stack } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import type { AppearanceData, Customizer } from '../data';
import { FeatureChoice } from './Appearance/FeatureChoice';
import { StylePicker } from './Appearance/StylePicker';

export const SubtabAppearance = () => {
  const { data } = useBackendStrict<AppearanceData>();
  const [picking, setPicking] = useState<Path | null>(null);
  const customizer = data.customizers.find(
    (entry) =>
      entry.type === picking && !entry.disabled && entry.choices.accessory,
  );

  return (
    <Box
      className={classes([
        'PreferencesMenu__AppearancePage',
        customizer && 'PreferencesMenu__AppearancePage--picking',
      ])}
    >
      <Section
        fill
        scrollable
        className="PreferencesMenu__Section__NoChildPadding"
      >
        <Stack vertical className="PreferencesMenu__Appearance">
          <Stack.Item>
            <SubtabAppearanceCardBody />
          </Stack.Item>
          <Stack.Item>
            <SubtabAppearanceCardFeatures onPickStyle={setPicking} />
          </Stack.Item>
          <SubtabAppearanceDownstream />
        </Stack>
      </Section>
      {customizer ? (
        <StylePicker
          customizer={customizer}
          onClose={() => setPicking(null)}
        />
      ) : null}
    </Box>
  );
};

const SubtabAppearanceCardBody = () => {
  const { act, data } = useBackendStrict<AppearanceData>();
  const {
    allowed_taur_types,
    body_size,
    max_body_size,
    mcolor,
    mcolor2,
    mcolor3,
    min_body_size,
    taur_color,
    taur_name,
    update_mutant_colors,
    use_mutcolor,
    use_skintones,
  } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Body">
      <Box className="PreferencesMenu__Appearance__Body">
        <div>
          <BodyTypeSelection />
          {use_skintones ? <SkinToneSelection /> : null}
          <PrefRow.Slider
            label="Sprite Scale"
            tooltip="Warning: May make your character look distorted"
            minValue={min_body_size}
            maxValue={max_body_size}
            value={body_size}
            step={1}
            format={(v) => `${Math.round(v)}%`}
            onChange={(e, value) => act('body_size', { value })}
          />
          {allowed_taur_types.length ? (
            <PrefRow.Pick
              label="Taur Body Type"
              value={taur_name || 'None'}
              onClick={() => setPopupId('TaurType')}
              extra={
                <ColorButton
                  backgroundColor={taur_color}
                  tooltip={`Taur Color: ${ensureColorHash(taur_color)}`}
                  onClick={() => act('taur_color')}
                />
              }
            />
          ) : null}
        </div>
        <div>
          {use_mutcolor ? (
            <>
              <PrefRow.Color
                label="Mutant Color #1"
                color={mcolor}
                onClick={() => act('mutant_color')}
              />
              <PrefRow.Color
                label="Mutant Color #2"
                color={mcolor2}
                onClick={() => act('mutant_color2')}
              />
              <PrefRow.Color
                label="Mutant Color #3"
                color={mcolor3}
                onClick={() => act('mutant_color3')}
              />
            </>
          ) : null}
          <PrefRow.Choice
            label="Update Features"
            tooltip={
              <>
                <Box>
                  Yes: Features/Markings will be reset to mutant color on
                  change.
                </Box>
                <Box>No: Features/Markings will NOT be reset on change.</Box>
              </>
            }
            options={['No', 'Yes']}
            selected={update_mutant_colors ? 'Yes' : 'No'}
            onSelected={() => act('update_mutant_colors')}
          />
        </div>
      </Box>
    </Section>
  );
};

const BodyTypeSelection = () => {
  const { act, data } = useBackendStrict<AppearanceData>();
  const { body_type, body_type_options } = data;
  const options = Object.entries(body_type_options);

  if (!options.length) {
    return (
      <PrefRow label="Body Type">
        <Button onClick={() => act('bodytype')}>Other</Button>
      </PrefRow>
    );
  }

  return (
    <PrefRow.Dropdown
      label="Body Type"
      displayText={body_type_options[body_type]}
      selected={body_type}
      options={options.map(([value, displayText]) => ({ value, displayText }))}
      onSelected={(val) => act('bodytype', { body_type: val })}
    />
  );
};

const ToneName = (props: { name: string; tone: string }) => (
  <>
    <ColorSwatch color={props.tone} /> {props.name}
  </>
);

const SkinToneSelection = () => {
  const { act, data } = useBackendStrict<AppearanceData>();
  const { available_skin_tones, skin_tone, skin_tone_wording } = data;
  const tones = Object.entries(available_skin_tones);
  const selected = tones.find(([, tone]) => tone === skin_tone);

  return (
    <PrefRow.Dropdown
      label={skin_tone_wording}
      displayText={
        selected ? <ToneName name={selected[0]} tone={selected[1]} /> : undefined
      }
      selected={selected?.[0] ?? null}
      options={tones.map(([name, tone]) => ({
        displayText: <ToneName name={name} tone={tone} />,
        value: name,
      }))}
      onSelected={(val) => act('set_skin_tone', { skin_tone: val })}
    />
  );
};

const SubtabAppearanceCardFeatures = (props: {
  onPickStyle: (customizer: Path) => void;
}) => {
  const { onPickStyle } = props;
  const { data } = useBackendStrict<AppearanceData>();
  const { customizers } = data;

  return (
    <Box className="PreferencesMenu__Grid PreferencesMenu__TwoColumn">
      {[0, 1].map((column) => (
        <Stack vertical key={column}>
          {customizers
            .filter((_, i) => i % 2 === column)
            .map((c) => (
              <Stack.Item key={c.name}>
                <FeatureCard
                  customizer={c}
                  onPickStyle={() => onPickStyle(c.type)}
                />
              </Stack.Item>
            ))}
        </Stack>
      ))}
    </Box>
  );
};

const FeatureCard = (props: {
  customizer: Customizer;
  onPickStyle: () => void;
}) => {
  const { customizer, onPickStyle } = props;
  const { act } = useBackendStrict();

  return (
    <Section
      title={customizer.name}
      buttons={
        customizer.allows_disabling ? (
          <Button.Checkbox
            checked={!customizer.disabled}
            selected={!customizer.disabled}
            tooltip={customizer.disabled ? 'Enable' : 'Disable'}
            onClick={() =>
              act('change_customizer', {
                customizer: customizer.type,
                customizer_task: 'toggle_missing',
              })
            }
          />
        ) : null
      }
    >
      {customizer.disabled ? (
        <Box italic color="label">
          Disabled
        </Box>
      ) : (
        <FeatureChoice customizer={customizer} onPickStyle={onPickStyle} />
      )}
    </Section>
  );
};
