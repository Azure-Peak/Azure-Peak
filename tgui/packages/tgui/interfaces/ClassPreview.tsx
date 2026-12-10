import { type CSSProperties, type ReactNode, useState } from 'react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { sanitizeText } from '../sanitize';
import {
  FONT_BODY,
  FONT_SMALL,
  INK_FAINT,
  INK_SOFT,
  PARCHMENT_SHADOW,
  pageStyle,
  rulerStyle,
  SEAL_AMBER,
  SEAL_BLUE,
  SEAL_GREEN,
  SEAL_RED,
  TITLE,
  TITLE_FONT,
  titleStyle,
  tocLinkStyle,
} from './common/parchment';

type Stat = { name: string; value: number };
type Skill = { name: string; rank: number; level: string; combat: boolean };
type Trait = { name: string; desc: string | null };
type Spell = { name: string; desc: string | null };
type ChoiceOption = { name: string; summary: string | null };
type Choice = { name: string; desc: string | null; options: ChoiceOption[] };

type Aspects = {
  mastery: boolean;
  major: number | null;
  minor: number | null;
  utilities: number | null;
  innate: string[];
  unlocked: string[];
  traditions: string[];
};

type AgeMod = {
  age: string;
  stats: Stat[];
  skills: Skill[];
  minor: number;
  utilities: number;
};

type ClassEntry = {
  name: string;
  category: string | null;
  tutorial: string | null;
  slots: number;
  slots_taken: number;
  stats: Stat[];
  stat_ceilings: Stat[];
  traits: Trait[];
  skills: Skill[];
  languages: string[];
  spells: Spell[];
  virtues: string[];
  stashed_items: string[];
  aspects: Aspects | null;
  age_mod: AgeMod | null;
  choices: Choice[];
  extra_context: string | null;
};

type JobEntry = {
  title: string;
  tutorial: string | null;
  stats: Stat[];
  stat_ceilings: Stat[];
  traits: Trait[];
  obscured?: string;
};

type Data = {
  title: string;
  job: JobEntry | null;
  classes: ClassEntry[];
  selected: string | null;
};

const JOB_PAGE = '';

const STAT_ABBREVIATIONS: Record<string, string> = {
  Strength: 'STR',
  Perception: 'PER',
  Intelligence: 'INT',
  Constitution: 'CON',
  Willpower: 'WIL',
  Speed: 'SPD',
  Fortune: 'FOR',
};

const noteStyle: CSSProperties = {
  color: INK_SOFT,
  fontSize: FONT_SMALL,
  fontStyle: 'italic',
};

const labelStyle: CSSProperties = {
  color: SEAL_AMBER,
  fontSize: FONT_SMALL,
  fontWeight: 'bold',
  textTransform: 'uppercase',
  letterSpacing: '0.05em',
  borderBottom: `1px solid ${PARCHMENT_SHADOW}`,
  margin: '6px 0 2px 0',
};

const navHeaderStyle: CSSProperties = {
  ...labelStyle,
  borderBottom: 'none',
  margin: 0,
  padding: '6px 8px 0 8px',
};

const navLinkStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  fontSize: FONT_BODY,
  padding: '2px 8px',
});

const nameStyle: CSSProperties = {
  fontFamily: TITLE_FONT,
  color: TITLE,
  fontSize: '20px',
  fontWeight: 'bold',
};

const rowStyle: CSSProperties = {
  display: 'flex',
  justifyContent: 'space-between',
  gap: '8px',
  borderBottom: `1px dashed ${PARCHMENT_SHADOW}`,
};

const LEVEL_STYLES: CSSProperties[] = [
  { color: INK_FAINT },
  { color: INK_FAINT, fontSize: FONT_SMALL },
  { color: INK_SOFT },
  { color: SEAL_BLUE },
  { color: SEAL_BLUE, fontWeight: 'bold' },
  { color: SEAL_AMBER, fontWeight: 'bold' },
  { color: SEAL_GREEN, fontWeight: 'bold' },
];

const levelStyle = (rank: number) =>
  LEVEL_STYLES[Math.max(0, Math.min(rank, LEVEL_STYLES.length - 1))];

const signed = (value: number) => (value > 0 ? `+${value}` : `${value}`);

const abbreviate = (name: string) => STAT_ABBREVIATIONS[name] || name;

