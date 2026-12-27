import type { EconomicChronicleData } from '../EconomicChronicle/types';

export type ChronicleTab =
  | 'statistics'
  | 'notables'
  | 'economics'
  | 'gods'
  | 'influences'
  | 'church'
  | 'heroes'
  | 'villains'
  | 'outlaws'
  | 'blood_toll'
  | 'whispers';

export type StatRow = {
  label: string;
  color: string;
  value: number;
};

export type FeaturedEntry = {
  name: string;
  count: number;
};

export type FeaturedCategory = {
  key: string;
  name: string;
  color: string;
  is_object: boolean;
  admin_only: boolean;
  entries: FeaturedEntry[];
};

export type LeadingGod = {
  name: string;
  color: string;
};

export type StatisticsSnapshot = {
  gods: {
    influential: LeadingGod | null;
    reigning: LeadingGod | null;
  };
  general: StatRow[];
  census: {
    ruler_patron: string;
    people: StatRow[];
    races: StatRow[];
  };
  featured: FeaturedCategory[];
};

export type CountRow = {
  label: string;
  value: number;
};

export type TollGroup = {
  label: string;
  color: string;
  total: number;
  rows: CountRow[];
};

export type BloodTollSnapshot = {
  grade: {
    grade: string;
    copy: string;
    color: string;
  };
  grand_total: number;
  capita: number;
  per_capita: number;
  foes: TollGroup[];
  wilds: TollGroup;
  notorious: TollGroup[];
  notorious_plays: number[];
  notorious_average: number;
  livestock: number;
};

export type DevotionPurchase = {
  name: string;
  group: string | null;
  branch: string;
  time: string;
};

export type VicarElection = {
  started: string;
  status: string;
  winner: string | null;
  tie: boolean;
  candidates: {
    name: string;
    votes: number;
    withdrawn: boolean;
  }[];
};

export type ChurchSnapshot = {
  path: string | null;
  groups: string[];
  purchases: DevotionPurchase[];
  elections: VicarElection[];
  favor_total: number;
  favor_sources: CountRow[];
};

export type GodsSnapshot = {
  interventions: {
    name: string;
    desc: string;
  }[];
  rankings: {
    name: string;
    color: string;
    points: number;
  }[];
  event_tracks: {
    name: string;
    events: CountRow[];
  }[];
};

export type WhispersSnapshot = {
  last_words: string[];
  prayers: string[];
};

export type ChroniclePerson = {
  known: boolean;
  player?: string;
  name?: string;
  role?: string | null;
  dead?: boolean;
  objectives: {
    number: number;
    text: string;
    completed: boolean;
  }[];
};

export type VillainsSnapshot = {
  confessors: string[];
  groups: {
    name: string;
    members: ChroniclePerson[];
  }[];
  false_rumours: string[];
};

export type NotableEntry = {
  title: string;
  color: string;
  unit: string;
  person: {
    name: string;
    job: string | null;
    value: number;
    portrait: string | null;
  } | null;
};

export type NotablesSnapshot = {
  sealed: boolean;
  people: NotableEntry[];
};

export type OutlawPoster = {
  name: string;
  portrait: string | null;
};

export type OutlawsSnapshot = {
  sealed: boolean;
  posters: OutlawPoster[];
};

export type InfluenceRow = {
  label: string;
  count: number | string;
  influence: number;
};

export type FaithBlock = {
  name: string;
  color: string;
  total: number;
  rows: InfluenceRow[];
};

export type GodInfluence = {
  name: string;
  rows: InfluenceRow[];
  bonus: number;
  total: number;
};

export type InfluencesSnapshot = {
  dominant_faith: string;
  dominant_color: string;
  faiths: FaithBlock[];
  psydon: InfluenceRow[];
  ten: GodInfluence[];
  inhumen: GodInfluence[];
};

export type ChronicleData = {
  statistics: StatisticsSnapshot;
  blood_toll: BloodTollSnapshot;
  church: ChurchSnapshot;
  gods: GodsSnapshot;
  whispers: WhispersSnapshot;
  heroes: ChroniclePerson[];
  villains: VillainsSnapshot;
  notables: NotablesSnapshot;
  outlaws: OutlawsSnapshot;
  influences: InfluencesSnapshot;
  psydon_lives: boolean;
  economics: EconomicChronicleData;
};
