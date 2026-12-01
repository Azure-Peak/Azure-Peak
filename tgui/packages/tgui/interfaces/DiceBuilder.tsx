import { useState } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import {
  Box,
  Button,
  Dropdown,
  Input,
  Section,
  Stack,
} from 'tgui-core/components';
import { classes } from 'tgui-core/react';
import { DiceIcon } from './common/DiceIcon';
import { godClass } from './common/statGods';

// Any other number of faces is set with the stepper.
const COMMON_SIDES = [4, 6, 8, 10, 12, 20, 100];

type StatOption = {
  name: string;
  key: string;
  code: string;
};

type SkillOption = {
  name: string;
  path: string;
};

type Data = {
  title: string;
  allowDifficulty: boolean;
  stats: StatOption[];
  skills: SkillOption[];
  maxCount: number;
  maxSides: number;
  maxBonus: number;
};

type StepperProps = {
  value: number;
  min: number;
  max: number;
  autoFocus?: boolean;
  onChange: (value: number) => void;
};

/** Anything out of range is put right on blur. */
function Stepper(props: StepperProps) {
  const { value, min, max, onChange } = props;
  // Half-typed text, such as a lone minus. Null when not typing.
  const [draft, setDraft] = useState<string | null>(null);

  const clamp = (number: number) => Math.min(max, Math.max(min, number));

  function type(text: string) {
    if (!(min < 0 ? /^-?\d*$/ : /^\d*$/).test(text)) {
      return;
    }
    setDraft(text);
    const number = Number.parseInt(text, 10);
    if (Number.isInteger(number) && number >= min && number <= max) {
      onChange(number);
    }
  }

  function finish(text: string) {
    const number = Number.parseInt(text, 10);
    onChange(Number.isInteger(number) ? clamp(number) : clamp(value));
    setDraft(null);
  }

  return (
    <Box className="DiceBuilder__Stepper">
      <Button
        icon="minus"
        disabled={value <= min}
        onClick={() => {
          setDraft(null);
          onChange(clamp(value - 1));
        }}
      />
      <Input
        className="DiceBuilder__Field"
        value={draft ?? String(value)}
        autoFocus={props.autoFocus}
        autoSelect={props.autoFocus}
        onChange={type}
        onEnter={finish}
        onBlur={finish}
      />
      <Button
        icon="plus"
        disabled={value >= max}
        onClick={() => {
          setDraft(null);
          onChange(clamp(value + 1));
        }}
      />
    </Box>
  );
}

function Row(props: { label: string; children: React.ReactNode }) {
  return (
    <Box className="DiceBuilder__Row">
      <Box className="DiceBuilder__Label">{props.label}</Box>
      <Box className="DiceBuilder__Control">{props.children}</Box>
    </Box>
  );
}

function Help() {
  return (
    <Box className="DiceBuilder__Help">
      <Box className="DiceBuilder__HelpTitle">Typing a roll</Box>
      <p>
        After a star: <b>*d20</b>, <b>*2d6+3</b>, <b>*d20+SPD+SNEAK/DC15</b>
      </p>
      <ul>
        <li>
          <b>2d6</b>: dice and faces, up to 24d100.
        </li>
        <li>
          <b>+3</b>, <b>-2</b>: a flat bonus.
        </li>
        <li>
          <b>+STR +PER +INT +CON +WIL +SPD +FOR +CHA</b>: stats.
        </li>
        <li>
          <b>+ATHLETICS</b>, <b>+SNEAK</b>: skills, by name or a unique start.
        </li>
        <li>
          <b>/DC15</b>: difficulty to reach. <b>/NOCRIT</b>: no criticals.
        </li>
      </ul>
      <Box className="DiceBuilder__HelpTitle">Criticals</Box>
      <p>
        Every die on its highest face succeeds, every die on 1 fails, whatever
        the difficulty. Only rolls as rare as a d20 can crit, so 2d10 or 3d6
        can but a lone d6 can't.
      </p>
      <Box className="DiceBuilder__HelpTitle">Quirks</Box>
      <ul>
        <li>CHA uses the higher of WIL and FOR.</li>
        <li>Traits raise or lower the stat they bear on.</li>
        <li>A skill adds its level, 0 to 6.</li>
        <li>A difficulty is met by reaching it, not only beating it.</li>
        <li>Stat rolls are a d20 plus the stat, needing over 20.</li>
        <li>Every roll has a 2.5 second cooldown.</li>
      </ul>
      <Box className="DiceBuilder__HelpTitle">Contests</Box>
      <p>
        Each side rolls a d20 plus a stat, or picks Custom Roll to build dice
        here without a difficulty. A critical success beats any total and a
        critical failure loses to any. If both crit alike, the totals decide.
        Equal totals are a draw.
      </p>
    </Box>
  );
}

