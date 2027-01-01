import { usePopupId } from 'pm/popups';
import { useEffect, useRef } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackend, useBackendStrict } from 'tgui/backend';
import { logger } from 'tgui/logging';
import { fetchRetry } from 'tgui-core/http';
import type { AllPagesData } from './data';

type Cue = 'press' | 'page' | 'open' | 'close' | 'save';

const BASE_GAIN = 0.8;
const PITCH_SPREAD = 0.05;
const RAPID_CLICK_MS = 500;
const RAPID_CLICK_GAIN = 0.5;

const CUE_FILES: Record<Exclude<Cue, 'press'>, string[]> = {
  page: ['menu_page_1.ogg', 'menu_page_2.ogg'],
  open: ['menu_open.ogg'],
  close: ['menu_close.ogg'],
  save: ['menu_save.ogg'],
};

const PRESS_FILES: Record<string, string[]> = {
  stone: ['menu_stone.ogg'],
  leather: ['menu_leather_1.ogg', 'menu_leather_2.ogg'],
  book: ['menu_book.ogg'],
  paper: ['menu_paper.ogg'],
};

const SKIN_TO_SET: Record<string, string> = {
  classic_black: 'book',
  leatherbound: 'leather',
  parchment: 'book',
  vellum: 'paper',
  azurite: 'stone',
  azure_green: 'book',
  azure_purple: 'leather',
  azure_gilbranze: 'stone',
  azure_psydonic: 'stone',
  azure_lingyue: 'paper',
};

const CUE_GAIN: Record<Cue, number> = {
  press: 0.75,
  page: 0.7,
  open: 0.8,
  close: 0.8,
  save: 1.2,
};

const ALL_FILES = [
  ...Object.values(CUE_FILES),
  ...Object.values(PRESS_FILES),
].flat();

const CLICKABLE =
  '[data-sfx], button, .Button, .ImageButton__container, .Tab, .Dropdown__control, .Dropdown__menu--entry';
const SILENT =
  '[data-sfx="none"], :disabled, .Button--disabled, .ImageButton--disabled, .ImageButton--noAction, .PreferencesMenu__Row__Choice';
const NAV_BUTTON = '.PreferencesMenu__Nav--tab, .PreferencesMenu__Nav--rail';
const MAIN_TAB = '.PreferencesMenu__Header .PreferencesMenu__Nav--tab';
const CHECKBOX = '.fa-square-o, .fa-check-square-o';

export const cueForTarget = (target: EventTarget | null): Cue | null => {
  if (!(target instanceof Element)) return null;
  const hit = target.closest(CLICKABLE);
  if (!hit || target.closest(SILENT)) return null;

  const override = hit.getAttribute('data-sfx');
  if (override) return override as Cue;
  if (hit.matches(NAV_BUTTON)) {
    if (hit.matches('.PreferencesMenu__Nav--selected')) return null;
    return hit.matches(MAIN_TAB) ? 'page' : null;
  }
  return hit.querySelector(CHECKBOX) ? null : 'press';
};

class MenuSoundPlayer {
  context: AudioContext | null = null;
  buffers: Record<string, Promise<AudioBuffer | null>> = {};
  lastFile: Partial<Record<Cue, string>> = {};
  lastPlayed = Number.NEGATIVE_INFINITY;

  rapidClickGain() {
    const now = performance.now();
    const elapsed = Math.min((now - this.lastPlayed) / RAPID_CLICK_MS, 1);
    this.lastPlayed = now;
    return RAPID_CLICK_GAIN + (1 - RAPID_CLICK_GAIN) * elapsed;
  }

  preload() {
    this.context ??= new AudioContext();
    for (const file of ALL_FILES) {
      this.load(file, this.context);
    }
  }

  load(file: string, context: AudioContext) {
    this.buffers[file] ??= fetchRetry(resolveAsset(file))
      .then((response) => response.arrayBuffer())
      .then((bytes) => context.decodeAudioData(bytes))
      .catch((error) => {
        logger.log('Failed to load menu sound', file, error);
        return null;
      });
    return this.buffers[file];
  }

  async play(cue: Cue, set: string, volume: number) {
    if (volume <= 0) return;
    this.context ??= new AudioContext();
    const context = this.context;

    const rapidClickGain = this.rapidClickGain();
    const files =
      cue === 'press'
        ? (PRESS_FILES[set] ?? PRESS_FILES.book)
        : CUE_FILES[cue];
    const fresh = files.filter((file) => file !== this.lastFile[cue]);
    const pool = fresh.length ? fresh : files;
    const file = pool[Math.floor(Math.random() * pool.length)];
    this.lastFile[cue] = file;

    try {
      if (context.state === 'suspended') await context.resume();
      const buffer = await this.load(file, context);
      if (!buffer || context !== this.context) return;

      const source = context.createBufferSource();
      const gain = context.createGain();
      source.buffer = buffer;
      source.playbackRate.value =
        1 - PITCH_SPREAD + Math.random() * PITCH_SPREAD * 2;
      gain.gain.value =
        CUE_GAIN[cue] * BASE_GAIN * (volume / 100) * rapidClickGain;
      source.connect(gain).connect(context.destination);
      source.start();
    } catch (error) {
      logger.log('Failed to play menu sound', file, error);
    }
  }

  close() {
    this.context?.close();
    this.context = null;
    this.buffers = {};
  }
}

export const useMenuSounds = () => {
  const { config } = useBackend();
  const { data } = useBackendStrict<AllPagesData>();
  const { menu_sounds, menu_sound_set, menu_sound_volume } = data;
  const [popupId] = usePopupId();

  const enabled = !!menu_sounds;
  const skin = (config?.window as { parchment_skin?: string } | undefined)
    ?.parchment_skin;
  const set =
    menu_sound_set === 'match'
      ? (SKIN_TO_SET[skin ?? ''] ?? 'book')
      : menu_sound_set;

  const player = useRef<MenuSoundPlayer | null>(null);
  const latest = useRef({ enabled, set, volume: menu_sound_volume });
  latest.current = { enabled, set, volume: menu_sound_volume };

  const play = (cue: Cue) => {
    const current = latest.current;
    if (!current.enabled) return;
    player.current ??= new MenuSoundPlayer();
    player.current.play(cue, current.set, current.volume);
  };

  useEffect(() => {
    if (!enabled) return;
    player.current ??= new MenuSoundPlayer();
    player.current.preload();
  }, [enabled]);

  useEffect(() => {
    const onPointerDown = (event: PointerEvent) => {
      if (event.button !== 0) return;
      const cue = cueForTarget(event.target);
      if (cue) play(cue);
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.repeat || (event.key !== 'Enter' && event.key !== ' ')) return;
      if (event.target instanceof HTMLInputElement) return;
      const cue = cueForTarget(event.target);
      if (cue) play(cue);
    };

    document.addEventListener('pointerdown', onPointerDown, true);
    document.addEventListener('keydown', onKeyDown, true);
    return () => {
      document.removeEventListener('pointerdown', onPointerDown, true);
      document.removeEventListener('keydown', onKeyDown, true);
      player.current?.close();
      player.current = null;
    };
  }, []);

  const lastPopup = useRef(popupId);
  useEffect(() => {
    if (lastPopup.current === popupId) return;
    lastPopup.current = popupId;
    play(popupId ? 'open' : 'close');
  }, [popupId]);

  const voice = [enabled, set, menu_sound_set === 'match' && skin].join('/');
  const lastVoice = useRef(voice);
  useEffect(() => {
    if (lastVoice.current === voice) return;
    lastVoice.current = voice;
    play('press');
  }, [voice]);
};
