type Skin = {
  theme: string;
  sounds: string;
  swatch: string;
};

export const SKINS: Record<string, Skin | undefined> = {
  vellum: {
    theme: 'parchment-vellum',
    sounds: 'paper',
    swatch: '#dcca9f',
  },
  parchment: {
    theme: 'parchment',
    sounds: 'book',
    swatch: '#b69e69',
  },
  leatherbound: {
    theme: 'parchment-leatherbound',
    sounds: 'leather',
    swatch: '#5a432a',
  },
  classic_black: {
    theme: 'parchment-classic-black',
    sounds: 'book',
    swatch: '#1a0b0b',
  },
  azurite: {
    theme: 'parchment-azurite',
    sounds: 'stone',
    swatch: '#304367',
  },
  azure_green: {
    theme: 'parchment-oaken',
    sounds: 'book',
    swatch: '#305339',
  },
  azure_purple: {
    theme: 'parchment-raneshen',
    sounds: 'leather',
    swatch: '#6b3c86',
  },
  azure_gilbranze: {
    theme: 'parchment-gilbranze',
    sounds: 'stone',
    swatch: '#94712e',
  },
  azure_psydonic: {
    theme: 'parchment-psydonic',
    sounds: 'stone',
    swatch: '#7d8894',
  },
  azure_lingyue: {
    theme: 'parchment-lingyue',
    sounds: 'paper',
    swatch: '#6d2b27',
  },
};
