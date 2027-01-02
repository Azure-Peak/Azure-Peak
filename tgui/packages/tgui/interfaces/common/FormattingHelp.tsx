import type { ReactNode } from 'react';
import { Button, Floating } from 'tgui-core/components';

import { FONT_SMALL, INK, INK_SOFT, SERIF } from './parchment';

type FormattingRow = [string, string];

const FORMATTING_ROWS: FormattingRow[] = [
  ['# text', 'Defines a header.'],
  ['|text|', 'Centers the text.'],
  ['**text**', 'Makes the text bold.'],
  ['*text*', 'Makes the text italic.'],
  ['^text^', 'Increases the size of the text.'],
  ['((text))', 'Decreases the size of the text.'],
  ['%s', 'Inserts a signature of your name in a foolproof way.'],
  [
    '%f',
    'Inserts an invisible field which lets you start typing from there. Useful for forms.',
  ],
  ['* item', 'An unordered list item.'],
  ['  * item', 'An unordered list child item.'],
  ['---', 'Adds a horizontal rule.'],
  ['-=FFFFFFtext=-', 'Adds a specific colour to text.'],
];

type FormattingHelpProps = {
  extraRows?: FormattingRow[];
  children?: ReactNode;
};

export const FormattingHelp = (props: FormattingHelpProps) => {
  const { extraRows = [], children } = props;
  const content = (
    <div
      className="Parchment__Sheet"
      style={{
        overflow: 'hidden',
        fontFamily: SERIF,
        fontSize: FONT_SMALL,
        lineHeight: 1.3,
        textAlign: 'left',
        color: INK,
      }}
    >
      <div className="Parchment__Rows">
        {[...FORMATTING_ROWS, ...extraRows].map(([syntax, description]) => (
          <div key={syntax} style={{ display: 'flex', padding: '1px 8px' }}>
            <span
              style={{
                flex: '0 0 118px',
                fontFamily: 'monospace',
                whiteSpace: 'pre',
              }}
            >
              {syntax}
            </span>
            <span style={{ flex: 1, minWidth: 0 }}>{description}</span>
          </div>
        ))}
      </div>
      {!!children && (
        <div style={{ padding: '6px 8px', color: INK_SOFT }}>{children}</div>
      )}
    </div>
  );

  return (
    <div
      style={{
        position: 'fixed',
        top: '2px',
        right: '48px',
        height: '32px',
        display: 'flex',
        alignItems: 'center',
      }}
    >
      <Floating
        hoverOpen
        contentOffset={10}
        placement="bottom-end"
        content={content}
        contentStyles={{ width: '364px' }}
      >
        <Button compact icon="question-circle" color="transparent" />
      </Floating>
    </div>
  );
};
