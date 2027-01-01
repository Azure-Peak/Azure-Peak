import { type CSSProperties, type ReactNode, useState } from 'react';
import { classes as classNames } from 'tgui-core/react';
import { decodeHtmlEntities } from 'tgui-core/string';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { sanitizeText } from '../sanitize';
import {
  FONT_SMALL,
  INK_FAINT,
  INK_SOFT,
  pageStyle,
  SEAL_AMBER,
  SEAL_BLUE,
  SEAL_GREEN,
  SEAL_RED,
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

export type ClassEntry = {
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

export type JobEntry = {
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

const navLinkStyle = (active: boolean): CSSProperties => ({
  ...tocLinkStyle(active),
  padding: '3px 12px',
});

const rowStyle: CSSProperties = {
  display: 'flex',
  justifyContent: 'space-between',
  gap: '8px',
  margin: '0 -12px',
  padding: '2px 12px',
};

const expandStyle: CSSProperties = {
  display: 'block',
  width: '100%',
  padding: 0,
  border: 'none',
  background: 'none',
  color: 'inherit',
  font: 'inherit',
  textAlign: 'left',
  cursor: 'pointer',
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
    <div className="Parchment__Header">{props.label}</div>
    {props.children}
  </>
);

const StatLine = (props: { stats: Stat[]; limits?: boolean }) => (
  <div
    style={{
      display: 'flex',
      flexWrap: 'wrap',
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
  name?: string;
  meta?: string;
  stats: Stat[];
  limits: Stat[];
  tutorial: string | null;
}) => (
  <div className="Parchment__Sheet Parchment__Card">
    {!!props.name && (
      <div
        className="Parchment__Header"
        style={{ display: 'flex', alignItems: 'baseline', gap: '12px' }}
      >
        <span style={{ flex: 1 }}>{props.name}</span>
        {!!props.meta && (
          <span style={{ ...noteStyle, fontWeight: 'normal' }}>
            {props.meta}
          </span>
        )}
      </div>
    )}
    {props.stats.length > 0 && <StatLine stats={props.stats} />}
    {props.limits.length > 0 && <StatLine stats={props.limits} limits />}
    {!!props.tutorial && (
      <div style={{ fontStyle: 'italic', marginTop: '4px' }}>
        {decodeHtmlEntities(props.tutorial)}
      </div>
    )}
  </div>
);

const SkillTable = (props: { skills: Skill[] }) => (
  <div className="Parchment__Rows">
    {sortSkills(props.skills).map((skill) => (
      <div key={skill.name} style={rowStyle}>
        <span>{skill.name}</span>
        <span style={levelStyle(skill.rank)}>{skill.level}</span>
      </div>
    ))}
  </div>
);

const Expandable = (props: { name: string; children: ReactNode }) => {
  const [open, setOpen] = useState(false);

  return (
    <div>
      <button type="button" style={expandStyle} onClick={() => setOpen(!open)}>
        {props.name}{' '}
        <span style={{ color: INK_FAINT }}>{open ? '▾' : '▸'}</span>
      </button>
      {open && (
        <div style={{ ...noteStyle, paddingLeft: '10px' }}>
          {props.children}
        </div>
      )}
    </div>
  );
};

const TraitList = (props: { traits: Trait[] }) => (
  <>
    {props.traits.map((trait) =>
      trait.desc ? (
        <Expandable key={trait.name} name={trait.name}>
          {decodeHtmlEntities(trait.desc)}
        </Expandable>
      ) : (
        <div key={trait.name}>{trait.name}</div>
      ),
    )}
  </>
);

const SpellRow = (props: { spell: Spell }) => {
  const { spell } = props;
  if (!spell.desc) {
    return <div>{spell.name}</div>;
  }
  return (
    <Expandable name={spell.name}>
      <div
        // biome-ignore lint/security/noDangerouslySetInnerHtml: sanitized
        dangerouslySetInnerHTML={{ __html: sanitizeText(spell.desc) }}
      />
    </Expandable>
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

export const slotText = (entry: ClassEntry) => {
  if (entry.slots < 0) {
    return 'Unlimited Slots';
  }
  if (entry.slots_taken >= entry.slots) {
    return 'Full';
  }
  return `${entry.slots_taken}/${entry.slots} taken`;
};

export const ClassPage = (props: {
  children?: ReactNode;
  entry: ClassEntry;
  hideSlots?: boolean;
  job: JobEntry | null;
  title: string;
}) => {
  const { children, entry, hideSlots, job, title } = props;
  const meta = [entry.category, !hideSlots && slotText(entry)]
    .filter(Boolean)
    .join(' · ');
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
  return (
    <>
      <Header
        name={entry.name === title && !meta ? undefined : entry.name}
        meta={meta}
        stats={entry.stats}
        limits={limits}
        tutorial={entry.tutorial}
      />
      {children}
      <div style={{ display: 'flex', alignItems: 'flex-start', gap: '10px' }}>
        {blocks.length > 0 && (
          <div
            className="Parchment__Sheet Parchment__Card"
            style={{ flex: 1, minWidth: 0 }}
          >
            {blocks}
          </div>
        )}
        {hasSkills && (
          <div
            className="Parchment__Sheet Parchment__Card"
            style={{ flex: blocks.length > 0 ? '0 0 240px' : 1 }}
          >
            <Block label="Skills">
              <SkillTable skills={entry.skills} />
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
        stats={job.stats}
        limits={job.stat_ceilings}
        tutorial={job.tutorial}
      />
      {job.traits.length > 0 && (
        <div className="Parchment__Sheet Parchment__Card">
          <Block label="Traits">
            <TraitList traits={job.traits} />
          </Block>
        </div>
      )}
    </>
  );
};

const ObscuredPage = (props: { job: JobEntry }) => (
  <div
    className="Parchment__Sheet Parchment__Card"
    style={{ textAlign: 'center' }}
  >
    <div style={{ whiteSpace: 'pre-line', margin: '6px 0 16px' }}>
      {props.job.obscured}
    </div>
    <div style={{ fontWeight: 'bold' }}>STR, WIL, CON, PER, INT, FOR: ???</div>
  </div>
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
  const showNav = classes.length > 1 && !job?.obscured;

  let body: ReactNode;
  if (job?.obscured) {
    body = <ObscuredPage job={job} />;
  } else if (current) {
    body = <ClassPage entry={current} job={job} title={title} />;
  } else if (job) {
    body = <JobPage job={job} />;
  }

  return (
    <Window title={title} width={820} height={660} theme="parchment">
      <Window.Content>
        <div
          style={{
            ...pageStyle,
            height: '100%',
            padding: '8px 12px',
            display: 'flex',
            gap: '10px',
            lineHeight: 1.4,
          }}
        >
          {showNav && (
            <div className="Parchment__Rail">
              <div className="Parchment__Sheet Parchment__Scroll">
                {groups.map(([category, entries]) => (
                  <div key={category}>
                    <div className="Parchment__Header">{category}</div>
                    {entries.map((entry, index) => (
                      <button
                        key={entry.name}
                        type="button"
                        className={classNames([
                          'toc-link',
                          index % 2 === 0 && 'Parchment__Row--odd',
                        ])}
                        style={navLinkStyle(page === entry.name)}
                        onClick={() => setPage(entry.name)}
                      >
                        {entry.name}
                      </button>
                    ))}
                  </div>
                ))}
              </div>
              <div className="Parchment__Figure Parchment__Figure--archer" />
            </div>
          )}
          <div
            key={page}
            className="Parchment__Page"
            style={{
              flex: 1,
              minWidth: 0,
              overflowY: 'auto',
              scrollbarGutter: showNav ? 'stable' : undefined,
            }}
          >
            <div style={{ flexShrink: 0 }}>
              {body}
              <div className="Parchment__Note" style={noteStyle}>
                This information is not all-encompassing. Many classes have
                other quirks and skills that define them.
              </div>
            </div>
            {!showNav && (
              <div className="Parchment__Figure Parchment__Figure--foot Parchment__Figure--archer" />
            )}
          </div>
        </div>
      </Window.Content>
    </Window>
  );
};
