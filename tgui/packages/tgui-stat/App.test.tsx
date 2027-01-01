import { beforeEach, describe, expect, it } from 'bun:test';
import { act, fireEvent, render } from '@testing-library/react';
import { App } from './App';
import { dispatch } from './dispatch';
import { resetHandlers } from './handlers';
import { resetStat } from './store';

type Sent = { type: string; payload?: { tab?: string } };

let sent: Sent[] = [];

function send(type: string, payload: unknown): void {
  act(() => {
    dispatch(type, payload);
  });
}

function tabNames(): string[] {
  return Array.from(document.querySelectorAll('#menu .button')).map(
    (button) => button.textContent ?? '',
  );
}

beforeEach(() => {
  act(() => {
    resetStat();
    resetHandlers();
  });
  sent = [];
  Byond.sendMessage = ((type: string | Sent, payload?: Sent['payload']) => {
    sent.push(typeof type === 'string' ? { type, payload } : type);
  }) as typeof Byond.sendMessage;
});

describe('App', () => {
  it('shows the default tab with its rows', () => {
    render(<App />);
    send('init_verbs', { verblist: [['IC', 'Say']] });
    send('update_stat', {
      global_data: ['Map: Test', ['load', 'low', 'Map Tick: ', '20%']],
      ping_str: 'Ping: 1ms',
      other_str: ['', ['tod', 'dusk', 'IC TIME: Dusk 18:00']],
    });
    expect(tabNames()).toEqual(['IC', 'Round Info']);
    const content = document.getElementById('statcontent');
    expect(content?.textContent).toBe(
      'Map: TestMap Tick: 20%Ping: 1msIC TIME: Dusk 18:00',
    );
    expect(content?.querySelector('.load-low')?.textContent).toBe('20%');
    expect(content?.querySelector('.tod-dusk')?.textContent).toBe('Dusk');
  });

  it('switches tab on click and tells the server', () => {
    render(<App />);
    send('init_verbs', {
      verblist: [
        ['Emotes', 'Wave'],
        ['Emotes', 'Bow'],
      ],
    });
    sent = [];
    const tab = document.getElementById('Emotes');
    expect(tab).not.toBe(null);
    fireEvent.click(tab as HTMLElement);
    expect(tab?.className).toBe('button active');
    expect(sent).toEqual([{ type: 'Set-Tab', payload: { tab: 'Emotes' } }]);
    const labels = Array.from(document.querySelectorAll('.grid-item')).map(
      (item) => item.getAttribute('data-label'),
    );
    expect(labels).toEqual(['Bow', 'Wave']);
  });

  it('hides verbs that do not match the search', () => {
    render(<App />);
    send('init_verbs', {
      verblist: [
        ['Emotes', 'Wave'],
        ['Emotes', 'Bow'],
      ],
    });
    fireEvent.click(document.getElementById('Emotes') as HTMLElement);
    const box = document.querySelector('.verb-search') as HTMLInputElement;
    fireEvent.change(box, { target: { value: 'wa' } });
    const shown = Array.from(
      document.querySelectorAll<HTMLElement>('.grid-item'),
    )
      .filter((item) => item.style.display !== 'none')
      .map((item) => item.getAttribute('data-label'));
    expect(shown).toEqual(['Wave']);
  });

  it('keeps the same icon element when the turf list is sent again', () => {
    render(<App />);
    send('create_listedturf', 'cobble');
    send('update_listedturf', [
      ['cobble', '[0x1]', 'icon-a'],
      ['sword', '[0x2]', 'icon-b'],
    ]);
    const before = Array.from(document.querySelectorAll('img.turf-icon'));
    send('update_listedturf', [
      ['cobble', '[0x1]', 'icon-a'],
      ['shield', '[0x3]', null],
      ['sword', '[0x2]', 'icon-b'],
    ]);
    const after = Array.from(document.querySelectorAll('img.turf-icon'));
    expect(before.length).toBe(2);
    expect(after).toEqual(before);
    expect(document.querySelectorAll('.turf-entry').length).toBe(3);
  });

  it('links MC rows to the variable viewer with the admin token', () => {
    render(<App />);
    send('add_admin_tabs', 'token');
    fireEvent.click(document.getElementById('MC') as HTMLElement);
    send('update_mc', {
      mc_data: [['[R]', 'Ticker', '1ms', '[0x5]']],
      coord_entry: '(1, 2, 3)',
    });
    const link = document.querySelector('.mcstatcontent a');
    expect(link?.getAttribute('href')).toBe(
      'byond://?_src_=vars;admin_token=token;Vars=[0x5]',
    );
  });
});
