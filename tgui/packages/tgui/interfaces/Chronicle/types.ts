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

export type ChronicleData = {
  statistics: StatisticsSnapshot;
};
