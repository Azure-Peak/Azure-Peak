import type { CSSProperties, ReactNode } from 'react';
import { useState } from 'react';
import {
  Button,
  Dropdown,
  Floating,
  Input,
  TextArea,
} from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import {
  FONT_BODY,
  FONT_SMALL,
  INK,
  INK_SOFT,
  SEAL_GREEN,
  SEAL_RED,
  SERIF,
} from './common/parchment';

type Data = {
  balance: number;
  paper_cost: number;
  quill_cost: number;
  letter_cost: number;
  free_send_ready: 0 | 1;
  free_send_remaining_ds: number;
  has_tube?: boolean;
  ghost_mode?: boolean;
  delay_min?: number;
  delay_max?: number;
  letter_count?: number;
  real_name: string;
  pen_name: string | null;
};

type Signature = 'real' | 'pen' | 'anon';

type SignaturePickerProps = {
  value: Signature;
  onChange: (value: Signature) => void;
  realName: string;
  penName: string | null;
};

const SignaturePicker = (props: SignaturePickerProps) => {
  const { value, onChange, realName, penName } = props;
  const options = [
    { displayText: `From: ${realName}`, value: 'real' },
    ...(penName ? [{ displayText: `From: ${penName}`, value: 'pen' }] : []),
    { displayText: 'From: Anonymous', value: 'anon' },
  ];
  const selected = options.find((option) => option.value === value);
  return (
    <Dropdown
      className="Hermes__From"
      width="100%"
      options={options}
      selected={value}
      displayText={selected?.displayText}
      onSelected={(picked) => onChange(picked as Signature)}
    />
  );
};