const sortSkills = (skills: Skill[]) =>
  [...skills].sort(
    (a, b) =>
      Number(b.combat) - Number(a.combat) ||
      b.rank - a.rank ||
      a.name.localeCompare(b.name),
  );

const Block = (props: { label: string; children: ReactNode }) => (
  <>
    <div style={labelStyle}>{props.label}</div>
    {props.children}
  </>
);

const StatLine = (props: { stats: Stat[]; limits?: boolean; end?: boolean }) => (
  <div
    style={{
      display: 'flex',
      flexWrap: 'wrap',
      justifyContent: props.end ? 'flex-end' : 'flex-start',
      gap: '0 10px',
      ...(props.limits ? { color: INK_SOFT, fontSize: FONT_SMALL } : {}),
    }}
  >
    {!!props.limits && <span>Max</span>}
    {props.stats.map((stat) => (
      <span key={stat.name} title={stat.name}>
        {abbreviate(stat.name)}{' '}
        <b
          style={{
            color: props.limits
              ? undefined
              : stat.value < 0
                ? SEAL_RED
                : SEAL_GREEN,
          }}
        >
          {props.limits ? stat.value : signed(stat.value)}
        </b>
      </span>
    ))}
  </div>
);

const Header = (props: {
  name: string;
  meta?: string;
  stats: Stat[];
  limits: Stat[];
  tutorial: string | null;
}) => (
  <>
    <div
      style={{
        display: 'flex',
        flexWrap: 'wrap',
        alignItems: 'flex-start',
        columnGap: '12px',
      }}
    >
      <div>
        <span style={nameStyle}>{props.name}</span>
        {!!props.meta && (
          <span style={{ ...noteStyle, marginLeft: '8px' }}>{props.meta}</span>
        )}
      </div>
      <div style={{ marginLeft: 'auto', paddingTop: '4px' }}>
        {props.stats.length > 0 && <StatLine stats={props.stats} end />}
        {props.limits.length > 0 && <StatLine stats={props.limits} limits end />}
      </div>
    </div>
    {!!props.tutorial && (
      <div style={{ fontStyle: 'italic', marginTop: '2px' }}>
        {decodeHtmlEntities(props.tutorial)}
      </div>
    )}
    <hr style={{ ...rulerStyle, margin: '6px 0 2px 0' }} />
  </>
);

const SkillTable = (props: { skills: Skill[]; wide?: boolean }) => (
  <div
    style={{
      display: 'grid',
      gridTemplateColumns: props.wide ? '1fr 1fr' : '1fr',
      columnGap: '16px',
    }}
  >
    {sortSkills(props.skills).map((skill) => (
      <div key={skill.name} style={rowStyle}>
        <span>{skill.name}</span>
        <span style={levelStyle(skill.rank)}>{skill.level}</span>
      </div>
    ))}
  </div>
);

const TraitRow = (props: { trait: Trait }) => {
  const { trait } = props;
  const [open, setOpen] = useState(false);
  if (!trait.desc) {
    return <div>{trait.name}</div>;
  }
  return (
    <div>
      <div style={{ cursor: 'pointer' }} onClick={() => setOpen(!open)}>
        {trait.name}{' '}
        <span style={{ color: INK_FAINT }}>{open ? '▾' : '▸'}</span>
      </div>
      {open && (
        <div style={{ ...noteStyle, paddingLeft: '10px' }}>
          {decodeHtmlEntities(trait.desc)}
        </div>
      )}
    </div>
  );
};

const TraitList = (props: { traits: Trait[] }) => (
  <>
    {props.traits.map((trait) => (
      <TraitRow key={trait.name} trait={trait} />
    ))}
  </>
);

const SpellRow = (props: { spell: Spell }) => {
  const { spell } = props;
  const [open, setOpen] = useState(false);
  if (!spell.desc) {
    return <div>{spell.name}</div>;
  }
  return (
    <div>
      <div style={{ cursor: 'pointer' }} onClick={() => setOpen(!open)}>
        {spell.name}{' '}
        <span style={{ color: INK_FAINT }}>{open ? '▾' : '▸'}</span>
      </div>
      {open && (
        <div
          style={{ ...noteStyle, paddingLeft: '10px' }}
          // biome-ignore lint/security/noDangerouslySetInnerHtml: sanitized
          dangerouslySetInnerHTML={{ __html: sanitizeText(spell.desc) }}
        />
      )}
    </div>
  );
};

