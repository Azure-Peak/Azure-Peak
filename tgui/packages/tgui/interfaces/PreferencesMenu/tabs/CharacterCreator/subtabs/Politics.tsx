import { LabeledListLikeTooltip } from 'pm/components';
import {
  type ConstantData,
  type ConstantEstateRegion,
  type ConstantPoliticalFaction,
  useConstantPrefs,
} from 'pm/constant_data';
import { NavButton, NavStrip } from 'pm/shell/NavButton';
import { type PropsWithChildren, type ReactNode, useState } from 'react';
import { useBackendStrict } from 'tgui/backend';
import { LoadingScreen } from 'tgui/interfaces/common/LoadingScreen';
import { Box, Button, Icon, NoticeBox, Section } from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import type { PoliticsData } from '../data';

const factionLabel = (faction: ConstantPoliticalFaction) =>
  faction.color_name ? `${faction.name} (${faction.color_name})` : faction.name;

const englishList = (items: string[]) =>
  items.length > 1
    ? `${items.slice(0, -1).join(', ')} and ${items[items.length - 1]}`
    : (items[0] ?? '');

const FACTION_HELP =
  "Your faction will always apply to your character. It is always visible to other nobles if you're a noble, but otherwise only to people of the same faction.";

const ESTATE_HELP =
  "Estates will only apply if your character is a noble. Your estate determines which region your character's estate is located in, and determines what kind of tributes in kind you will receive every day / every two day, the gifts you will receive every third dae, and what blockades will affect your income. Foreign estates arrive every other dae and are immune to blockades.";

const LANDLESS = 'landless';

export const SubtabPolitics = () => {
  const [constantData] = useConstantPrefs();
  if (!constantData) {
    return <LoadingScreen label="Loading Politics..." />;
  }
  return (
    <Box className="PreferencesMenu__Politics">
      <FactionSection constantData={constantData} />
      <EstateSection constantData={constantData} />
    </Box>
  );
};

type PoliticsCardProps = PropsWithChildren<{
  title: string;
  help: string;
  buttons: ReactNode;
  list: ReactNode;
  horizontal?: boolean;
}>;

const PoliticsCard = (props: PoliticsCardProps) => {
  const { title, help, buttons, list, horizontal, children } = props;

  return (
    <Section
      fill
      title={
        <LabeledListLikeTooltip tooltip={help}>{title}</LabeledListLikeTooltip>
      }
      buttons={buttons}
    >
      <Box
        className={classes([
          'PreferencesMenu__Politics__Card',
          horizontal && 'PreferencesMenu__Politics__Card--horizontal',
        ])}
      >
        {horizontal ? (
          <NavStrip>{list}</NavStrip>
        ) : (
          <Box className="PreferencesMenu__Politics__List">{list}</Box>
        )}
        <Box className="PreferencesMenu__Politics__Detail">{children}</Box>
      </Box>
    </Section>
  );
};

type PoliticsOptionProps = {
  name: string;
  color?: string;
  viewing: boolean;
  held: boolean;
  variant?: 'tab' | 'rail';
  onView: () => void;
};

const PoliticsOption = (props: PoliticsOptionProps) => {
  const { name, color, viewing, held, variant = 'rail', onView } = props;

  return (
    <NavButton
      accent={color}
      variant={variant}
      selected={viewing}
      onClick={onView}
    >
      {color ? (
        <span
          className="PreferencesMenu__Class__Pip"
          style={{ backgroundColor: color }}
        />
      ) : null}
      {name}
      {held ? <Icon name="check" /> : null}
    </NavButton>
  );
};

const DetailTitle = (props: { name: ReactNode; subtitle?: string }) => (
  <Box className="PreferencesMenu__Politics__Title">
    <span>{props.name}</span>
    {props.subtitle ? <small>{props.subtitle}</small> : null}
  </Box>
);

const DetailFact = (props: PropsWithChildren<{ label: string }>) => (
  <Box className="PreferencesMenu__Politics__Fact">
    <b>{props.label}:</b>
    <span>{props.children}</span>
  </Box>
);

const FactionSection = (props: { constantData: ConstantData }) => {
  const { act, data } = useBackendStrict<PoliticsData>();
  const factions = props.constantData.political_factions;
  const [viewing, setViewing] = useState(data.political_faction);
  const faction = factions.find((f) => f.id === viewing) ?? factions[0];
  const held = factions.find((f) => f.id === data.political_faction);
  const selected = faction.id === data.political_faction;
  const barred = !!faction.psydonite_only && !data.psydonite;
  const heldBarred = !!held?.psydonite_only && !data.psydonite;

  return (
    <PoliticsCard
      horizontal
      title="Political Faction"
      help={FACTION_HELP}
      buttons={
        <>
          <Button
            icon="book"
            style={faction.has_wiki ? undefined : { visibility: 'hidden' }}
            onClick={() => act('open_faction_wiki', { faction_id: faction.id })}
          >
            Wiki
          </Button>
          <Button
            disabled={selected || barred}
            width="150px"
            textAlign="center"
            tooltip={barred ? 'Only Psydonites can join.' : undefined}
            onClick={() =>
              act('set_political_faction', { faction_id: faction.id })
            }
          >
            {selected ? 'Already Selected' : 'Select This Faction'}
          </Button>
        </>
      }
      list={factions.map((f) => (
        <PoliticsOption
          key={f.id}
          variant="tab"
          name={f.name}
          color={f.color}
          viewing={f.id === faction.id}
          held={f.id === data.political_faction}
          onView={() => setViewing(f.id)}
        />
      ))}
    >
      {heldBarred ? (
        <NoticeBox danger>
          {held?.name} only takes Psydonites. You will be Neutral.
        </NoticeBox>
      ) : null}
      <DetailTitle name={factionLabel(faction)} />
      {faction.motto ? (
        <Box italic mt={0.5}>
          &quot;{faction.motto}&quot;
        </Box>
      ) : null}
      {faction.description ? (
        <Box className="PreferencesMenu__Politics__Block">
          {faction.description}
        </Box>
      ) : null}
      <Box className="PreferencesMenu__Politics__Facts">
        {faction.members ? (
          <DetailFact label="Members">{faction.members}</DetailFact>
        ) : null}
        {faction.goals ? (
          <DetailFact label="Goals">{faction.goals}</DetailFact>
        ) : null}
      </Box>
      {faction.forced_by.length ? (
        <Box mt={0.5} color="label">
          Always held by the {englishList(faction.forced_by)}.
        </Box>
      ) : null}
    </PoliticsCard>
  );
};

