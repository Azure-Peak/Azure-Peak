/**
 * SPDX-License-Identifier: MIT
 */

// Colours live in DiceBuilder.scss.
const GOD_BY_STAT: Record<string, string> = {
  strength: 'ravox',
  perception: 'dendor',
  intelligence: 'noc',
  willpower: 'graggar',
  constitution: 'malum',
  speed: 'matthios',
  fortune: 'xylix',
  charisma: 'baotha',
};

export function godClass(stat: string) {
  const god = GOD_BY_STAT[stat.toLowerCase()];
  return god ? `DiceBuilder__God--${god}` : '';
}
