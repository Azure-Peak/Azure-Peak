import type { ReactNode } from 'react';
import { useBackend } from 'tgui/backend';
import { Window } from 'tgui/layouts';
import { AnimatedNumber, Box, Tooltip } from 'tgui-core/components';
import { round } from 'tgui-core/math';
import { type BooleanLike, classes } from 'tgui-core/react';
import { toTitleCase } from 'tgui-core/string';

import {
  INK_SOFT,
  inkButtonStyle,
  ParchmentPage,
  SEAL_GREEN,
  SEAL_RED,
  subTabStyle,
  titleStyle,
} from './common/parchment';
import { useClickSounds } from './common/menuSounds';
import { TegakiAnimation } from './common/TegakiAnimation';

type Data = {
  server_name: string;
  ticker_state: TickerState;
  ready: number;
  migrant: BooleanLike;
  active_character: string | null;

  time_remaining: number;
  ready_count: number;
  ready_jobs: Job[];
};

enum TickerState {
  Startup = 0,
  Pregame = 1,
  SettingUp = 2,
  Playing = 3,
  Finished = 4,
}

type Job = {
  name: string;
  length: number;
  players: string | null;
};

export const NewPlayerPanel = () => {
  const { data } = useBackend<Data>();
  const { ticker_state } = data;
  useClickSounds();

  let calculatedHeight;
  switch (ticker_state) {
    case TickerState.Startup:
    case TickerState.Pregame:
      calculatedHeight = 660;
      break;
    case TickerState.Playing:
      calculatedHeight = 440;
      break;
    case TickerState.SettingUp:
    case TickerState.Finished:
      calculatedHeight = 400;
      break;
  }

  return (
    <Window
      canClose={false}
      width={400}
      height={calculatedHeight}
      theme="parchment"
    >
      <Window.Content>
        <ParchmentPage style={{ height: '100%', padding: '8px 14px 12px' }}>
          <WelcomeAnimation />
          <NewPlayerButtons />
          {[TickerState.Startup, TickerState.Pregame].includes(ticker_state) ? (
            <PreGame />
          ) : null}
          {ticker_state === TickerState.SettingUp ? <SettingUpGame /> : null}
          {ticker_state === TickerState.Playing ? <ActiveGame /> : null}
          {ticker_state === TickerState.Finished ? <FinishedGame /> : null}
        </ParchmentPage>
      </Window.Content>
    </Window>
  );
};

const WelcomeAnimation = () => {
  const { data } = useBackend<Data>();
  const { server_name } = data;

  return (
    <Box mt={1}>
      <TegakiAnimation
        height={4}
        time={{ mode: 'uncontrolled', speed: 10, loop: false }}
        style={{ fontSize: 30, textAlign: 'center' }}
      >
        Welcome To {toTitleCase(server_name)}
      </TegakiAnimation>
    </Box>
  );
};

const LobbyButton = (props: {
  children: ReactNode;
  disabled?: boolean;
  tooltip?: string | null;
  onClick: () => void;
}) => {
  const { children, disabled, tooltip, onClick } = props;
  const button = (
    <button
      type="button"
      className="Parchment__Link"
      aria-disabled={disabled}
      style={{
        ...inkButtonStyle({ disabled }),
        display: 'block',
        flexShrink: 0,
        width: '100%',
        marginBottom: '6px',
        padding: '5px 10px',
        overflow: 'hidden',
        textOverflow: 'ellipsis',
        whiteSpace: 'nowrap',
        fontWeight: 'normal',
      }}
      onClick={disabled ? undefined : onClick}
    >
      {children}
    </button>
  );
  return tooltip ? <Tooltip content={tooltip}>{button}</Tooltip> : button;
};

const LobbyField = (props: { label: string; children: ReactNode }) => (
  <div className="Parchment__Field">
    <span style={{ flexShrink: 0, color: INK_SOFT }}>{props.label}</span>
    <span
      style={{
        flex: 1,
        minWidth: 0,
        marginLeft: '12px',
        overflow: 'hidden',
        textAlign: 'right',
        textOverflow: 'ellipsis',
        whiteSpace: 'nowrap',
      }}
    >
      {props.children}
    </span>
  </div>
);