const EstateSection = (props: { constantData: ConstantData }) => {
  const { act, data } = useBackendStrict<PoliticsData>();
  const routes = props.constantData.estate_routes;
  const realms = props.constantData.estate_realms;
  const [viewing, setViewing] = useState(data.estate_region);

  const entries = [
    ...routes.flatMap((route) =>
      route.subroutes.flatMap((sub) =>
        sub.regions.map((region) => ({
          region,
          label: `${sub.name}, ${route.name}`,
          raid: sub.name,
        })),
      ),
    ),
    ...realms.map((region) => ({
      region,
      label: 'Foreign',
      raid: null as string | null,
    })),
  ];
  const landless = viewing === LANDLESS;
  const found = landless
    ? undefined
    : (entries.find((e) => e.region.id === viewing) ?? entries[0]);
  const viewingId = landless ? LANDLESS : found?.region.id;
  const selected = viewingId === data.estate_region;

  const options = (regions: ConstantEstateRegion[]) =>
    regions.map((region) => (
      <PoliticsOption
        key={region.id}
        name={region.name}
        viewing={region.id === viewingId}
        held={region.id === data.estate_region}
        onView={() => setViewing(region.id)}
      />
    ));

  return (
    <PoliticsCard
      title="Estate"
      help={ESTATE_HELP}
      buttons={
        <Button
          disabled={selected || !viewingId}
          width="150px"
          textAlign="center"
          onClick={() => act('set_estate_region', { region_id: viewingId })}
        >
          {selected ? 'Already Selected' : 'Select This Estate'}
        </Button>
      }
      list={
        <>
          <PoliticsOption
            name="Landless"
            viewing={landless}
            held={data.estate_region === LANDLESS}
            onView={() => setViewing(LANDLESS)}
          />
          {routes.map((route) => (
            <Box key={route.name} mt={1}>
              <Box className="PreferencesMenu__Politics__Group">
                {route.name}
              </Box>
              {route.subroutes.map((sub) => (
                <Box key={sub.name}>
                  <Box className="PreferencesMenu__Politics__Subgroup">
                    {sub.name}
                  </Box>
                  {options(sub.regions)}
                </Box>
              ))}
            </Box>
          ))}
          {realms.length ? (
            <Box mt={1}>
              <Box className="PreferencesMenu__Politics__Group">Foreign</Box>
              {options(realms)}
            </Box>
          ) : null}
        </>
      }
    >
      <DetailTitle
        name={landless ? 'Landless' : found?.region.name}
        subtitle={found?.label}
      />
      {landless ? (
        <Box>
          Landless nobles only receive noble income and gain noble privilege,
          but will not be affected by blockades.
        </Box>
      ) : found ? (
        <>
          <Box className="PreferencesMenu__Politics__Facts">
            {found.region.parcels.length ? (
              <DetailFact label="Parcels">
                {found.region.parcels.join(', ')}
              </DetailFact>
            ) : null}
            {found.region.parcels.length && found.region.occasional.length ? (
              <DetailFact label="Occasionally">
                {found.region.occasional.join(', ')}
              </DetailFact>
            ) : null}
            {found.region.gifts.length ? (
              <DetailFact label="Gifts, every third dae">
                {found.region.gifts.join(', ')}
              </DetailFact>
            ) : null}
          </Box>
          {found.region.description ? (
            <Box className="PreferencesMenu__Politics__Block">
              {found.region.description}
            </Box>
          ) : null}
          <Box className="PreferencesMenu__Politics__Notes">
            {found.region.parcels.length ? (
              <Box>
                {found.raid
                  ? 'You get a random selection of goods mailed to you every dae through the HERMES from your estate.'
                  : 'You get a random selection of goods mailed to you through the HERMES from your estate.'}
              </Box>
            ) : null}
            <Box color="average">
              {found.raid
                ? `A raid on ${found.raid} will hold back estate income, and you will lose the parcel every dae it is not cleared.`
                : `Rent from foreign estates are handled by ${found.region.carrier} who remit it every other dae. Foreign Estates are immune to blockade, but the ATC will collect a third of the rent due to you as their fee for paying you by proxy. Each delivery carries the income, goods and gifts owed since the last.`}
            </Box>
          </Box>
        </>
      ) : null}
    </PoliticsCard>
  );
};