const ChoiceList = (props: { choices: Choice[] }) => (
  <>
    {props.choices.map((choice) => {
      if (!choice.options.some((option) => !!option.summary)) {
        return (
          <div key={choice.name}>
            <b>{choice.name}:</b>{' '}
            {choice.options.map((option) => option.name).join(', ')}
            {!!choice.desc && <div style={noteStyle}>{choice.desc}</div>}
          </div>
        );
      }
      return (
        <div key={choice.name}>
          <b>{choice.name}</b>
          {!!choice.desc && <span style={noteStyle}> - {choice.desc}</span>}
          {choice.options.map((option) => (
            <div key={option.name} style={{ paddingLeft: '10px' }}>
              {option.name}
              {!!option.summary && (
                <span style={noteStyle}> - {option.summary}</span>
              )}
            </div>
          ))}
        </div>
      );
    })}
  </>
);

const AspectList = (props: { aspects: Aspects }) => {
  const { aspects } = props;
  const counts = [
    aspects.mastery && 'Mastery',
    !!aspects.major && `Major ${aspects.major}`,
    !!aspects.minor && `Minor ${aspects.minor}`,
    !!aspects.utilities && `Utility ${aspects.utilities}`,
  ].filter(Boolean);
  return (
    <>
      {counts.length > 0 && <div>{counts.join(' · ')}</div>}
      {aspects.innate.length > 0 && (
        <div>Innate: {aspects.innate.join(', ')}</div>
      )}
      {aspects.unlocked.length > 0 && (
        <div>Unlocked: {aspects.unlocked.join(', ')}</div>
      )}
      {aspects.traditions.length > 0 && (
        <div>Tradition: {aspects.traditions.join(', ')}</div>
      )}
    </>
  );
};

const AgeModBlock = (props: { mod: AgeMod }) => {
  const { mod } = props;
  const extras = [
    !!mod.minor && `Minor aspects +${mod.minor}`,
    !!mod.utilities && `Utility +${mod.utilities}`,
  ].filter(Boolean);
  return (
    <>
      {mod.stats.length > 0 && <StatLine stats={mod.stats} />}
      {mod.skills.length > 0 && (
        <div>
          {sortSkills(mod.skills).map((skill, index) => (
            <span key={skill.name}>
              {index > 0 && ', '}
              {skill.name}{' '}
              <span style={levelStyle(skill.rank)}>{skill.level}</span>
            </span>
          ))}
        </div>
      )}
      {extras.length > 0 && <div>{extras.join(' · ')}</div>}
    </>
  );
};

const mergeTraits = (...lists: Trait[][]) => {
  const merged: Trait[] = [];
  for (const list of lists) {
    for (const trait of list) {
      if (!merged.some((other) => other.name === trait.name)) {
        merged.push(trait);
      }
    }
  }
  return merged;
};

const slotText = (entry: ClassEntry) => {
  if (entry.slots < 0) {
    return null;
  }
  if (entry.slots_taken >= entry.slots) {
    return 'Full';
  }
  return `${entry.slots_taken}/${entry.slots} taken`;
};

