//! WARNING: This file is not the same as /tg/'s! Be careful when updating!
import type { ExtractAtomValue } from 'jotai';
import type { sendAct } from './act';
import type { backendStateAtom } from './store';

type BinaryIO = 0 | 1;

type Client = {
  address: string;
  ckey: string;
  computer_id: string;
};

type IFace = {
  layout: string;
  name: string;
};

type TguiWindow = {
  fancy: BinaryIO;
  key: string;
  locked: BinaryIO;
  parchment_skin?: string;
  scale: BinaryIO;
  size: [number, number];
  textures?: BinaryIO;
  texture?: string;
  drawings?: BinaryIO;
  theme: string;
};

type MenuSounds = {
  enabled: BinaryIO;
  set: string;
  volume: number;
};

type User = {
  name: string;
  observer: number;
};

export type Config = {
  client: Client;
  interface: IFace;
  menu_sounds?: MenuSounds;
  refreshing: BinaryIO;
  status: number;
  title: string;
  user: User;
  window: TguiWindow;
};

export type DebugState = {
  debugLayout: boolean;
  kitchenSink: boolean;
};

export type BackendState<TData> = ExtractAtomValue<typeof backendStateAtom> & {
  act: typeof sendAct;
  data: TData;
};

export type BackendStateStrict<TData> = Omit<
  ExtractAtomValue<typeof backendStateAtom>,
  'data'
> & {
  act: typeof sendAct;
  data: TData;
};
