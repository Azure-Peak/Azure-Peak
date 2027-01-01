import type { ReactNode } from 'react';
import { Window } from 'tgui/layouts';
import { Box } from 'tgui-core/components';

type Rule = { syntax: string; keys?: string; effect: ReactNode };

const RULES: Rule[] = [
  { syntax: '# text', effect: 'Defines a header.' },
  { syntax: '|text|', keys: 'Ctrl-T', effect: 'Centers the text.' },
  {
    syntax: '**text**',
    keys: 'Ctrl-B',
    effect: (
      <>
        Makes the text <b>bold</b>.
      </>
    ),
  },
  {
    syntax: '*text*',
    keys: 'Ctrl-I',
    effect: (
      <>
        Makes the text <i>italic</i>.
      </>
    ),
  },
  {
    syntax: '^text^',
    keys: 'Ctrl-6',
    effect: (
      <>
        Increases the <span style={{ fontSize: '1.2em' }}>size</span> of the
        text.
      </>
    ),
  },
  {
    syntax: '((text))',
    effect: (
      <>
        Decreases the <span style={{ fontSize: '0.8em' }}>size</span> of the
        text.
      </>
    ),
  },
  { syntax: '* item', effect: 'An unordered list item.' },
  { syntax: '---', effect: 'Adds a horizontal rule.' },
  { syntax: '-=FFFFFFtext=-', effect: 'Adds a specific colour to text.' },
];

export const FormattingHelp = () => (
  <Window
    className="PreferencesMenu__Window"
    title="Formatting Help"
    theme="parchment"
    width={480}
    height={345}
  >
    <Window.Content className="PreferencesMenu" scrollable>
      <Box className="PreferencesMenu__FormattingHelp">
        {RULES.map(({ syntax, keys, effect }) => (
          <Box key={syntax} className="PreferencesMenu__FormattingHelp__Rule">
            <code>{syntax}</code>
            <span>{effect}</span>
            <small>{keys}</small>
          </Box>
        ))}
        <Box className="PreferencesMenu__FormattingHelp__Note">
          You can use backslash (\) to escape special characters.
        </Box>
      </Box>
    </Window.Content>
  </Window>
);
