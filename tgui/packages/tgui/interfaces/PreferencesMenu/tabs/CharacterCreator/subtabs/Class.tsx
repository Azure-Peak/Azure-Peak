import { LoadingScreen } from 'interfaces/common/LoadingScreen';
import { LabeledListLikeTooltip } from 'pm/components';
import {
  DepartmentEnum,
  getClassDepartment,
  getClassDisplayOrder,
  getClassDisplayTitle,
  useConstantPrefs,
} from 'pm/constant_data';
import { MAX_CLASS_TUTORIAL_LENGTH } from 'pm/constants';
import { usePopupId } from 'pm/popups';
import { NavButton, NavStrip } from 'pm/shell/NavButton';
import { useBackendStrict } from 'tgui/backend';
import {
  Box,
  Button,
  Icon,
  Section,
  Stack,
  Tooltip,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import {
  CLASSAVAIL_COLOR,
  CLASSAVAIL_NAME,
  type Class,
  ClassAvailability,
  type ClassData,
  ClassPreference,
  type IdentityData,
} from '../data';

const PRIORITIES = [
  { level: null, name: 'Off' },
  { level: ClassPreference.JP_LOW, name: 'Low' },
  { level: ClassPreference.JP_MEDIUM, name: 'Medium' },
  { level: ClassPreference.JP_HIGH, name: 'High' },
];

// INSTRUCTIONS FOR DOWNSTREAM: you may need to manage this list yourself
const COLS = [
  [
    DepartmentEnum.NOBLEMEN,
    DepartmentEnum.COURTIERS,
    DepartmentEnum.RETINUE,
    DepartmentEnum.GARRISON,
  ],
  [
    DepartmentEnum.CHURCHMEN,
    DepartmentEnum.INQUISITION,
    DepartmentEnum.BURGHERS,
    DepartmentEnum.NONE,
  ],
  [
    DepartmentEnum.PEASANTS,
    DepartmentEnum.SIDEFOLK,
    DepartmentEnum.WANDERERS,
    DepartmentEnum.ANTAGONIST,
  ],
];

export const SubtabClass = () => {
  const [constantData] = useConstantPrefs();

  if (!constantData) {
    return (
      <Section fill scrollable>
        <LoadingScreen />
      </Section>
    );
  }

  return (
    <Section
      fill
      scrollable
      className="PreferencesMenu__Section__NoChildPadding"
    >
      <ClassHeader />
      <Box className="PreferencesMenu__Class__Columns">
        {COLS.map((col) => (
          <Box key={col[0]} className="PreferencesMenu__Class__Column">
            {col.map((dept) => (
              <Department key={dept} dept={dept} />
            ))}
          </Box>
        ))}
      </Box>
    </Section>
  );
};

const ClassHeader = () => {
  const { act, data } = useBackendStrict<ClassData>();
  const { classes, joblessrole, joblessrole_options } = data;
  const [, setPopupId] = usePopupId();
  const setCount = classes.filter((cls) => cls.subprefs_set).length;

  return (
    <Box className="PreferencesMenu__Class__Header">
      <Box className="PreferencesMenu__Class__Setting">
        <b>If no class is free</b>
        <NavStrip>
          {joblessrole_options.map((value) => (
            <NavButton
              key={value}
              variant="tab"
              selected={value === joblessrole}
              onClick={() => {
                if (value !== joblessrole) {
                  act('select_joblessrole', { value });
                }
              }}
            >
              {value}
            </NavButton>
          ))}
        </NavStrip>
      </Box>
      <Button
        icon="gear"
        onClick={() => setPopupId('ClassPreferences', { job: null })}
      >
        Class Preferences ({setCount} set)
      </Button>
      <LabeledListLikeTooltip tooltip={<PriorityExplanation />}>
        How priorities work
      </LabeledListLikeTooltip>
    </Box>
  );
};

const PriorityExplanation = () => (
  <Stack vertical>
    <Stack.Item>
      This menu selects priority for random role assignment at the start of a
      new round.
    </Stack.Item>
    <Stack.Item>
      Select 1 highest priority class, and any number of medium and low priority
      classes.
    </Stack.Item>
    <Stack.Item>
      Upon the lobby timer ending, everyone who is marked ready will be spawned
      in, in order of priority.
    </Stack.Item>
    <Stack.Item>
      First, high priorities are spawned in, and conflicts (multiple people
      going for the same role over the amount of slots available) are resolved
      via weighted random chance depending on role.
    </Stack.Item>
    <Stack.Item>
      Then medium priorities undergo the same, then low priority.
    </Stack.Item>
    <Stack.Item>
      If after this you still have not been assigned a class, the fallback
      option you pick under &quot;If no class is free&quot; will be done.
    </Stack.Item>
  </Stack>
);

const DEPARTMENTS: Record<DepartmentEnum, { name: string; color?: string }> = {
  [DepartmentEnum.NOBLEMEN]: { name: 'Nobles', color: '#af3eb9' },
  [DepartmentEnum.COURTIERS]: { name: 'Courtiers', color: '#7c0072' },
  [DepartmentEnum.RETINUE]: { name: 'Retinue', color: '#0cb3e6' },
  [DepartmentEnum.GARRISON]: { name: 'Garrison', color: '#123fd3' },
  [DepartmentEnum.CHURCHMEN]: { name: 'Church', color: '#d1ce00' },
  [DepartmentEnum.BURGHERS]: { name: 'Burghers', color: '#c88544' },
  [DepartmentEnum.INQUISITION]: { name: 'Inquisition', color: '#cecece' },
  [DepartmentEnum.PEASANTS]: { name: 'Peasants', color: '#5e4017' },
  [DepartmentEnum.SIDEFOLK]: { name: 'Sidefolk', color: '#525252' },
  [DepartmentEnum.WANDERERS]: { name: 'Wanderers', color: 'rgb(0, 119, 0)' },
  [DepartmentEnum.ANTAGONIST]: { name: 'Antags', color: 'rgb(207, 6, 6)' },
  [DepartmentEnum.NONE]: { name: 'Other' },
};

const DepartmentTitle = (props: { dept: DepartmentEnum }) => {
  const { name, color } = DEPARTMENTS[props.dept];

  return (
    <>
      <Box
        as="span"
        className="PreferencesMenu__Class__Pip"
        style={{ backgroundColor: color }}
      />
      {name}
    </>
  );
};

export const Department = (props: { dept: DepartmentEnum }) => {
  const { dept } = props;
  const [constantData] = useConstantPrefs();
  const { data } = useBackendStrict<ClassData>();
  const { classes } = data;

  if (!constantData) {
    return (
      <Section title={<DepartmentTitle dept={dept} />}>
        <LoadingScreen />
      </Section>
    );
  }

  const classes_to_show = classes.filter(
    (cls) => getClassDepartment(constantData, cls.title) === dept,
  );
  classes_to_show.sort(
    (a, b) =>
      getClassDisplayOrder(constantData, a.title) -
      getClassDisplayOrder(constantData, b.title),
  );

  if (!classes_to_show.length) {
    return null;
  }

  return (
    <Section title={<DepartmentTitle dept={dept} />}>
      {classes_to_show.map((cls) => (
        <ClassEntry key={cls.title} cls={cls} />
      ))}
    </Section>
  );
};

export const ClassEntry = (props: { cls: Class }) => {
  const { cls } = props;

  return (
    <Box className="PreferencesMenu__Class__Entry">
      <ClassTitle cls={cls} />
      <ClassPreferencesButton cls={cls} />
      {cls.unavailable ? (
        <UnavailableExplanation cls={cls} />
      ) : (
        <PriorityPicker cls={cls} />
      )}
    </Box>
  );
};

const ClassPreferencesButton = (props: { cls: Class }) => {
  const { cls } = props;
  const [constantData] = useConstantPrefs();
  const [, setPopupId] = usePopupId();

  if (!constantData?.classes[cls.title].has_subprefs) {
    return null;
  }

  return (
    <Tooltip
      content={
        cls.subprefs_set
          ? 'Class preferences (set)'
          : 'Class preferences (not set)'
      }
    >
      <button
        type="button"
        aria-label={`${cls.title} preferences`}
        className={classes([
          'PreferencesMenu__Class__Gear',
          cls.subprefs_set && 'PreferencesMenu__Class__Gear--set',
        ])}
        onClick={() => setPopupId('ClassPreferences', { job: cls.title })}
      >
        <Icon name="gear" />
      </button>
    </Tooltip>
  );
};

export const UnavailableExplanation = (props: { cls: Class }) => {
  const { cls } = props;
  const { act } = useBackendStrict();
  const { unavailable, unavailable_details } = cls;

  return (
    <Box
      className="PreferencesMenu__Class__Locked"
      textColor={CLASSAVAIL_COLOR[unavailable]}
    >
      <Tooltip content={unavailable_details}>
        <span
          className={
            unavailable_details
              ? 'PreferencesMenu__Class__Locked__Reason'
              : undefined
          }
        >
          {CLASSAVAIL_NAME[unavailable]}
        </span>
      </Tooltip>
      {unavailable === ClassAvailability.UNAVAILABLE_BANNED ? (
        <Button
          color="bad"
          onClick={() => act('bancheck', { bancheck: cls.title })}
        >
          Why?
        </Button>
      ) : null}
    </Box>
  );
};

const PriorityPicker = (props: { cls: Class }) => {
  const { cls } = props;
  const { act } = useBackendStrict();
  const current = cls.pref || null;
  const currentName = PRIORITIES[current ?? 0].name;

  return (
    <Box className="PreferencesMenu__Class__Priorities">
      <span
        className={classes([
          'PreferencesMenu__Class__Level',
          !current && 'PreferencesMenu__Class__Level--off',
        ])}
      >
        {currentName}
      </span>
      {PRIORITIES.map(({ level, name }) => (
        <button
          key={name}
          type="button"
          aria-label={`${cls.title} priority: ${name}`}
          aria-pressed={level === current}
          data-hint={name}
          className={classes([
            'PreferencesMenu__Class__Priority',
            `PreferencesMenu__Class__Priority--${name.toLowerCase()}`,
            level === current && 'PreferencesMenu__Class__Priority--selected',
          ])}
          onClick={() => {
            if (level !== current) {
              act('set_job_preference', { job: cls.title, level });
            }
          }}
        />
      ))}
    </Box>
  );
};

/// This is a little helper that will shorten text to limit, but not cut off words
const smartCut = (text: string, limit: number) => {
  if (!limit || text.length <= limit) {
    return text;
  }

  let i = limit;
  let searcher: string = text.charAt(i);
  while (searcher !== '' && searcher !== ' ') {
    i += 1;
    searcher = text.charAt(i);
  }

  return text.substring(0, i);
};

export const ClassTitle = (props: { cls: Class }) => {
  const { cls } = props;
  const [constantData] = useConstantPrefs();
  const { act, data } = useBackendStrict<ClassData & IdentityData>();
  const { titles_pref } = data;
  const [, setPopupId] = usePopupId();

  if (!constantData) {
    return (
      <Box inline>
        <Icon color="blue" name="toolbox" spin />
      </Box>
    );
  }

  const constClass = constantData.classes[cls.title];

  return (
    <Tooltip
      content={
        <Stack vertical>
          <Stack.Item bold>
            {getClassDisplayTitle(constantData, cls.title, titles_pref)}
          </Stack.Item>
          <Stack.Item italic fontSize={0.9}>
            Left-click to see subclass details!
          </Stack.Item>
          {constClass.has_subprefs ? (
            <Stack.Item italic fontSize={0.9}>
              Right-click to see class-specific preferences!
            </Stack.Item>
          ) : null}
          <Stack.Item>
            <Stack align="">
              <Stack.Item>Slots: {cls.spawn_positions}</Stack.Item>
              <Stack.Divider />
              <Stack.Item>
                RCP: {constClass.round_contrib_points || 0}
              </Stack.Item>
            </Stack>
          </Stack.Item>
          <Stack.Item>
            {constClass.tutorial.length > MAX_CLASS_TUTORIAL_LENGTH ? (
              <Box>
                {smartCut(constClass.tutorial, MAX_CLASS_TUTORIAL_LENGTH)}
                <Box inline fontSize={0.9}>
                  ...
                </Box>
                <Box italic fontSize={0.9}>
                  [Read the full tutorial in the subclass menu.]
                </Box>
              </Box>
            ) : (
              constClass.tutorial
            )}
          </Stack.Item>
        </Stack>
      }
    >
      <button
        type="button"
        className={classes([
          'PreferencesMenu__Class__Name',
          // Review if this is obvious enough or if it should always be underlined
          constClass.class_setup_examine &&
            'PreferencesMenu__Class__Name--examine',
          cls.unavailable && 'PreferencesMenu__Class__Name--locked',
        ])}
        onClick={() => act('explainjob', { job: cls.title })}
        onContextMenu={(e) => {
          e.preventDefault();
          if (constClass.has_subprefs) {
            setPopupId('ClassPreferences', { job: cls.title });
          }
        }}
      >
        {getClassDisplayTitle(constantData, cls.title, titles_pref)}
      </button>
    </Tooltip>
  );
};