const NewPlayerButtons = () => {
  const { act } = useBackend<Data>();

  return (
    <div style={{ flexShrink: 0, margin: '8px 0 4px' }}>
      <LobbyButton onClick={() => act('show_preferences')}>
        Character Setup
      </LobbyButton>
      <LobbyButton onClick={() => act('show_options')}>
        Game Options
      </LobbyButton>
      <LobbyButton onClick={() => act('show_keybinds')}>
        Keybindings
      </LobbyButton>
    </div>
  );
};

const PreGame = () => {
  const { act, data } = useBackend<Data>();
  const { time_remaining, ready, ready_count, ready_jobs } = data;

  return (
    <>
      <div
        className="Parchment__Sheet Parchment__Card"
        style={{ flexShrink: 0 }}
      >
        <div className="Parchment__Header">Pre-Game Lobby</div>
        {data.active_character ? (
          <LobbyField label="Playing As:">{data.active_character}</LobbyField>
        ) : null}
        <LobbyField label="Time to start:">
          {time_remaining > 0 ? (
            <AnimatedNumber
              value={round(time_remaining / 10, 0)}
              format={(val) => `${val.toFixed(0)}s`}
            />
          ) : time_remaining === -10 ? (
            'DELAYED'
          ) : (
            'SOON'
          )}
        </LobbyField>
        <LobbyField label="Total players ready:">{ready_count}</LobbyField>
        <div style={{ display: 'flex', alignItems: 'center', marginTop: 8 }}>
          <button
            type="button"
            className="Parchment__Link"
            style={{
              ...subTabStyle(!!ready),
              flex: 1,
              padding: '5px 10px',
            }}
            onClick={() => act('ready')}
          >
            {ready ? 'Ready' : 'Not Ready'}
          </button>
          <Tooltip content="Ready up for 20 mammons in a stashed pouch, full hydration, full nutrition, a great meal buff and +1 triumph!">
            <span
              style={{
                width: '130px',
                flexShrink: 0,
                textAlign: 'right',
                color: ready ? SEAL_GREEN : SEAL_RED,
              }}
            >
              {ready ? 'Ready Bonus! (?)' : 'No Bonus (?)'}
            </span>
          </Tooltip>
        </div>
      </div>
      <div
        className="Parchment__Sheet Parchment__Sheet--list"
        style={{ flex: 1, minHeight: 0 }}
      >
        <div className="Parchment__Header">Classes</div>
        <div className="Parchment__Scroll">
          {ready_jobs.map((job, i) => (
            <div
              key={job.name}
              className={classes([i % 2 === 0 && 'Parchment__Row--odd'])}
              style={{ padding: '4px 12px' }}
            >
              <b>{job.name}</b> ({job.length})
              {job.players ? ` - ${job.players}` : null}
            </div>
          ))}
        </div>
      </div>
    </>
  );
};

const ActiveGame = () => {
  const { act, data } = useBackend<Data>();
  const { migrant } = data;

  return (
    <div className="Parchment__Sheet Parchment__Card">
      <div className="Parchment__Header">Late Join</div>
      <div style={{ paddingTop: '4px' }}>
        <LobbyButton
          onClick={() => act('late_join')}
          disabled={!!migrant}
          tooltip={migrant ? 'You are in the migrant queue.' : null}
        >
          {data.active_character
            ? `Join Late (Playing As: ${data.active_character})`
            : 'Join Late'}
        </LobbyButton>
        <LobbyButton onClick={() => act('migrants')}>Migration</LobbyButton>
        <LobbyButton onClick={() => act('manifest')}>Actors</LobbyButton>
        <LobbyButton onClick={() => act('observe')}>Voyeur</LobbyButton>
      </div>
    </div>
  );
};

const LobbyNotice = (props: { title: string; children?: ReactNode }) => (
  <div
    className="Parchment__Sheet"
    style={{
      display: 'flex',
      flex: 1,
      flexDirection: 'column',
      justifyContent: 'center',
      textAlign: 'center',
    }}
  >
    <div style={titleStyle}>{props.title}</div>
    {props.children}
  </div>
);

const SettingUpGame = () => <LobbyNotice title="Round Is Starting..." />;

const FinishedGame = () => (
  <LobbyNotice title="Weeks End">
    <div style={{ marginTop: '8px' }}>Thanks For Playing!</div>
    <div style={{ color: INK_SOFT }}>The server will restart soon.</div>
  </LobbyNotice>
);
