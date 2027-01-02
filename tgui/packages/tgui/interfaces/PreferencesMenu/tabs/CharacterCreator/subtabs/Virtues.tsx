import {
  KindTitle,
  PrefRow,
  QuirkDetails,
  VirtueDetails,
} from 'pm/components';
import { useConstantPrefs } from 'pm/constant_data';
import { usePopupId } from 'pm/popups';
import { useBackendStrict } from 'tgui/backend';
import { Box, Button, Section } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import type {
  CharFlaw,
  IdentityData,
  QuirkWithMetadata,
  VirtueWithMetadata,
} from '../data';

const hasFreeBonus = ({ virtue }: VirtueWithMetadata) =>
  virtue.picked_choices.length < virtue.max_choices && virtue.next_cost <= 0;

const hasFreeOption = (flaw: CharFlaw) =>
  flaw.picked_choices.length < flaw.max_choices;

type ChoiceButtonProps = {
  open: boolean;
  text: string;
  picked: number;
  max: number;
  onClick: () => void;
};

const ChoiceButton = (props: ChoiceButtonProps) => {
  const { open, text, picked, max, onClick } = props;

  return (
    <Button
      className={classes([
        'PreferencesMenu__Virtues__Bonus',
        open && 'PreferencesMenu__Virtues__Bonus--open',
      ])}
      fluid
      onClick={onClick}
    >
      {text} - {picked}/{max}
    </Button>
  );
};

export const SubtabVirtues = () => {
  const { data } = useBackendStrict<IdentityData>();
  const { quirks, virtues } = data;

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      <Box className="PreferencesMenu__Grid PreferencesMenu__TwoColumn">
        <Box className="PreferencesMenu__Virtues">
          <StatpackCard />
          {virtues.map((virtue) => (
            <VirtueEntry key={virtue.id} entry={virtue} />
          ))}
        </Box>
        <Box className="PreferencesMenu__Virtues">
          {quirks.map((quirk) => (
            <QuirkEntry key={quirk.id} entry={quirk} />
          ))}
          <SubtabVirtuesCardVices />
        </Box>
      </Box>
    </Section>
  );
};

const StatpackCard = () => {
  const [constantData] = useConstantPrefs();
  const { data } = useBackendStrict<IdentityData>();
  const { statpack_name } = data;
  const [, setPopupId] = usePopupId();
  const statpack = Object.values(constantData?.statpacks ?? {}).find(
    (pack) => pack.name === statpack_name,
  );

  return (
    <Section
      title={<KindTitle kind="statpack">Statpack</KindTitle>}
      className="PreferencesMenu__Section__Statpack"
    >
      <PrefRow.Pick
        label="Selected"
        value={statpack_name}
        onClick={() => setPopupId('Statpack')}
      />
      {statpack ? (
        <Box
          className="PreferencesMenu__Virtues__Details"
          // biome-ignore lint/security/noDangerouslySetInnerHtml: text from code
          dangerouslySetInnerHTML={{ __html: statpack.desc }}
        />
      ) : null}
    </Section>
  );
};

export const VirtueEntry = (props: { entry: VirtueWithMetadata }) => {
  const { entry } = props;
  const { act } = useBackendStrict();
  const { id, slot_name, virtue, spawn_error } = entry;
  const [, setPopupId] = usePopupId();
  const [constantData] = useConstantPrefs();
  const constantVirtue = Object.values(constantData?.virtues ?? {}).find(
    ({ name }) => name === virtue.name,
  );

  return (
    <Section
      title={<KindTitle kind="virtue">{slot_name}</KindTitle>}
      className="PreferencesMenu__Section__Virtues"
    >
      <PrefRow.Pick
        label="Selected"
        value={virtue.name}
        warning={
          spawn_error &&
          `This virtue will not be applied on spawn: ${spawn_error}`
        }
        onClick={() => setPopupId('Virtue', { id })}
        extra={
          virtue.tricost > 0 ? (
            <Box inline textColor="var(--p-row-text)">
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
        <ChoiceButton
          open={hasFreeBonus(entry)}
          text={
            virtue.picked_choices.length >= virtue.max_choices
              ? 'Change Bonuses'
              : virtue.next_cost > 0
                ? `Pick Bonus (${virtue.next_cost} TRI)`
                : 'Pick Bonus'
          }
          picked={virtue.picked_choices.length}
          max={virtue.max_choices}
          onClick={() => setPopupId('BonusSelect', { virtue: id })}
        />
      ) : null}
      {constantVirtue ? (
        <Box className="PreferencesMenu__Virtues__Details">
          <VirtueDetails virtue={constantVirtue} />
        </Box>
      ) : null}
    </Section>
  );
};

export const QuirkEntry = (props: { entry: QuirkWithMetadata }) => {
  const { entry } = props;
  const { id, slot_name, quirk, spawn_error } = entry;
  const [, setPopupId] = usePopupId();

  const [constantData] = useConstantPrefs();
  const constantQuirk = Object.values(constantData?.quirks ?? {}).find(
    ({ name }) => name === quirk.name,
  );

  return (
    <Section
      title={<KindTitle kind="quirk">{slot_name}</KindTitle>}
      className="PreferencesMenu__Section__Quirks"
    >
      <PrefRow.Pick
        label="Selected"
        value={quirk.name}
        warning={
          spawn_error &&
          `This quirk will not be applied on spawn: ${spawn_error}`
        }
        onClick={() => setPopupId('Quirk', { id })}
      />
      {constantQuirk ? (
        <Box className="PreferencesMenu__Virtues__Details">
          <QuirkDetails quirk={constantQuirk} />
        </Box>
      ) : null}
    </Section>
  );
};

export const SubtabVirtuesCardVices = () => {
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<IdentityData>();
  const { charflaws, has_averse, averse_chosen_faction } = data;
  const [, setPopupId] = usePopupId();

  return (
    <Section
      title={<KindTitle kind="vice">Vices</KindTitle>}
      className="PreferencesMenu__Section__Vices"
    >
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
            <ChoiceButton
              open={hasFreeOption(flaw)}
              text={
                flaw.picked_choices.length >= flaw.max_choices
                  ? 'Change Options'
                  : 'Pick Option'
              }
              picked={flaw.picked_choices.length}
              max={flaw.max_choices}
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
