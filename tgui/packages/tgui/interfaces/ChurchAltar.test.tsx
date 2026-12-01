import { afterEach, describe, expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen, within } from '@testing-library/react';

import * as actions from '../events/act';
import { gameDataAtom, resetStore, store } from '../events/store';
import { ChurchAltar } from './ChurchAltar';

describe('ChurchAltar deity trees', () => {
  afterEach(resetStore);

  it('switches between independent deity upgrades', () => {
    const sendAct = spyOn(actions, 'sendAct');
    store.set(gameDataAtom, {
      divine_favor: 500,
      favor_per_minute: 0,
      offerings: [],
      can_manage_devotion: true,
      bishop_present: true,
      vicar_name: null,
      candidates: [],
      election_remaining: 0,
      eligible_voter: false,
      is_candidate: false,
      vote: null,
      devotion: {
        paths: [],
        selected_path: 'fragmented',
        selected_name: 'The Ten Fragmented',
        groups: [
          { id: 'astrata', name: 'Astrata' },
          { id: 'ravox', name: 'Ravox' },
          { id: 'necra', name: 'Necra' },
        ],
        upgrades: [
          {
            id: 'astrata:revival_2',
            group_id: 'astrata',
            branch: 'Revival',
            name: 'Revival II',
            description: 'Astrata revival',
            tier: 2,
            cost: 250,
            requirements: ['Revival'],
            prerequisite_ids: ['astrata:revival'],
            unlocked: true,
            purchased: true,
          },
          {
            id: 'ravox:revival',
            group_id: 'ravox',
            branch: 'Revival',
            name: 'Revival',
            description: 'Ravox first revival',
            tier: 1,
            cost: 100,
            requirements: [],
            prerequisite_ids: [],
            unlocked: true,
            purchased: false,
          },
          {
            id: 'ravox:revival_2',
            group_id: 'ravox',
            branch: 'Revival',
            name: 'Revival II',
            description: 'Ravox revival',
            tier: 2,
            cost: 250,
            requirements: ['Revival'],
            prerequisite_ids: ['ravox:revival'],
            unlocked: false,
            purchased: false,
          },
          ...['Miracles', 'Faith', 'Arms'].map((branch) => ({
            id: `necra:${branch.toLowerCase()}`,
            group_id: 'necra',
            branch,
            name: branch,
            description: `Necra ${branch}`,
            tier: 1,
            cost: 50,
            requirements: [],
            prerequisite_ids: [],
            unlocked: true,
            purchased: false,
          })),
        ],
      },
    });

    const { container } = render(<ChurchAltar />);
    fireEvent.click(screen.getByRole('button', { name: 'Paths of Devotion' }));
    expect(
      screen.getByRole('heading', { name: 'The Ten Fragmented' }),
    ).toBeTruthy();
    expect(
      container.querySelectorAll('.ChurchAltar__branchFrame'),
    ).toHaveLength(1);
    expect(screen.getByText('Astrata revival')).toBeTruthy();
    expect(screen.queryByText('Ravox revival')).toBeNull();
    expect(
      screen
        .getByRole('button', { name: 'Revival II: Unlocked, 250 favor' })
        .hasAttribute('disabled'),
    ).toBe(true);

    fireEvent.click(screen.getByRole('button', { name: 'Ravox' }));
    expect(screen.queryByText('Astrata revival')).toBeNull();
    expect(screen.getByText('Ravox revival')).toBeTruthy();
    expect(
      screen
        .getByRole('button', { name: 'Revival II: Locked, 250 favor' })
        .hasAttribute('disabled'),
    ).toBe(true);
    fireEvent.click(
      screen.getByRole('button', {
        name: 'Revival: Unlock Upgrade, 100 favor',
      }),
    );
    expect(sendAct).toHaveBeenCalledWith('purchase_devotion_upgrade', {
      upgrade: 'ravox:revival',
    });
    fireEvent.click(screen.getByRole('button', { name: 'Necra' }));
    expect(
      container.querySelectorAll('.ChurchAltar__branchFrame'),
    ).toHaveLength(3);
    expect(screen.getByText('Necra Miracles')).toBeTruthy();
    expect(screen.getByText('Necra Faith')).toBeTruthy();
    expect(screen.getByText('Necra Arms')).toBeTruthy();
    expect(screen.queryByText('Revival')).toBeNull();
    sendAct.mockRestore();
  });

  it('renders branches in tier order with the correct purchase states', () => {
    store.set(gameDataAtom, {
      divine_favor: 300,
      favor_per_minute: 0,
      offerings: [],
      can_manage_devotion: true,
      bishop_present: true,
      vicar_name: null,
      candidates: [],
      election_remaining: 0,
      eligible_voter: false,
      is_candidate: false,
      vote: null,
      devotion: {
        paths: [],
        selected_path: 'undivided',
        selected_name: 'The Ten Undivided',
        groups: [],
        upgrades: [
          {
            id: 'shepherd',
            group_id: null,
            branch: 'Communication',
            name: 'Voice of the Shepherd',
            description: 'Second tier',
            tier: 2,
            cost: 500,
            requirements: ['Voice of the Heavens'],
            prerequisite_ids: ['heavens'],
            unlocked: false,
            purchased: false,
          },
          {
            id: 'requisitions',
            group_id: null,
            branch: 'Provision',
            name: 'Divine Requisitions',
            description: 'Provision',
            tier: 1,
            cost: 300,
            requirements: [],
            prerequisite_ids: [],
            unlocked: true,
            purchased: false,
          },
          {
            id: 'heavens',
            group_id: null,
            branch: 'Communication',
            name: 'Voice of the Heavens',
            description: 'First tier',
            tier: 1,
            cost: 300,
            requirements: [],
            prerequisite_ids: [],
            unlocked: true,
            purchased: false,
          },
          {
            id: 'concord',
            group_id: null,
            branch: 'Provision',
            name: 'The Divine Concord',
            description: 'Another second tier',
            tier: 2,
            cost: 500,
            requirements: ['Divine Requisitions'],
            prerequisite_ids: ['requisitions'],
            unlocked: false,
            purchased: false,
          },
        ],
      },
    });

    const { container } = render(<ChurchAltar />);
    fireEvent.click(screen.getByRole('button', { name: 'Paths of Devotion' }));
    const branchFrames = container.querySelectorAll(
      '.ChurchAltar__branchFrame',
    );
    expect(branchFrames).toHaveLength(2);
    expect(branchFrames[0].parentElement?.getAttribute('aria-hidden')).toBe(
      'true',
    );
    const firstCommunication = screen.getByRole('group', {
      name: 'Communication branch, tier 1',
    });
    const secondCommunication = screen.getByRole('group', {
      name: 'Communication branch, tier 2',
    });
    const firstProvision = screen.getByRole('group', {
      name: 'Provision branch, tier 1',
    });
    const secondProvision = screen.getByRole('group', {
      name: 'Provision branch, tier 2',
    });
    expect(firstCommunication.parentElement).toBe(firstProvision.parentElement);
    expect(secondCommunication.parentElement).toBe(
      secondProvision.parentElement,
    );
    expect(
      firstCommunication.parentElement?.compareDocumentPosition(
        secondCommunication.parentElement!,
      ),
    ).toBe(Node.DOCUMENT_POSITION_FOLLOWING);
    expect(
      within(secondCommunication).getByText('Requires: Voice of the Heavens'),
    ).toBeTruthy();
    expect(
      within(firstProvision).getByText('Divine Requisitions'),
    ).toBeTruthy();
    expect(
      screen
        .getByRole('button', {
          name: 'Voice of the Shepherd: Locked, 500 favor',
        })
        .hasAttribute('disabled'),
    ).toBe(true);
    expect(
      screen
        .getByRole('button', {
          name: 'Voice of the Heavens: Unlock Upgrade, 300 favor',
        })
        .hasAttribute('disabled'),
    ).toBe(false);
  });

  it('confirms a path choice before submitting it', () => {
    const sendAct = spyOn(actions, 'sendAct');
    store.set(gameDataAtom, {
      divine_favor: 0,
      favor_per_minute: 0,
      offerings: [],
      can_manage_devotion: true,
      bishop_present: true,
      vicar_name: null,
      candidates: [],
      election_remaining: 0,
      eligible_voter: false,
      is_candidate: false,
      vote: null,
      devotion: {
        paths: [
          {
            id: 'undivided',
            name: 'The Ten Undivided',
            description: 'The Holy See',
          },
          {
            id: 'fragmented',
            name: 'The Ten Fragmented',
            description: 'A new path',
          },
        ],
        selected_path: null,
        selected_name: null,
        groups: [],
        upgrades: [],
      },
    });
    render(<ChurchAltar />);
    fireEvent.click(screen.getByRole('button', { name: 'Paths of Devotion' }));
    const undivided = screen.getByText('The Ten Undivided').parentElement!;
    fireEvent.click(
      within(undivided).getByRole('button', { name: 'CHOOSE PATH' }),
    );
    expect(sendAct).not.toHaveBeenCalled();
    fireEvent.click(
      within(undivided).getByRole('button', {
        name: 'CONFIRM?',
      }),
    );
    expect(sendAct).toHaveBeenCalledWith('select_devotion_path', {
      path: 'undivided',
    });
    sendAct.mockRestore();
  });

  it('shows Miracles and Revival as the first Fragmented branches', () => {
    store.set(gameDataAtom, {
      divine_favor: 500,
      favor_per_minute: 0,
      offerings: [],
      can_manage_devotion: true,
      bishop_present: true,
      vicar_name: null,
      candidates: [],
      election_remaining: 0,
      eligible_voter: false,
      is_candidate: false,
      vote: null,
      devotion: {
        paths: [],
        selected_path: 'fragmented',
        selected_name: 'The Ten Fragmented',
        groups: [{ id: 'astrata', name: 'Astrata' }],
        upgrades: ['Miracles', 'Revival', 'Faith', 'Arms'].map((branch) => ({
          id: `astrata:${branch}`,
          group_id: 'astrata',
          branch,
          name: branch,
          description: branch,
          tier: 1,
          cost: 50,
          requirements: [],
          prerequisite_ids: [],
          unlocked: true,
          purchased: false,
        })),
      },
    });

    render(<ChurchAltar />);
    fireEvent.click(screen.getByRole('button', { name: 'Paths of Devotion' }));
    const miracles = screen.getByRole('group', {
      name: 'Miracles branch, tier 1',
    });
    const revival = screen.getByRole('group', {
      name: 'Revival branch, tier 1',
    });
    const faith = screen.getByRole('group', { name: 'Faith branch, tier 1' });
    const arms = screen.getByRole('group', { name: 'Arms branch, tier 1' });
    expect(miracles.parentElement).toBe(revival.parentElement);
    expect(faith.parentElement).toBe(arms.parentElement);
    expect(miracles.compareDocumentPosition(revival)).toBe(
      Node.DOCUMENT_POSITION_FOLLOWING,
    );
    expect(revival.compareDocumentPosition(faith)).toBe(
      Node.DOCUMENT_POSITION_FOLLOWING,
    );
  });
});