export function DiceBuilder() {
  const { act, data } = useBackend<Data>();
  const { title, stats = [], skills = [], maxCount, maxSides, maxBonus } = data;
  // BYOND sends TRUE as 1 and FALSE as 0, and a 0 in a condition would be drawn on the page.
  const allowDifficulty = !!data.allowDifficulty;

  const [count, setCount] = useState(1);
  const [sides, setSides] = useState(20);
  const [bonus, setBonus] = useState(0);
  const [statKeys, setStatKeys] = useState<string[]>([]);
  const [skillPaths, setSkillPaths] = useState<string[]>([]);
  const [useDifficulty, setUseDifficulty] = useState(false);
  const [difficulty, setDifficulty] = useState(20);
  const [crits, setCrits] = useState(true);

  const chosenStats = stats.filter((option) => statKeys.includes(option.key));
  const sortedSkills = [...skills].sort((a, b) => a.name.localeCompare(b.name));
  const chosenSkills = sortedSkills.filter((option) =>
    skillPaths.includes(option.path),
  );
  const rollsAgainst = allowDifficulty && useDifficulty;
  const skillOptions = sortedSkills
    .filter((option) => !skillPaths.includes(option.path))
    .map((option) => ({ value: option.path, displayText: option.name }));

  function toggleStat(key: string) {
    setStatKeys(
      statKeys.includes(key)
        ? statKeys.filter((other) => other !== key)
        : [...statKeys, key],
    );
  }

  const preview =
    `${count}D${sides}` +
    chosenStats.map((option) => ` + ${option.code}`).join('') +
    chosenSkills.map((option) => ` + ${option.name}`).join('') +
    (bonus ? ` ${bonus > 0 ? '+' : '-'} ${Math.abs(bonus)}` : '') +
    (rollsAgainst ? ` vs DC ${difficulty}` : '');

  function roll() {
    act('roll', {
      count,
      sides,
      bonus,
      stats: chosenStats.map((option) => option.key),
      skills: chosenSkills.map((option) => option.path),
      dc: rollsAgainst ? difficulty : '',
      crits: crits ? 1 : 0,
    });
  }

  return (
    <Window
      width={440}
      height={allowDifficulty ? 640 : 610}
      title={title}
      titleClassName="DiceBuilder__Title"
      buttons={
        <Button
          icon="question-circle"
          color="transparent"
          tooltip={<Help />}
          tooltipPosition="bottom-start"
        />
      }
    >
      <Window.Content>
        <Stack fill vertical>
          {/* Only as tall as its content, so the preview below takes the rest, until it has to scroll. */}
          <Stack.Item
            basis="auto"
            shrink
            style={{ minHeight: 0, overflowY: 'auto' }}
          >
            <Section>
              <Box className="DiceBuilder__Dice">
                {COMMON_SIDES.map((faces) => (
                  <Button
                    key={faces}
                    className={classes([
                      'DiceBuilder__Die',
                      sides === faces && 'DiceBuilder__Die--selected',
                    ])}
                    selected={sides === faces}
                    tooltip={`D${faces}`}
                    onClick={() => setSides(faces)}
                  >
                    <DiceIcon sides={faces} label={String(faces)} />
                  </Button>
                ))}
              </Box>
              <Row label="Dice">
                <Stepper
                  autoFocus
                  value={count}
                  min={1}
                  max={maxCount}
                  onChange={setCount}
                />
              </Row>
              <Row label="Faces">
                <Stepper value={sides} min={2} max={maxSides} onChange={setSides} />
              </Row>
              <Row label="Bonus">
                <Stepper
                  value={bonus}
                  min={-maxBonus}
                  max={maxBonus}
                  onChange={setBonus}
                />
              </Row>
              <Row label="Criticals">
                <Button.Checkbox
                  checked={crits}
                  onClick={() => setCrits(!crits)}
                >
                  Crits
                </Button.Checkbox>
              </Row>
              {allowDifficulty && (
                <Row label="Against">
                  <Button.Checkbox
                    checked={useDifficulty}
                    onClick={() => setUseDifficulty(!useDifficulty)}
                  >
                    Difficulty
                  </Button.Checkbox>
                  {useDifficulty && (
                    <Stepper
                      value={difficulty}
                      min={1}
                      max={999}
                      onChange={setDifficulty}
                    />
                  )}
                </Row>
              )}
              <Box className="DiceBuilder__Heading">Add stats</Box>
              <Box className="DiceBuilder__Stats">
                <Button
                  className="DiceBuilder__Stat"
                  selected={!statKeys.length}
                  onClick={() => setStatKeys([])}
                >
                  None
                </Button>
                {stats.map((option) => (
                  <Button
                    key={option.key}
                    className={classes(['DiceBuilder__Stat', godClass(option.key)])}
                    selected={statKeys.includes(option.key)}
                    tooltip={option.name}
                    onClick={() => toggleStat(option.key)}
                  >
                    {option.code}
                  </Button>
                ))}
              </Box>
              <Box className="DiceBuilder__Heading">Add skills</Box>
              <Dropdown
                fluid
                className="DiceBuilder__Skill"
                options={skillOptions}
                selected={null}
                displayText="Add a skill"
                onSelected={(value) => setSkillPaths([...skillPaths, value])}
              />
              {!!chosenSkills.length && (
                <Box className="DiceBuilder__Skills">
                  {chosenSkills.map((option) => (
                    <Button
                      key={option.path}
                      icon="times"
                      onClick={() =>
                        setSkillPaths(
                          skillPaths.filter((path) => path !== option.path),
                        )
                      }
                    >
                      {option.name}
                    </Button>
                  ))}
                </Box>
              )}
            </Section>
          </Stack.Item>
          <Stack.Item grow className="DiceBuilder__PreviewSlot">
            <Box className="DiceBuilder__Preview">
              <DiceIcon sides={sides} label={String(sides)} size={32} />
              <span>{preview}</span>
            </Box>
          </Stack.Item>
          <Stack.Item>
            <Stack>
              <Stack.Item grow>
                <Button
                  fluid
                  textAlign="center"
                  className="DiceBuilder__Roll"
                  onClick={roll}
                >
                  Roll
                </Button>
              </Stack.Item>
              <Stack.Item>
                <Button
                  textAlign="center"
                  className="DiceBuilder__Cancel"
                  onClick={() => act('cancel')}
                >
                  Cancel
                </Button>
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
}
