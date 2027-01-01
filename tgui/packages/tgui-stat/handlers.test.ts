import { beforeEach, describe, expect, it } from 'bun:test';
import { setTab } from './actions';
import { dispatch } from './dispatch';
import { resetHandlers } from './handlers';
import { DEFAULT_TAB, getStat, resetStat } from './store';
import { buildStatusLines } from './tabs/StatusTab';
import { atomClickHref } from './tabs/TurfTab';
import { groupVerbs } from './tabs/VerbsTab';

type Sent = { type: string; payload?: { tab?: string } };

let sent: Sent[] = [];
let commands: string[] = [];

function sentOf(type: string): (string | undefined)[] {
  return sent
    .filter((message) => message.type === type)
    .map((message) => message.payload?.tab);
}

beforeEach(() => {
  resetStat();
  resetHandlers();
  sent = [];
  commands = [];
  Byond.sendMessage = ((type: string | Sent, payload?: Sent['payload']) => {
    sent.push(typeof type === 'string' ? { type, payload } : type);
  }) as typeof Byond.sendMessage;
  Byond.command = (command: string) => {
    commands.push(command);
  };
});

const VERBS = {
  panel_tabs: ['IC', 'Emotes', 'Emotes.Noises', 'Admin.Fun'],
  verblist: [
    ['IC', 'Say'],
    ['Emotes', 'Wave'],
    ['Emotes', 'Bow'],
    ['Emotes.Noises', 'Cough'],
    ['Admin.Fun', 'Smite'],
    ['', 'Hidden'],
  ],
};

describe('verbs', () => {
  it('builds one tab per top-level category', () => {
    dispatch('init_verbs', VERBS);
    expect(getStat('verbTabs')).toEqual(['Admin', 'Emotes', 'IC']);
    expect(getStat('verbs').length).toBe(5);
  });

  it('announces every tab once after init_verbs', () => {
    dispatch('add_stats_tab', null);
    sent = [];
    dispatch('init_verbs', VERBS);
    expect(sentOf('Send-Tabs').sort()).toEqual([
      'Admin',
      'Emotes',
      'IC',
      'Round Info',
      'Stats',
    ]);
  });

  it('does not add the first verb twice', () => {
    dispatch('init_verbs', VERBS);
    dispatch('add_verb_list', [['IC', 'Say']]);
    const says = getStat('verbs').filter((verb) => verb[1] === 'Say');
    expect(says.length).toBe(1);
  });

  it('adds a tab for a new category and announces only that one', () => {
    dispatch('init_verbs', VERBS);
    sent = [];
    dispatch('add_verb_list', [['Spirit', 'Descend']]);
    expect(getStat('verbTabs')).toEqual(['Admin', 'Emotes', 'IC', 'Spirit']);
    expect(sentOf('Send-Tabs')).toEqual(['Spirit']);
  });

  it('drops an empty tab and leaves it if it was open', () => {
    dispatch('init_verbs', VERBS);
    dispatch('add_verb_list', [['Spirit', 'Descend']]);
    setTab('Spirit');
    expect(getStat('currentTab')).toBe('Spirit');
    sent = [];
    dispatch('remove_verb_list', [['Spirit', 'Descend']]);
    expect(getStat('verbTabs')).toEqual(['Admin', 'Emotes', 'IC']);
    expect(sentOf('Remove-Tabs')).toEqual(['Spirit']);
    expect(getStat('currentTab')).toBe(DEFAULT_TAB);
  });

  it('groups by sub-category in name order', () => {
    dispatch('init_verbs', VERBS);
    const groups = groupVerbs(getStat('verbs'), 'Emotes', false);
    expect(groups.base).toEqual(['Bow', 'Wave']);
    expect(groups.subs).toEqual([['Noises', ['Cough']]]);
  });

  it('splits admin categories into their own tabs when asked', () => {
    dispatch('init_verbs', VERBS);
    dispatch('update_split_admin_tabs', true);
    expect(getStat('verbTabs')).toEqual(['Emotes', 'Fun', 'IC']);
    const groups = groupVerbs(getStat('verbs'), 'Fun', true);
    expect(groups.base).toEqual(['Smite']);
  });
});

