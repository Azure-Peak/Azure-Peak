export type PollSnapshot = {
  total: number;
  noble: number;
  clergy: number;
  inquisition: number;
  courtier: number;
  garrison: number;
  guilds: number;
  merchant: number;
  burgher: number;
  scholar: number;
  adventurer: number;
  mercenary: number;
  peasant: number;
  levies: number;
  arrears: number;
  forgiven: number;
  recovered: number;
};

export type RoyalSnapshot = {
  total: number;
  contract_levy: number;
  headeater_levy: number;
  import_tariff: number;
  export_duty: number;
  recovered_spoils: number;
  other_fees: number;
};

export type ExemptSnapshot = {
  total: number;
  contract: number;
  headeater: number;
  import: number;
  export: number;
  fines: number;
  poll_levy: number;
};

export type StandingSnapshot = {
  revenue: number;
  fulfilled: number;
  expired: number;
  petitioned: number;
  petition_pledge_spent: number;
};

export type TreasurySnapshot = {
  starting: number;
  rural_taxes: number;
  poll: PollSnapshot;
  royal: RoyalSnapshot;
  exempt: ExemptSnapshot;
  fines_income: number;
  stockpile_revenue: number;
  stockpile_direct_imports: number;
  standing: StandingSnapshot;
  shortages_ended: number;
  banditry_owed: number;
  banditry_hoard: number;
  treasury_debt_repaid: number;
  treasury_debt_owed: number;
  bankruptcy_count: number;
  arrears_count: number;
  forfeiture_amount: number;
  forfeiture_count: number;
  total_revenue: number;
  total_expenses: number;
  other_income: number;
  unattributed_expenses: number;
  net_treasury: number;
  foreign_trade_volume: number;
  effective_tax_rate: number | null;
  exemption_share: number | null;
  taxes_evaded: number;
};

export type EconomySnapshot = {
  mammons_held: number;
  mammons_deposited: number;
  mammons_withdrawn: number;
  noble_income: number;
  bathmatron_vault: number;
  sold_to_stockpile: number;
  taxes_evaded: number;
  trade_exported_real: number;
  trade_exported_bm: number;
  trade_exported_total: number;
  trade_imported: number;
  merchant_levy_collected: number;
  merchant_levy_taxed: number;
  gnome_margin: number;
  favor_from_sendoffs: number;
  favor_from_navigator: number;
  favor_from_goldface: number;
  favor_from_silverface: number;
  favor_penalties: number;
  favor_high: number;
  goldface: number;
  silverface: number;
  copperface: number;
  purity: number;
  peddler: number;
};

export type RealmRow = {
  name: string;
  hails: number;
  avg_dock_min: number | null;
  favor_earned: number;
};

export type ShipSnapshot = {
  realms: RealmRow[];
  total_hails: number;
};

export type RealBucket = {
  name: string;
  sold: number;
  relieved: number;
};

export type BmBucket = {
  name: string;
  sold: number;
};

export type BucketSnapshot = {
  real: RealBucket[];
  black_market: BmBucket[];
};

export type ContractsSnapshot = {
  generated_total: number;
  generated_pool: number;
  generated_rumor: number;
  generated_defense: number;
  taken_total: number;
  taken_pool: number;
  taken_rumor: number;
  taken_defense: number;
  completed_total: number;
  completed_pool: number;
  completed_rumor: number;
  completed_defense: number;
  abandoned: number;
  rerolled: number;
  lapse_refunded: number;
  withdrawn: number;
  mammons_paid: number;
  mammons_taxed: number;
  mammons_forfeited: number;
  mammons_refunded: number;
  guild_cut: number;
  lapsed_pool: number;
  lapsed_rumor: number;
  lapsed_defense: number;
  players_total: number;
  participants_total: number;
  joined_total: number;
  connected_total: number;
  types: ContractStatRow[];
  regions: ContractStatRow[];
  groups: ContractStatRow[];
};

export type ContractStatRow = {
  name: string;
  posted: number;
  taken: number;
  lapsed: number;
  players: number;
  participants: number;
  completed: number;
  failed: number;
  abandoned: number;
  withdrawn: number;
  paid: number;
  wait_ds: number;
  run_ds: number;
  party: number;
  deaths: number;
};

export type RoyalFavorsSnapshot = {
  pledge_generated: number;
  pledge_consumed: number;
  pledge_unused: number;
  rumor_generated: number;
  rumor_consumed: number;
  rumor_unused: number;
};

export type MaterialFlowColumn = {
  code: string;
  label: string;
  dir: 'in' | 'out';
};

export type MaterialFlowCategory = {
  code: string;
  label: string;
};

export type MaterialFlowRow = {
  name: string;
  cat: string | null;
  cells: Record<string, number>;
  in: number;
  out: number;
  open: number;
  net: number;
};

export type MaterialFlowSnapshot = {
  columns: MaterialFlowColumn[];
  categories: MaterialFlowCategory[];
  rows: MaterialFlowRow[];
  column_totals: Record<string, number>;
  total_in: number;
  total_out: number;
  total_net: number;
  total_open: number;
  total_mammons: number;
  scrap_value: number;
};

export type CrownExpenseRow = {
  name: string;
  amount: number;
};

export type CrownExpenseGroup = {
  name: string;
  rows: CrownExpenseRow[];
  total: number;
};

export type CrownExpenseSnapshot = {
  groups: CrownExpenseGroup[];
  total: number;
};

export type DungeonClearRow = {
  name: string;
  region: string | null;
  clears: number;
};

export type VenturesSnapshot = {
  orders_taken: number;
  orders_delivered: number;
  orders_seized: number;
  orders_failed: number;
  paid_to_carriers: number;
  paid_to_bathhouse: number;
  paid_for_seizures: number;
  deposits_lost: number;
  bathhouse_vault_income: number;
  bathhouse_vault_tithe: number;
  bathhouse_vault_artifacts: number;
  keep_vault_income: number;
  keep_vault_artifacts: number;
  artifacts_shipped: number;
  artifact_revenue: number;
  artifact_favor: number;
  dungeons_cleared: number;
  challenges_taken: number;
  challenges_won: number;
  valuables_value: number;
  threat_bands: number;
  blockades_fired: number;
  blockades_cleared: number;
  dungeons: DungeonClearRow[];
};

export type EconomicsPage =
  | 'realm'
  | 'trade'
  | 'materials'
  | 'contracts'
  | 'ventures';

export type EconomicChronicleData = {
  treasury_balance: number;
  treasury: TreasurySnapshot;
  economy: EconomySnapshot;
  ships: ShipSnapshot;
  buckets: BucketSnapshot;
  contracts: ContractsSnapshot;
  royal_favors: RoyalFavorsSnapshot;
  materials: MaterialFlowSnapshot;
  crown_expenses: CrownExpenseSnapshot;
  ventures: VenturesSnapshot;
};
