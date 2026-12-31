import { PrefRow } from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { Box, Section } from 'tgui-core/components';
import type {
  IdentityData,
  QuirkWithMetadata,
  VirtueWithMetadata,
} from '../data';

export const SubtabVirtues = () => {
  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      <Box className="PreferencesMenu__Grid PreferencesMenu__TwoColumn">
        <SubtabVirtuesCardTraits />
        <SubtabVirtuesCardVices />
      </Box>
    </Section>
  );
};

export const SubtabVirtuesCardTraits = () => {
  const { data } = useBackendStrict<IdentityData>();
  const { quirks, statpack_name, virtues } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section
      title="Virtues and Quirks"
      className="PreferencesMenu__Section__Virtues"
    >
      <PrefRow.Pick
        label="Statpack"
        value={statpack_name}
        onClick={() => setPopupId('Statpack')}
      />
      {virtues.map((virtue) => (
        <VirtueEntry key={virtue.id} entry={virtue} />
      ))}
      {quirks.map((quirk) => (
        <QuirkEntry key={quirk.id} entry={quirk} />
      ))}
    </Section>
  );
};

export const VirtueEntry = (props: { entry: VirtueWithMetadata }) => {
  const { entry } = props;
  const { act } = useBackendStrict();
  const { id, slot_name, virtue, spawn_error } = entry;
  const [, setPopupId] = usePopupId();

  return (
    <>
      <PrefRow.Pick
        label={slot_name}
        value={virtue.name}
        warning={
          spawn_error &&
          `This virtue will not be applied on spawn: ${spawn_error}`
        }
        onClick={() => setPopupId('Virtue', { id })}
        extra={
          virtue.tricost > 0 ? (
            <Box inline textColor="var(--pm-row-text)">
              {virtue.tricost} TRI
            </Box>
          ) : null
        }
      />
      {virtue.picked_choices.map((choice) => (
        <PrefRow.Entry
          key={choice.choice}
          className="PreferencesMenu__Row--indented"
          value={choice.choice}
          tooltip={
            choice.tooltip ? (
              // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
              <Box dangerouslySetInnerHTML={{ __html: choice.tooltip }} />
            ) : null
          }
          onRemove={() =>
            act('subvirtue', { id, task: 'remove', index: choice.index })
          }
        />
      ))}
      {virtue.max_choices > 0 ? (
        <PrefRow.Pick
          className="PreferencesMenu__Row--indented"
          value={
            virtue.picked_choices.length >= virtue.max_choices
              ? 'Change Bonuses'
              : virtue.next_cost > 0
                ? `Pick Bonus (${virtue.next_cost} TRI)`
                : 'Pick Bonus'
          }
          onClick={() => setPopupId('BonusSelect', { virtue: id })}
        />
      ) : null}
    </>
  );
};

export const QuirkEntry = (props: { entry: QuirkWithMetadata }) => {
  const { entry } = props;
  const { id, slot_name, quirk, spawn_error } = entry;
  const [, setPopupId] = usePopupId();

  return (
    <PrefRow.Pick
      label={slot_name}
      value={quirk.name}
      warning={
        spawn_error && `This quirk will not be applied on spawn: ${spawn_error}`
      }
      onClick={() => setPopupId('Quirk', { id })}
    />
  );
};

export const SubtabVirtuesCardVices = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<IdentityData>();
  const { charflaws, has_averse, averse_chosen_faction } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section title="Vices" className="PreferencesMenu__Section__Vices">
      {charflaws.map((flaw) => (
        <Box key={flaw.type}>
          <PrefRow.Entry
            value={`${flaw.name}${flaw.warning ? ' (Requires Extra Vice!)' : ''}`}
            onRemove={
              flaw.removable
                ? () => act('toggle_charflaw', { flaw: flaw.type })
                : undefined
            }
          />
          {flaw.picked_choices.map((choice) => (
            <PrefRow.Entry
              key={choice.choice}
              className="PreferencesMenu__Row--indented"
              value={choice.choice}
              onRemove={() =>
                act('charflaw_subchoice', {
                  flaw: flaw.type,
                  task: 'remove',
                  index: choice.index,
                })
              }
            />
          ))}
          {flaw.max_choices > 0 ? (
            <PrefRow.Pick
              className="PreferencesMenu__Row--indented"
              value={
                flaw.picked_choices.length >= flaw.max_choices
                  ? 'Change Options'
                  : 'Pick Option'
              }
              onClick={() => setPopupId('BonusSelect', { flaw: flaw.type })}
            />
          ) : null}
        </Box>
      ))}
      {has_averse ? (
        <PrefRow.Dropdown
          label="Loathed Group"
          options={constantData?.averse_factions ?? []}
          selected={averse_chosen_faction}
          onSelected={(value) => act('charflaw_averse_choice', { value })}
        />
      ) : null}
      <PrefRow.Pick value="Open Menu" onClick={() => setPopupId('CharFlaw')} />
    </Section>
  );
};
