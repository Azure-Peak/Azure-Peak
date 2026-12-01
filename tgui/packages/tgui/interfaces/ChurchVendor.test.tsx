import { afterEach, describe, expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';

import * as actions from '../events/act';
import { gameDataAtom, resetStore, store } from '../events/store';
import { ChurchVendor } from './ChurchVendor';

const items = [
  {
    id: 'surgery_bag',
    name: 'Full Surgery Bag',
    category: 'general',
    cost: 20,
    requirement: 'Divine Requisitions',
    unlocked: true,
  },
  {
    id: 'communion_ring',
    name: 'Ring of Communion',
    category: 'general',
    cost: 30,
    requirement: 'The Divine Concord',
    unlocked: false,
  },
  {
    id: 'gambeson',
    name: 'Padded Gambeson',
    category: 'armory',
    cost: 40,
    requirement: 'Divine Armaments',
    unlocked: true,
  },
];

const categories = [
  {
    id: 'general',
    name: 'General',
    order: 1,
    locked_message: 'Unlock Divine Requisitions',
    unlocked: true,
  },
  {
    id: 'armory',
    name: 'Armory',
    order: 2,
    locked_message: 'Unlock Divine Armaments to order armor and weapons.',
    unlocked: false,
  },
];

describe('ChurchVendor', () => {
  afterEach(resetStore);

  it('explains why the vendor is locked', () => {
    store.set(gameDataAtom, {
      divine_favor: 100,
      unlocked: false,
      categories,
      items,
      purchase_history: [],
    });
    render(<ChurchVendor />);
    expect(screen.getByText(/Unlock Divine Requisitions/)).toBeTruthy();
    expect(screen.queryByRole('button', { name: /Order/ })).toBeNull();
  });

  it('shows gated items and submits orders using their catalog IDs', () => {
    const sendAct = spyOn(actions, 'sendAct');
    store.set(gameDataAtom, {
      divine_favor: 20,
      unlocked: true,
      categories,
      items,
      purchase_history: [],
    });
    render(<ChurchVendor />);
    expect(screen.getByText('Requires The Divine Concord')).toBeTruthy();
    expect(
      screen
        .getByRole('button', { name: 'Order Ring of Communion, 30 favor' })
        .hasAttribute('disabled'),
    ).toBe(true);
    fireEvent.click(
      screen.getByRole('button', { name: 'Order Full Surgery Bag, 20 favor' }),
    );
    expect(sendAct).toHaveBeenCalledWith('purchase', { id: 'surgery_bag' });
    fireEvent.click(screen.getByRole('button', { name: 'Armory (Locked)' }));
    expect(screen.getByText(/Unlock Divine Armaments/)).toBeTruthy();
    sendAct.mockRestore();
  });

  it('shows the unlocked armory and disables unaffordable orders', () => {
    store.set(gameDataAtom, {
      divine_favor: 39,
      unlocked: true,
      categories: categories.map((category) => ({
        ...category,
        unlocked: true,
      })),
      items,
      purchase_history: [],
    });
    render(<ChurchVendor />);
    fireEvent.click(screen.getByRole('button', { name: 'Armory' }));
    expect(screen.getByText('Padded Gambeson')).toBeTruthy();
    expect(
      screen
        .getByRole('button', { name: 'Order Padded Gambeson, 40 favor' })
        .hasAttribute('disabled'),
    ).toBe(true);
  });

  it('renders new categories and their items without hardcoded tabs', () => {
    store.set(gameDataAtom, {
      divine_favor: 100,
      unlocked: true,
      categories: [
        {
          id: 'rituals',
          name: 'Rituals',
          order: 3,
          locked_message: 'Unlock rituals first.',
          unlocked: true,
        },
        ...categories,
      ],
      items: [
        ...items,
        {
          id: 'ritual_supply',
          name: 'Ritual Supply',
          category: 'rituals',
          cost: 5,
          requirement: 'Divine Requisitions',
          unlocked: true,
        },
      ],
      purchase_history: [],
    });
    render(<ChurchVendor />);
    expect(screen.getByText('Full Surgery Bag')).toBeTruthy();
    fireEvent.click(screen.getByRole('button', { name: 'Rituals' }));
    expect(
      screen.getByRole('button', { name: 'Order Ritual Supply, 5 favor' }),
    ).toBeTruthy();
    expect(screen.queryByText('Full Surgery Bag')).toBeNull();
  });

  it('shows the purchase log and returns to the selected category', () => {
    store.set(gameDataAtom, {
      divine_favor: 80,
      unlocked: true,
      categories,
      items,
      purchase_history: [
        {
          id: 2,
          buyer: 'Brother Alden',
          item: 'Full Surgery Bag',
          cost: 20,
          day: 2,
          time: '12:30',
        },
        {
          id: 1,
          buyer: 'Sister Mera',
          item: 'Bedroll',
          cost: 20,
          day: 1,
          time: '09:15',
        },
      ],
    });
    render(<ChurchVendor />);
    fireEvent.click(screen.getByRole('button', { name: 'Purchase Log' }));
    expect(screen.getByText('Full Surgery Bag')).toBeTruthy();
    expect(
      screen.getByText(/Brother Alden.*20 divine favor.*Day 2, 12:30/),
    ).toBeTruthy();
    expect(
      screen.getByText(/Sister Mera.*20 divine favor.*Day 1, 09:15/),
    ).toBeTruthy();
    expect(screen.queryByRole('button', { name: /Order/ })).toBeNull();
    fireEvent.click(screen.getByRole('button', { name: 'General' }));
    expect(
      screen.getByRole('button', { name: /Order Full Surgery Bag/ }),
    ).toBeTruthy();
  });

  it('shows an empty purchase log', () => {
    store.set(gameDataAtom, {
      divine_favor: 0,
      unlocked: true,
      categories,
      items,
      purchase_history: [],
    });
    render(<ChurchVendor />);
    fireEvent.click(screen.getByRole('button', { name: 'Purchase Log' }));
    expect(
      screen.getByText('No purchases have been made this round.'),
    ).toBeTruthy();
  });
});