describe('fixed tabs', () => {
  it('shows and hides Stats', () => {
    dispatch('add_stats_tab', null);
    expect(getStat('permanentTabs')).toEqual([DEFAULT_TAB, 'Stats']);
    dispatch('remove_stats_tab', null);
    expect(getStat('permanentTabs')).toEqual([DEFAULT_TAB]);
    expect(sentOf('Remove-Tabs')).toEqual(['Stats']);
  });

  it('announces admin tabs again when asked twice', () => {
    dispatch('add_admin_tabs', 'token');
    dispatch('add_admin_tabs', 'token');
    expect(sentOf('Send-Tabs')).toEqual(['MC', 'Tickets', 'MC', 'Tickets']);
    expect(getStat('hrefToken')).toBe('token');
  });

  it('removes admin tabs and the token', () => {
    dispatch('add_admin_tabs', 'token');
    dispatch('update_sdql2', [['', 'Query', '[0x1]']]);
    dispatch('remove_admin_tabs', null);
    expect(getStat('permanentTabs')).toEqual([DEFAULT_TAB]);
    expect(getStat('hrefToken')).toBe(null);
  });

  it('puts the location row first on MC', () => {
    dispatch('update_mc', {
      mc_data: [['', 'CPU:', '12']],
      coord_entry: '(1, 2, 3)',
    });
    expect(getStat('mc')).toEqual([
      ['', 'Location:', '(1, 2, 3)'],
      ['', 'CPU:', '12'],
    ]);
  });
});

describe('round info', () => {
  it('survives a missing mob section', () => {
    dispatch('update_stat', {
      global_data: ['Map: Test', null],
      ping_str: 'Ping: 1ms',
      other_str: null,
    });
    expect(getStat('status')).toEqual(['Map: Test', 'Ping: 1ms']);
  });

  it('asks for verbs when none have arrived', () => {
    dispatch('update_stat', { global_data: ['Map: Test'] });
    expect(commands).toEqual(['Fix-Stat-Panel']);
  });

  it('attaches a same_line link to the row before it', () => {
    const lines = buildStatusLines([
      'Map: Test',
      ['same_line', ' | (View)', 'action=openWebMap'],
    ]);
    expect(lines.length).toBe(1);
    expect(lines[0].links).toEqual([' | (View)', 'action=openWebMap']);
  });
});

describe('listed turf', () => {
  it('opens the tab and tells the server', () => {
    dispatch('create_listedturf', 'cobble');
    expect(getStat('currentTab')).toBe('cobble');
    expect(sentOf('Set-Tab')).toEqual(['cobble']);
    expect(sentOf('Send-Tabs')).toEqual(['cobble']);
  });

  it('tells the server again for a second turf with the same name', () => {
    dispatch('create_listedturf', 'cobble');
    dispatch('create_listedturf', 'cobble');
    expect(sentOf('Set-Tab')).toEqual(['cobble', 'cobble']);
    expect(sentOf('Send-Tabs')).toEqual(['cobble']);
  });

  it('moves straight to a turf with another name', () => {
    dispatch('create_listedturf', 'cobble');
    dispatch('create_listedturf', 'dirt');
    expect(getStat('permanentTabs')).toEqual([DEFAULT_TAB, 'dirt']);
    expect(getStat('currentTab')).toBe('dirt');
    expect(sentOf('Set-Tab')).toEqual(['cobble', 'dirt']);
  });

  it('keeps an icon for a row that is later sent without one', () => {
    dispatch('create_listedturf', 'cobble');
    dispatch('update_listedturf', [['sword', '[0x1]', 'icon-a']]);
    dispatch('update_listedturf', [['sword', '[0x1]', null]]);
    expect(getStat('turf')).toEqual([['sword', '[0x1]', 'icon-a']]);
  });

  it('closes back to the default tab', () => {
    dispatch('create_listedturf', 'cobble');
    dispatch('remove_listedturf', null);
    expect(getStat('currentTab')).toBe(DEFAULT_TAB);
    expect(getStat('permanentTabs')).toEqual([DEFAULT_TAB]);
  });

  it('builds the click link for each button and modifier', () => {
    const none = { shiftKey: false, ctrlKey: false, altKey: false };
    expect(atomClickHref('[0x1]', { button: 0, ...none })).toBe(
      'byond://?src=[0x1];statpanel_item_click=left',
    );
    expect(atomClickHref('[0x1]', { button: 1, ...none })).toBe(
      'byond://?src=[0x1];statpanel_item_click=middle',
    );
    expect(
      atomClickHref('[0x1]', {
        button: 2,
        shiftKey: true,
        ctrlKey: true,
        altKey: true,
      }),
    ).toBe(
      'byond://?src=[0x1];statpanel_item_click=right;statpanel_item_shiftclick=1;statpanel_item_ctrlclick=1;statpanel_item_altclick=1',
    );
  });
});
