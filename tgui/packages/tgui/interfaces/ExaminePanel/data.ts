import type { BooleanLike } from 'tgui-core/react';

export type ExaminePanelData = {
  // Identity
  character_name: string;
  headshot: string;
  artist_credit: string | null;
  artist_link: string | null;
  obscured: boolean;
  // Descriptions
  flavor_text: string;
  ooc_notes: string;
  // Descriptions, but requiring manual input to see
  flavor_text_nsfw: string;
  ooc_notes_nsfw: string;
  img_gallery: string[];
  nsfw_img_gallery: string[];
  ooc_extra_image: string;
  nsfw_ooc_extra_image: string;
  is_playing: boolean;
  has_song: boolean;
  is_vet: boolean;
  is_donator: boolean;
  is_naked: boolean;
  examine_theme: string | null;
  textured_flavortext?: BooleanLike;
  textured_ooc_notes?: BooleanLike;
};