const FORMATTING_HELP: [string, string][] = [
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

const FormattingHelp = () => (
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
      {FORMATTING_HELP.map(([syntax, description]) => (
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
    <div style={{ padding: '6px 8px', color: INK_SOFT }}>
      The From field signs the letter (or a package's wrapping note) with your
      real name or your pen name. Anonymous letters go out unsigned. A pen name
      is set in character setup and cannot be changed during the round.
    </div>
  </div>
);

const HELP_BUTTON = (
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
      content={<FormattingHelp />}
      contentStyles={{ width: '364px' }}
    >
      <Button compact icon="question-circle" color="transparent" />
    </Floating>
  </div>
);

const PAGE_STYLE: CSSProperties = {
  display: 'flex',
  flexDirection: 'column',
  gap: '6px',
  boxSizing: 'border-box',
  height: '100%',
  padding: '6px',
  fontFamily: SERIF,
  fontSize: FONT_BODY,
  color: INK,
};

const dsToMinutes = (ds: number) => Math.round(ds / 600);

const dsToClock = (ds: number) => {
  if (ds <= 0) return '0s';
  const totalSeconds = Math.ceil(ds / 10);
  const minutes = Math.floor(totalSeconds / 60);
  const seconds = totalSeconds % 60;
  if (minutes <= 0) return `${seconds}s`;
  return `${minutes}m ${seconds}s`;
};

type LetterDraft = {
  recipient: string;
  signature: Signature;
  content: string;
};

type LetterFormProps = {
  title: string;
  status?: string;
  children: (draft: LetterDraft) => ReactNode;
};

const LetterForm = (props: LetterFormProps) => {
  const { title, status, children } = props;
  const { data } = useBackend<Data>();
  const [recipient, setRecipient] = useState('');
  const [signature, setSignature] = useState<Signature>('real');
  const [content, setContent] = useState('');

  return (
    <div
      className="Parchment__Sheet"
      style={{
        display: 'flex',
        flex: 1,
        flexDirection: 'column',
        minHeight: 0,
      }}
    >
      <div
        className="Parchment__Header"
        style={{
          display: 'flex',
          alignItems: 'baseline',
          justifyContent: 'space-between',
          whiteSpace: 'nowrap',
        }}
      >
        {title}
        {!!status && (
          <span
            style={{
              color: INK_SOFT,
              fontSize: FONT_SMALL,
              fontWeight: 'normal',
            }}
          >
            {status}
          </span>
        )}
      </div>
      <div
        style={{
          display: 'flex',
          flex: 1,
          flexDirection: 'column',
          gap: '6px',
          minHeight: 0,
          padding: '8px',
        }}
      >
        <div style={{ display: 'flex', gap: '6px' }}>
          <div style={{ flex: '1 1 0', minWidth: 0 }}>
            <Input
              fluid
              height="24px"
              placeholder="To: Name or #number"
              value={recipient}
              onChange={setRecipient}
            />
          </div>
          <div style={{ flex: '1 1 0', minWidth: 0 }}>
            <SignaturePicker
              value={signature}
              onChange={setSignature}
              realName={data.real_name}
              penName={data.pen_name}
            />
          </div>
        </div>
        <div style={{ flex: 1, minHeight: 0 }}>
          <TextArea
            fluid
            height="100%"
            placeholder="Write your letter here..."
            value={content}
            maxLength={2000}
            onChange={setContent}
          />
        </div>
        <div style={{ display: 'flex', gap: '6px' }}>
          {children({ recipient, signature, content })}
        </div>
      </div>
    </div>
  );
};

const GhostHermes = () => {
  const { act, data } = useBackend<Data>();
  const { delay_min, delay_max, letter_count } = data;
  const delayLabel =
    delay_min && delay_max
      ? `${dsToMinutes(delay_min)}-${dsToMinutes(delay_max)} minutes`
      : 'some time';

  return (
    <Window
      title="Hermes"
      width={400}
      height={440}
      theme="parchment"
      buttons={HELP_BUTTON}
    >
      <Window.Content>
        <div style={PAGE_STYLE}>
          <div
            className="Parchment__Note"
            style={{
              fontSize: FONT_SMALL,
              fontStyle: 'italic',
              textAlign: 'center',
              whiteSpace: 'nowrap',
            }}
          >
            A letter posted from beyond takes {delayLabel} to arrive.
          </div>
          <Button
            fluid
            icon="envelope-open-text"
            lineHeight="24px"
            disabled={!letter_count}
            onClick={() => act('read_letters')}
          >
            Read My Letters ({letter_count || 0})
          </Button>
          <LetterForm title="Post a Letter">
            {(draft) => (
              <div style={{ flex: 1 }}>
                <Button
                  fluid
                  icon="paper-plane"
                  lineHeight="24px"
                  disabled={!draft.recipient || !draft.content}
                  onClick={() => act('send_letter', draft)}
                >
                  Post Letter
                </Button>
              </div>
            )}
          </LetterForm>
        </div>
      </Window.Content>
    </Window>
  );
};

const MachineHermes = () => {
  const { act, data } = useBackend<Data>();
  const {
    balance,
    paper_cost,
    quill_cost,
    letter_cost,
    free_send_ready,
    free_send_remaining_ds,
    has_tube,
  } = data;
  const isFree = !!free_send_ready;

  return (
    <Window
      title="Hermes"
      width={400}
      height={480}
      theme="parchment"
      buttons={HELP_BUTTON}
    >
      <Window.Content>
        <div style={PAGE_STYLE}>
          <div
            className="Parchment__Sheet"
            style={{
              display: 'flex',
              alignItems: 'center',
              gap: '4px',
              padding: '4px 8px',
            }}
          >
            <span
              style={{
                flex: 1,
                fontWeight: 'bold',
                color: balance <= 0 ? SEAL_RED : SEAL_GREEN,
              }}
            >
              {balance} Mammon
            </span>
            <Button
              icon="scroll"
              lineHeight="24px"
              m={0}
              disabled={balance < paper_cost}
              onClick={() => act('buy_paper')}
            >
              Paper ({paper_cost})
            </Button>
            <Button
              icon="feather"
              lineHeight="24px"
              m={0}
              disabled={balance < quill_cost}
              onClick={() => act('buy_quill')}
            >
              Quill ({quill_cost})
            </Button>
            <Button
              icon="coins"
              lineHeight="24px"
              disabled={balance <= 0}
              onClick={() => act('refund')}
            >
              Refund
            </Button>
          </div>
          <LetterForm
            title="Write Letter"
            status={
              isFree
                ? 'free letter ready'
                : `${letter_cost} mammon, next free in ${dsToClock(free_send_remaining_ds)}`
            }
          >
            {(draft) => (
              <>
                <div style={{ flex: '1 1 0' }}>
                  <Button
                    fluid
                    icon="paper-plane"
                    lineHeight="24px"
                    disabled={
                      !draft.recipient || (!isFree && balance < letter_cost)
                    }
                    onClick={() => act('send_letter', draft)}
                  >
                    {isFree ? 'Send Letter (Free)' : 'Send Letter'}
                  </Button>
                </div>
                {!!has_tube && (
                  <div style={{ flex: '1 1 0' }}>
                    <Button
                      fluid
                      icon="paper-plane"
                      lineHeight="24px"
                      disabled={!draft.content}
                      onClick={() =>
                        act('send_tube', { content: draft.content })
                      }
                    >
                      Send Through Tube (Free)
                    </Button>
                  </div>
                )}
              </>
            )}
          </LetterForm>
        </div>
      </Window.Content>
    </Window>
  );
};

export const Hermes = () => {
  const { data } = useBackend<Data>();
  return data.ghost_mode ? <GhostHermes /> : <MachineHermes />;
};