const ClassPage = (props: { entry: ClassEntry; job: JobEntry | null }) => {
  const { entry, job } = props;
  const meta = [entry.category, slotText(entry)].filter(Boolean).join(' · ');
  const limits = entry.stat_ceilings.length
    ? entry.stat_ceilings
    : job?.stat_ceilings || [];
  const traits = mergeTraits(entry.traits, job?.traits || []);
  const blocks: ReactNode[] = [];
  if (traits.length > 0) {
    blocks.push(
      <Block key="traits" label="Traits">
        <TraitList traits={traits} />
      </Block>,
    );
  }
  if (entry.choices.length > 0) {
    blocks.push(
      <Block key="choices" label="Choices">
        <ChoiceList choices={entry.choices} />
      </Block>,
    );
  }
  if (entry.aspects) {
    blocks.push(
      <Block key="magic" label="Magic">
        <AspectList aspects={entry.aspects} />
      </Block>,
    );
  }
  if (entry.spells.length > 0) {
    blocks.push(
      <Block key="spells" label="Spells">
        {entry.spells.map((spell) => (
          <SpellRow key={spell.name} spell={spell} />
        ))}
      </Block>,
    );
  }
  const lists: [string, string[]][] = [
    ['Virtues', entry.virtues],
    ['Languages', entry.languages],
    ['Stashed', entry.stashed_items],
  ];
  for (const [label, items] of lists) {
    if (items.length > 0) {
      blocks.push(
        <Block key={label} label={label}>
          {items.join(', ')}
        </Block>,
      );
    }
  }
  if (entry.age_mod) {
    blocks.push(
      <Block key="age" label={`If ${entry.age_mod.age}`}>
        <AgeModBlock mod={entry.age_mod} />
      </Block>,
    );
  }
  if (entry.extra_context) {
    blocks.push(
      <Block key="notes" label="Notes">
        {decodeHtmlEntities(entry.extra_context)}
      </Block>,
    );
  }
  const hasSkills = entry.skills.length > 0;
  const split = hasSkills && blocks.length > 0;
  return (
    <>
      <Header
        name={entry.name}
        meta={meta}
        stats={entry.stats}
        limits={limits}
        tutorial={entry.tutorial}
      />
      <div
        style={{
          display: 'grid',
          gridTemplateColumns: split ? '1fr 230px' : '1fr',
          columnGap: '14px',
        }}
      >
        {blocks.length > 0 && <div>{blocks}</div>}
        {hasSkills && (
          <div
            style={
              split
                ? {
                    borderLeft: `1px solid ${PARCHMENT_SHADOW}`,
                    paddingLeft: '12px',
                  }
                : undefined
            }
          >
            <Block label="Skills">
              <SkillTable skills={entry.skills} wide={!split} />
            </Block>
          </div>
        )}
      </div>
    </>
  );
};

const JobPage = (props: { job: JobEntry }) => {
  const { job } = props;
  return (
    <>
      <Header
        name={job.title}
        stats={job.stats}
        limits={job.stat_ceilings}
        tutorial={job.tutorial}
      />
      {job.traits.length > 0 && (
        <Block label="Traits">
          <TraitList traits={job.traits} />
        </Block>
      )}
    </>
  );
};

const ObscuredPage = (props: { job: JobEntry }) => (
  <>
    <div style={titleStyle}>{props.job.title}</div>
    <div
      style={{ textAlign: 'center', whiteSpace: 'pre-line', margin: '16px 0' }}
    >
      {props.job.obscured}
    </div>
    <div style={{ textAlign: 'center', fontWeight: 'bold' }}>
      STR, WIL, CON, PER, INT, FOR: ???
    </div>
  </>
);

export const ClassPreview = () => {
  const { data } = useBackend<Data>();
  const { title, job, classes = [], selected } = data;

  const [page, setPage] = useState<string>(
    selected || classes[0]?.name || JOB_PAGE,
  );

  const groups: [string, ClassEntry[]][] = [];
  for (const entry of classes) {
    const category = entry.category || 'Subclasses';
    const group = groups.find(([name]) => name === category);
    if (group) {
      group[1].push(entry);
    } else {
      groups.push([category, [entry]]);
    }
  }

  const current = classes.find((entry) => entry.name === page);
  const showNav = classes.length > 1;

  let body: ReactNode;
  if (job?.obscured) {
    body = <ObscuredPage job={job} />;
  } else if (current) {
    body = <ClassPage key={current.name} entry={current} job={job} />;
  } else if (job) {
    body = <JobPage job={job} />;
  }

  return (
    <Window title={title} width={780} height={640} theme="parchment">
      <Window.Content>
        <div style={{ display: 'flex', height: '100%' }}>
          {showNav && !job?.obscured && (
            <div
              style={{
                flex: '0 0 150px',
                overflowY: 'auto',
                borderRight: `1px solid ${INK_FAINT}`,
              }}
            >
              {groups.map(([category, entries]) => (
                <div key={category}>
                  <div style={navHeaderStyle}>{category}</div>
                  {entries.map((entry) => (
                    <button
                      key={entry.name}
                      type="button"
                      className="toc-link"
                      style={navLinkStyle(page === entry.name)}
                      onClick={() => setPage(entry.name)}
                    >
                      {entry.name}
                    </button>
                  ))}
                </div>
              ))}
            </div>
          )}
          <div style={{ flex: 1, overflowY: 'auto' }}>
            <div
              style={{ ...pageStyle, padding: '10px 16px', lineHeight: 1.4 }}
            >
              {body}
              <hr style={{ ...rulerStyle, margin: '10px 0 4px 0' }} />
              <div style={noteStyle}>
                This information is not all-encompassing. Many classes have
                other quirks and skills that define them.
              </div>
            </div>
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
