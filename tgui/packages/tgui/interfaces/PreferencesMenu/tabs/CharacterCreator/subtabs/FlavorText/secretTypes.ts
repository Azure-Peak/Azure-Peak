export const SECRET_TYPES = [
  // Disabled or undesired antagonists can still be included but parked until support is restored for them.
  /*
  {
    value: 'ascendant',
    displayText: 'Ascendant',
    editorName: 'Ascendant',
    helpText: `Only Ascendants can see this information.`,
  },
  {
    value: 'aspirant',
    displayText: 'Aspirant',
    editorName: 'Aspirant',
    helpText: `Only Aspirants can see this information.`,
  },
  */
  {
    value: 'assassin',
    displayText: 'Assassin (Targeted)',
    editorName: 'Targeted',
    helpText: `Only Assassins can see this information. Use it to provide a reason why your character had been targeted by the Assassins of the Dark Star.`,
  },
  {
    value: 'bandit',
    displayText: 'Bandit',
    editorName: 'Bandit',
    helpText: `Only Bandits can see this information. Use it to provide a weakness, valuable possession, hidden dealing, or other truth that may give them a reason to rob, threaten, or take an interest in your character.`,
  },
  {
    value: 'dreamwalker',
    displayText: 'Dreamwalker (Marked)',
    editorName: 'Marked',
    helpText: `Only Dreamwalkers can see this information. Use it to provide a truth that may be uncovered through their connection to your character.`,
  },
  {
    value: 'gnoll',
    displayText: 'Gnoll',
    editorName: 'Gnoll',
    helpText: `Only Gnolls can see this information. Use it to provide a reason why your character may be targeted by the Chosen of the Sinistar.`,
  },
  {
    value: 'hag',
    displayText: 'Hag',
    editorName: 'Hag',
    helpText: `Only Hags can see this information. Use it to provide a truth they may exploit, bargain over, or use against your character.`,
  },
  {
    value: 'lich',
    displayText: 'Lich',
    editorName: 'Lich',
    helpText: `Only Liches can see this information. Use it to provide a forbidden truth, buried ambition, occult interest, or vulnerability that an ancient and unnatural mind may recognize and exploit.`,
  },
  {
    value: 'maniac',
    displayText: 'Maniac',
    editorName: 'Maniac',
    helpText: `Only Maniacs can see this information. Use it to provide a fear, fixation, past misdeed, or vulnerability that may draw their dangerous attention toward your character.`,
  },
  {
    value: 'peasant_rebel',
    displayText: 'Rebel',
    editorName: 'Rebel',
    helpText: `Only Peasant Rebels and the Head Rebel can see this information. Use it to provide an allegiance, betrayal, abuse of authority, hidden sympathy, or other truth that may matter to those conspiring against the established order.`,
  },
  {
    value: 'vampire',
    displayText: 'Vampire',
    editorName: 'Vampire',
    helpText: `Only Vampires can see this information. Use it to provide a truth that may be uncovered through their knowledge or supernatural influence over your character.`,
  },
  {
    value: 'werewolf',
    displayText: 'Werewolf',
    editorName: 'Werewolf',
    helpText: `Only Werewolves can see this information. Use it to provide a fear, weakness, transgression, or other hidden truth that may provoke their predatory interest in your character.`,
  },
  {
    value: 'wretch',
    displayText: 'Wretch',
    editorName: 'Wretch',
    helpText: `Only Wretches and Gnolls can see this information. Use it to provide a shame, forbidden connection, desperate bargain, or dark deed that another outcast may recognize and use against your character.`,
  },
] as const;

export type SecretType = (typeof SECRET_TYPES)[number]['value'];
