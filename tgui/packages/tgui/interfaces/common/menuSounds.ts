import { useEffect, useRef } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackend } from 'tgui/backend';
import { SKINS } from 'tgui/layouts/skins';
import { logger } from 'tgui/logging';
import { fetchRetry } from 'tgui-core/http';

type Cue = 'press' | 'page' | 'open' | 'close' | 'save';

const BASE_GAIN = 0.8;
const PITCH_SPREAD = 0.05;
const RAPID_CLICK_MS = 500;
const RAPID_CLICK_GAIN = 0.5;
const REST_DELAY_MS = 1000;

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

const SET_CUE_FILES: Record<string, Partial<typeof CUE_FILES>> = {
  stone: { page: ['menu_slab.ogg'] },
};

const CUE_GAIN: Record<Cue, number> = {
  press: 0.75,
  page: 0.7,
  open: 0.8,
  close: 0.8,
  save: 1.2,
};

const CLICKABLE =
  '[data-sfx], button, .Button, .ImageButton__container, .Tab, .Dropdown__control, .Dropdown__menu--entry, .TitleBar__close';
const SILENT =
  '[data-sfx="none"], :disabled, [aria-disabled="true"], .Button--disabled, .ImageButton--disabled, .ImageButton--noAction';
const CHECKBOX = '.fa-square-o, .fa-check-square-o';
const BUTTONS_ONLY = '.PreferencesMenu';

const hasHandCursor = (target: Element) =>
  !target.closest(BUTTONS_ONLY) &&
  window.getComputedStyle(target).cursor === 'pointer';

const cueForTarget = (target: EventTarget | null): Cue | null => {
  if (!(target instanceof Element)) return null;
  if (target.closest(SILENT)) return null;
  const hit =
    target.closest(CLICKABLE) ?? (hasHandCursor(target) ? target : null);
  if (!hit) return null;

  const override = hit.getAttribute('data-sfx');
  if (override) return override as Cue;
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

  filesFor(cue: Cue, set: string) {
    return cue === 'press'
      ? (PRESS_FILES[set] ?? PRESS_FILES.book)
      : (SET_CUE_FILES[set]?.[cue] ?? CUE_FILES[cue]);
  }

  preload(cues: Cue[], set: string) {
    this.context ??= new AudioContext();
    for (const file of cues.flatMap((cue) => this.filesFor(cue, set))) {
      this.load(file, this.context);
    }
  }

  load(file: string, context: AudioContext) {
    this.buffers[file] ??= fetchRetry(resolveAsset(file))
      .then((response) => response.arrayBuffer())
      .then((bytes) => context.decodeAudioData(bytes))
      .catch((error) => {
        logger.log('Failed to load menu sound', file, error);
        delete this.buffers[file];
        return null;
      });
    return this.buffers[file];
  }

  async play(cue: Cue, set: string, volume: number) {
    if (volume <= 0) return;
    this.context ??= new AudioContext();
    const context = this.context;

    const rapidClickGain = this.rapidClickGain();
    const files = this.filesFor(cue, set);
    const fresh = files.filter((file) => file !== this.lastFile[cue]);
    const pool = fresh.length ? fresh : files;
    const file = pool[Math.floor(Math.random() * pool.length)];
    this.lastFile[cue] = file;

    try {
      if (context.state === 'suspended') await context.resume();
      const buffer = await this.load(file, context);
      if (!buffer) return;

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

  rest() {
    if (this.context?.state === 'running') this.context.suspend();
  }
}

const player = new MenuSoundPlayer();

const TEXTURE_SOUNDS: Record<string, string | undefined> = {
  paper: 'paper',
  leather: 'leather',
  stone: 'stone',
  wood: 'book',
};

const PRESS_ONLY: Cue[] = ['press'];
const ALL_CUES: Cue[] = ['press', 'page', 'open', 'close', 'save'];

const useSoundSettings = () => {
  const { config } = useBackend();
  const sounds = config?.menu_sounds;
  const skin = config?.window?.parchment_skin;
  const texture = config?.window?.texture ?? 'default';

  const enabled = !!sounds?.enabled;
  const volume = sounds?.volume ?? 0;
  const set =
    sounds?.set === 'match'
      ? (TEXTURE_SOUNDS[texture] ?? SKINS[skin ?? '']?.sounds ?? 'book')
      : (sounds?.set ?? 'book');
  const voice = [enabled, set, sounds?.set === 'match' && skin].join('/');

  const latest = useRef({ enabled, set, volume });
  latest.current = { enabled, set, volume };

  const play = (cue: Cue) => {
    const current = latest.current;
    if (current.enabled) player.play(cue, current.set, current.volume);
  };

  return { enabled, play, set, voice };
};

export const useMenuCues = () => {
  const { enabled, play, set, voice } = useSoundSettings();

  useEffect(() => {
    if (enabled) player.preload(ALL_CUES, set);
  }, [enabled, set]);

  return { play, voice };
};

export const useClickSounds = (suspended: boolean) => {
  const { enabled, play, set } = useSoundSettings();
  const active = enabled && !suspended;

  useEffect(() => {
    if (active) {
      player.preload(PRESS_ONLY, set);
      return;
    }
    const timer = setTimeout(() => player.rest(), REST_DELAY_MS);
    return () => clearTimeout(timer);
  }, [active, set]);

  useEffect(() => {
    const onPointerDown = (event: PointerEvent) => {
      if (event.button !== 0) return;
      const cue = cueForTarget(event.target);
      if (cue) play(cue);
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.repeat || (event.key !== 'Enter' && event.key !== ' ')) return;
      if (
        event.target instanceof HTMLInputElement ||
        event.target instanceof HTMLTextAreaElement
      ) {
        return;
      }
      const cue = cueForTarget(event.target);
      if (cue) play(cue);
    };

    document.addEventListener('pointerdown', onPointerDown, true);
    document.addEventListener('keydown', onKeyDown, true);
    return () => {
      document.removeEventListener('pointerdown', onPointerDown, true);
      document.removeEventListener('keydown', onKeyDown, true);
    };
  }, []);
};