describe('ChurchAltar offerings', () => {
  afterEach(resetStore);

  it('displays the sorted offerings and their diminished rates', () => {
    store.set(gameDataAtom, {
      divine_favor: 0,
      favor_per_minute: 3.875,
      offerings: [
        {
          ref: '1',
          name: 'Diamond ring',
          icon: '',
          value: 300,
          favor_per_minute: 3,
        },
        {
          ref: '2',
          name: 'Gold ring',
          icon: '',
          value: 100,
          favor_per_minute: 0.75,
        },
        {
          ref: '3',
          name: 'Another ring',
          icon: '',
          value: 100,
          favor_per_minute: 0.125,
        },
      ],
      can_manage_devotion: false,
      bishop_present: false,
      vicar_name: null,
      candidates: [],
      election_remaining: 0,
      eligible_voter: false,
      is_candidate: false,
      vote: null,
      devotion: {
        paths: [],
        selected_path: null,
        selected_name: null,
        groups: [],
        upgrades: [],
      },
    });

    render(<ChurchAltar />);
    const offerings = screen.getAllByRole('button', {
      name: /favor \/ minute/,
    });
    expect(offerings.map((item) => item.title)).toEqual([
      'Take Diamond ring from the altar',
      'Take Gold ring from the altar',
      'Take Another ring from the altar',
    ]);
    expect(offerings[2].textContent).toContain('0.125 favor / minute');
    expect(
      screen.getByText(/Currently generating 3.875 Divine Favor/),
    ).toBeTruthy();
  });
});
