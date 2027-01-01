#define QUEST_DIFFICULTY_EASY "Easy"
#define QUEST_DIFFICULTY_MEDIUM "Medium"
#define QUEST_DIFFICULTY_HARD "Hard"
#define QUEST_DIFFICULTY_NOTORIOUS "Notorious"
#define QUEST_DIFFICULTY_INFAMOUS "Infamous"
#define QUEST_DIFFICULTY_INCURSION "Incursion"
#define QUEST_DIFFICULTY_SPECIAL "Special"

#define QUEST_RETRIEVAL "Retrieval"
#define QUEST_COURIER "Courier"
#define QUEST_KILL_EASY "Kill"
#define QUEST_CLEAR_OUT "Clear Out"
#define QUEST_RAID "Raid"
#define QUEST_INCURSION "Incursion"
#define QUEST_BOUNTY "Bounty"
#define QUEST_RECOVERY "Recovery"
#define QUEST_BLOCKADE_DEFENSE "Blockade Defense"
#define QUEST_HOARD_RECOVERY "Hoard Recovery"
#define QUEST_TOWNER_SMITH_CARAVAN "Smith Caravan"
#define QUEST_TOWNER_MINER_OREVEIN "Ore Vein"
#define QUEST_TOWNER_CLINIC_CARAVAN "Clinic Caravan"
#define QUEST_TOWNER_MISSING_RUNNER "Missing Runner"
#define QUEST_TOWNER_TAILOR_CARAVAN "Tailor Caravan"
#define QUEST_TOWNER_CLAY_DEPOSIT "Clay Deposit"
#define QUEST_TOWNER_FOOD_CARAVAN "Food Caravan"
#define QUEST_TOWNER_CHEESEMAKER_CARAVAN "Cheesemaker Caravan"
#define QUEST_TOWNER_BUILDING_SUPPLIES "Building Supplies"
#define QUEST_TOWNER_VALUABLES "Valuables"
#define QUEST_TOWNER_FISHER_CARRIAGE "Fisher Carriage"
#define QUEST_NOTORIOUS_BOUNTY "Notorious Bounty"
#define QUEST_INFAMOUS_BOUNTY "Infamous Bounty"
#define QUEST_PURGE "Purge"
#define QUEST_GM_KILL "Special Hunt"
#define QUEST_GM_RECOVERY "Special Recovery"

#define QUEST_CHRONICLE_ORDER_KILL_EASY 1
#define QUEST_CHRONICLE_ORDER_CLEAR_OUT 2
#define QUEST_CHRONICLE_ORDER_RAID 3
#define QUEST_CHRONICLE_ORDER_INCURSION 4
#define QUEST_CHRONICLE_ORDER_BOUNTY 5
#define QUEST_CHRONICLE_ORDER_NOTORIOUS_BOUNTY 6
#define QUEST_CHRONICLE_ORDER_INFAMOUS_BOUNTY 7
#define QUEST_CHRONICLE_ORDER_PURGE 8
#define QUEST_CHRONICLE_ORDER_RECOVERY 9
#define QUEST_CHRONICLE_ORDER_RETRIEVAL 10
#define QUEST_CHRONICLE_ORDER_COURIER 11
#define QUEST_CHRONICLE_ORDER_BLOCKADE_DEFENSE 12
#define QUEST_CHRONICLE_ORDER_HOARD_RECOVERY 13
#define QUEST_CHRONICLE_ORDER_TOWNER 20
#define QUEST_CHRONICLE_ORDER_GM 30
#define QUEST_CHRONICLE_ORDER_DEFAULT 100

#define QUEST_TURNIN_SELF 1
#define QUEST_TURNIN_FELLOWSHIP 2
#define QUEST_TURNIN_OFFICIAL 3

#define TOWNER_POSTING_TIER_MEDIUM "medium"
#define TOWNER_POSTING_TIER_HARD "hard"
#define TOWNER_POSTING_TIER_PERILOUS "perilous"

#define TOWNER_POSTING_COST_MEDIUM 75
#define TOWNER_POSTING_COST_HARD 150
#define TOWNER_POSTING_COST_PERILOUS 260

#define TOWNER_POSTING_CROWN_COST_MULT 2
#define TOWNER_POSTING_COMPANY_COST_MULT 1.5

#define TOWNER_FUNDER_PERSONAL "personal"
#define TOWNER_FUNDER_CROWN "crown"
#define TOWNER_FUNDER_COMPANY "company"
#define TOWNER_FUNDER_PLEDGE "pledge"

#define TOWNER_MAX_ACTIVE_POSTINGS 5

#define TOWNER_REWARD_MULT 0.75
#define TOWNER_REWARD_BASE 25
#define TOWNER_REWARD_CAP_MEDIUM 260
#define TOWNER_REWARD_CAP_HARD 450
#define TOWNER_REWARD_CAP_PERILOUS 1125

#define TOWNER_CARAVAN_TP_BUDGET_MEDIUM 80
#define TOWNER_CARAVAN_TP_BUDGET_HARD 150

#define TOWNER_OREVEIN_TP_BUDGET_MEDIUM 80
#define TOWNER_OREVEIN_TP_BUDGET_HARD 150

// Perilous fights exactly like an Incursion, shared by every towner type.
#define TOWNER_PERILOUS_TP_BUDGET QUEST_TP_BUDGET_INCURSION

// Flat sweetener layered on combat & distance pay, shared by every towner type.
#define TOWNER_FLAT_BONUS_MEDIUM 65
#define TOWNER_FLAT_BONUS_HARD 100
#define TOWNER_FLAT_BONUS_PERILOUS 250

// Goods multiplier on a towner haul, by the region the contract lands in.
#define TOWNER_HAUL_MULT_GROVE 0.85
#define TOWNER_HAUL_MULT_COAST 1.2
#define TOWNER_HAUL_MULT_TERRORBOG 1.3
#define TOWNER_HAUL_MULT_DECAP 1.3
#define TOWNER_HAUL_MULT_UNDERDARK 1.3
#define TOWNER_MAX_REGION_TP_MULT 1.3

#define QUEST_POOL_KILL "kill"
#define QUEST_POOL_EVERGREEN "evergreen"
#define QUEST_POOL_NOTORIOUS "notorious"
#define QUEST_POOL_INFAMOUS "infamous"

// Relative odds of each type to generate within their own pool
// KILL pool (Kill quests dependent on regional threats to generate)
#define QUEST_POOL_WEIGHT_KILL_EASY 25
#define QUEST_POOL_WEIGHT_CLEAR_OUT 25
#define QUEST_POOL_WEIGHT_RAID 30
#define QUEST_POOL_WEIGHT_INCURSION 10
#define QUEST_POOL_WEIGHT_BOUNTY 15
#define QUEST_POOL_WEIGHT_RECOVERY 5

// EVERGREEN pool (Fetch quests that will always be available)
#define QUEST_POOL_WEIGHT_RETRIEVAL 55
#define QUEST_POOL_WEIGHT_COURIER 45

// NOTORIOUS pool - We don't want them to compete with regular quests or their landmarks.
#define QUEST_POOL_WEIGHT_NOTORIOUS_BOUNTY 100
#define QUEST_POOL_WEIGHT_INFAMOUS_BOUNTY 100

#define QUEST_POOL_UNDERSTOCK_WEIGHT_MULT 10

// Multipliers applied to the base TP for kill request rewards
#define QUEST_KILL_THREAT_MULT 0.8
// Bounty's main target is further multiplied
#define QUEST_BOUNTY_THREAT_MULT 1
// 2x the threat point value is ideal
#define QUEST_NOTORIOUS_BOUNTY_THREAT_MULT 1.5

#define QUEST_PROCLAMATION_THREAT_MULT 1.5
#define QUEST_PROCLAMATION_THREAT_REWARD_MULT 0.6 // Slightly less efficiency
#define QUEST_PROCLAMATION_ELITE_BIAS 1
#define QUEST_PROCLAMATION_RANGED_WEIGHT_MULT 2
#define QUEST_FAST_MOB_MIN_SPD 12
#define QUEST_PROCLAMATION_PAY_MULT (1 + (QUEST_PROCLAMATION_THREAT_MULT - 1) * QUEST_PROCLAMATION_THREAT_REWARD_MULT / QUEST_KILL_THREAT_MULT)
#define QUEST_PROCLAMATION_HELP "Proclaim you are hunting the foes openly, making more of them come to defeat you but also improving the rewards and the villains ridden off."

// Max mobs for kill request to avoid lagging
#define QUEST_KILL_MAX_MOBS 20
// Floor for TP to avoid no TP mob from being spammed
#define QUEST_MOB_MIN_TP 10
#define QUEST_MOB_DUST_DELAY (5 MINUTES)
#define QUEST_HEAD_DUST_DELAY (5 SECONDS)
#define QUEST_GNOLL_MELT_DELAY (NOTORIOUS_BOUNTY_DEATH_RELEASE + 5 SECONDS)
#define QUEST_GNOLL_MELT_TIME (2 SECONDS)
#define QUEST_SPAWN_REVEAL_TIME (10 SECONDS)
#define QUEST_LANDMARK_PLAYER_RANGE 15
#define QUEST_SPAWN_RADIUS 7

#define QUEST_TP_BUDGET_KILL_EASY 35
// Easy only rolls factions whose average mob costs at most this share of its region-scaled budget
#define QUEST_EASY_MAX_FACTION_TP_SHARE 0.65
#define QUEST_TP_BUDGET_CLEAR_OUT 90
#define QUEST_TP_BUDGET_RAID 180
#define QUEST_TP_BUDGET_INCURSION 350
#define QUEST_TP_BUDGET_BOUNTY_GOONS 150
// Small starting escort so the boss isn't alone against ambient mobs and full parties.
#define QUEST_TP_BUDGET_NOTORIOUS_GOONS 50
#define QUEST_TP_BUDGET_RECOVERY 100

// TP budget variance
#define QUEST_TP_BUDGET_VARIANCE 0.25

// Bands of threat cleared on completion
#define QUEST_BANDS_KILL_EASY 1
#define QUEST_BANDS_CLEAR_OUT 2
#define QUEST_BANDS_NOTORIOUS 3
#define QUEST_BANDS_RAID 4
#define QUEST_BANDS_INCURSION 5
#define QUEST_BANDS_BOUNTY 4
#define QUEST_BANDS_RECOVERY 2
#define QUEST_BANDS_BLOCKADE 8

#define QUEST_REWARD_GLOBAL_MULT 1

// Flat reward base
#define QUEST_REWARD_BASE_FLAT 10
#define QUEST_REWARD_BASE_FETCH 12

// Flat bonus layered on by difficulty, on top of the base + tp/distance reward.
#define QUEST_DIFFICULTY_BONUS_EASY 0
#define QUEST_DIFFICULTY_BONUS_MEDIUM 0
#define QUEST_DIFFICULTY_BONUS_HARD 25
#define QUEST_DIFFICULTY_BONUS_NOTORIOUS 75
#define QUEST_DIFFICULTY_BONUS_INFAMOUS 75
#define QUEST_DIFFICULTY_BONUS_INCURSION 25

#define QUEST_DEPOSIT_EASY 5
#define QUEST_DEPOSIT_MEDIUM 10
#define QUEST_DEPOSIT_HARD 20
#define QUEST_DEPOSIT_NOTORIOUS 10
#define QUEST_DEPOSIT_INFAMOUS 20
#define QUEST_DEPOSIT_INCURSION 20


// Jobs may override via /datum/job.max_active_quests.
#define QUEST_MAX_ACTIVE_PER_PLAYER 2

#define QUEST_ACTIVE_FELLOWSHIP_BONUS_FIRST 2
#define QUEST_ACTIVE_FELLOWSHIP_BONUS_PER_MEMBER 1

#define QUEST_FELLOWSHIP_THREAT_PER_EXTRA_HARD 0.40
#define QUEST_FELLOWSHIP_REWARD_PER_EXTRA 0.20
#define QUEST_SOLO_SCALE_THREAT_FIRST 0.75
#define QUEST_SOLO_SCALE_THREAT_AFTER 0.30
// To make adding an additional head worth it, I also multiplicatively scale the reward, but cap it at +50% flat modifier so that at some point it just proportionally increases challenge instead of growing disproportionately. This also allows me to increase fellowship sizes in the future without creating a scaling issue.
#define QUEST_FELLOWSHIP_REWARD_MULT_CAP 1.5
#define QUEST_MIN_REGION_TP_MULT_MEDIUM 1.0
#define QUEST_MEDIUM_MAX_REGION_TP_MULT 1.25
#define QUEST_FELLOWSHIP_THREAT_PER_EXTRA_BLOCKADE 0.20
#define QUEST_FELLOWSHIP_THREAT_PER_EXTRA_INCURSION 0.20
#define QUEST_FELLOWSHIP_SCALE_MAX FELLOWSHIP_MAX_MEMBERS
#define QUEST_ARRIVAL_SCAN_RANGE 21

#define QUEST_MERC_LEDGER_POP_THRESHOLD 30
#define QUEST_SOLO_SIGN_COOLDOWN (30 MINUTES)
#define QUEST_INCURSION_FELLOWSHIP_REQUIREMENT 3

// Townie cannot sign contract within the first hour
#define CONTRACT_TOWNIE_GATE_TIME (1 HOURS)

#define QUEST_KILL_FRACTION 0.20
#define QUEST_KILL_CEILING_OFFSET 6

// Each tick generates up to this many kill quests across all regions; evergreen quests top up
// independently to their flat per-region targets.
#define QUEST_POOL_REGEN_INTERVAL (5 MINUTES)
#define QUEST_KILL_REGEN_PER_TICK 4

// Unclaimed listings past this threshold are rerolled in place, bypassing the per-tick cap.
#define QUEST_POOL_STALE_THRESHOLD (20 MINUTES)
#define QUEST_POOL_STALE_JITTER (10 MINUTES)
// Player-issued listings (rumor/defense) get a longer window before reroll.
#define QUEST_PLAYER_STALE_THRESHOLD (30 MINUTES)
#define QUEST_SCROLL_UNATTENDED_LAPSE (30 MINUTES)
#define QUEST_SCROLL_UNATTENDED_WARN (5 MINUTES)

#define QUEST_POOL_ROUNDSTART_MULT 1.5
#define QUEST_POOL_ROUNDSTART_GRACE (10 MINUTES)
#define QUEST_POOL_ROUNDSTART_JITTER (30 MINUTES)

#define QUEST_POOL_SCARCE_MULT 0.5
#define QUEST_POOL_SCARCITY_TIME (90 MINUTES)
#define QUEST_POOL_SUPPLY_RAMP (60 MINUTES)
#define QUEST_POOL_THREAT_MIN_WEIGHT 0.25

#define MIN_TIME_BEFORE_CANCEL_TAKEN_QUEST (30 MINUTES)

#define REFUND_ON_FAILURE 0.5
#define REFUND_ON_NOT_TAKEN 1.0

#define QUEST_ISSUE_STATUS_LAPSED "lapsed"
#define QUEST_ISSUE_STATUS_WITHDRAWN "withdrawn"
#define QUEST_ISSUE_STATUS_FAILED "failed"
#define QUEST_ISSUE_STATUS_ABANDONED "abandoned"
#define QUEST_ISSUE_STATUS_COMPLETED "completed"

// Per CKEY cap
#define QUEST_TAKE_COOLDOWN (10 MINUTES)

// After a quest reroll is generated it is locked for this long to prevent regen
#define QUEST_LANDMARK_COOLDOWN (5 MINUTES)

#define QUEST_KILL_HUNT_TIMER (20 MINUTES)
#define QUEST_KILL_HUNT_OVERTIME (2 MINUTES)
#define QUEST_KILL_HUNT_OVERTIME_MAX 5
#define QUEST_KILL_HUNT_OVERTIME_RECENT_KILL (3 MINUTES)
#define QUEST_KILL_HUNT_OVERTIME_RANGE 15
// This means that the real ceiling is 30 minutes, so long as you are actively fighting
#define QUEST_RECOVERY_DELIVERY_TIMER (30 MINUTES)
#define QUEST_GUARDIAN_LEASH_RANGE 40
#define QUEST_GUARDIAN_LEASH_GRACE (2 MINUTES)
#define QUEST_GUARDIAN_LEASH_TICK (10 SECONDS)
#define QUEST_GUARDIAN_LEASH_WATCH_RANGE 9
#define QUEST_TRIGGER_BLOCK_WARN_COOLDOWN (20 SECONDS)
// Measured as the time deducted from the timer
#define QUEST_KILL_HUNT_WARN_EARLY (2 MINUTES)
#define QUEST_KILL_HUNT_WARN_FINAL (30 SECONDS)
#define QUEST_MOB_FRESHSPAWN_TIME (60 SECONDS)
// Contract mobs let go of someone outside the contract's party after chasing them this long without being struck.
#define QUEST_MOB_PURSUIT_LIMIT (15 SECONDS)
// Rename after a delay so subtype after_creation() timers don't override it.
#define QUEST_BOSS_RENAME_DELAY (2 SECONDS)
// Delay for marking the contract gears
#define CONTRACT_GEAR_MARK_DELAY (3 SECONDS)
#define QUEST_RINGLEADER_MAX_BUDGET_SHARE 0.5

#define QUEST_LANDMARK_MAX_LOCK_DURATION (60 MINUTES)


#define NOTORIOUS_BOUNTY_POLL_TIME (20 SECONDS)
#define NOTORIOUS_BOUNTY_POLL_WIDTH 520
#define NOTORIOUS_BOUNTY_POLL_HEIGHT 300
#define NOTORIOUS_BOUNTY_REPLAY_WEIGHTS list(16, 4, 1)
#define NOTORIOUS_BOUNTY_ROLL_LABEL "a Notorious or Infamous bounty"
#define NOTORIOUS_BOUNTY_PROX_RANGE 35
#define NOTORIOUS_BOUNTY_RETRIGGER_COOLDOWN (1.5 MINUTES)
#define NOTORIOUS_BOUNTY_ARRIVAL_REPULSE_RANGE 2
#define NOTORIOUS_BOUNTY_ARRIVAL_REPULSE_THROW 3
#define NOTORIOUS_BOUNTY_ARRIVAL_MIN_DIST 5

#define NOTORIOUS_BOUNTY_HUNT_TIMER (16 MINUTES)
#define NOTORIOUS_BOUNTY_PARLEY_TIME (6 MINUTES)
#define NOTORIOUS_BOUNTY_MAX_PER_PARTY 4
#define NOTORIOUS_BOUNTY_LEASH_RANGE 40
#define NOTORIOUS_BOUNTY_GROUND_TICK (2 SECONDS)
#define NOTORIOUS_BOUNTY_FLEE_TIME (60 SECONDS)
#define NOTORIOUS_BOUNTY_FLEE_REFILL_RATE 0.5
#define NOTORIOUS_BOUNTY_FLEE_REFILL_LINE "Being near the center will replenish [NOTORIOUS_BOUNTY_GROUND_TICK * NOTORIOUS_BOUNTY_FLEE_REFILL_RATE / (1 SECONDS)] second of time per [NOTORIOUS_BOUNTY_GROUND_TICK / (1 SECONDS)] seconds inside."
#define NOTORIOUS_BOUNTY_FLEE_WARN_STEP (10 SECONDS)
#define NOTORIOUS_BOUNTY_FLEE_SOUND 'sound/misc/boatbell.ogg'
#define NOTORIOUS_BOUNTY_BORDER_COLOR "#ff3030"
#define NOTORIOUS_BOUNTY_BORDER_ALPHA 170
#define NOTORIOUS_BOUNTY_BORDER_WIDTH 4
#define NOTORIOUS_BOUNTY_INTERFERENCE_STRIKES 2
#define NOTORIOUS_BOUNTY_INTERFERENCE_STRIKE_GAP (2 SECONDS)
#define NOTORIOUS_BOUNTY_INTERFERENCE_TP 120
#define NOTORIOUS_BOUNTY_INTERFERENCE_CAP 8
#define NOTORIOUS_BOUNTY_INTERFERENCE_ESCALATION 0.5
#define NOTORIOUS_BOUNTY_INTERFERENCE_SPAWN_RANGE 4
#define NOTORIOUS_BOUNTY_INTERFERENCE_MAX_FORCES 2
#define NOTORIOUS_BOUNTY_SIDE_OUTLAWS "outlaws"
#define NOTORIOUS_BOUNTY_SIDE_HUNTERS "hunters"
#define NOTORIOUS_BOUNTY_SELF_DEFENSE_TIME (60 SECONDS)
#define NOTORIOUS_BOUNTY_INTERFERENCE_FILTER "interference_outline"
#define NOTORIOUS_BOUNTY_INTERFERENCE_COLOR_LEVY "#3b82f6"
#define NOTORIOUS_BOUNTY_INTERFERENCE_COLOR_OUTLAW "#dc2626"
#define NOTORIOUS_BOUNTY_INTERFERENCE_RANGED_BIAS 4
#define NOTORIOUS_BOUNTY_INTERFERENCE_FAST_BIAS 3
#define NOTORIOUS_BOUNTY_HUNT_TICK (10 SECONDS)
#define NOTORIOUS_BOUNTY_PARTY_DOWN_GRACE (10 SECONDS)
#define NOTORIOUS_BOUNTY_RECOVERY_TIME (10 SECONDS)

// How many players is needed for each outlaw.
#define NOTORIOUS_BOUNTY_HUNTERS_PER_BOSS 2
#define NOTORIOUS_BOUNTY_HUNT_TIMER_PER_EXTRA_BOSS (2 MINUTES)
#define NOTORIOUS_BOUNTY_NAME_ROLLS 5
#define NOTORIOUS_BOUNTY_SKIRMISH_HELP "Proclaiming will send the best of the foes after you, meaning they will have steel-equivalence armor."
#define NOTORIOUS_BOUNTY_SKIRMISH_PAY_MULT 1.25
#define NOTORIOUS_BOUNTY_LIEUTENANT_MODE_HELP "Weaker lieutenants will reinforce the outlaw instead of other stronger outlaws, making it easier if you bring more than 1 person."

#define NOTORIOUS_BOUNTY_REINFORCE_TP 140
#define NOTORIOUS_BOUNTY_REINFORCE_CAP 7
#define NOTORIOUS_BOUNTY_REINFORCE_TP_SOLO 70
#define NOTORIOUS_BOUNTY_REINFORCE_CAP_SOLO 4
#define NOTORIOUS_BOUNTY_REWARD_MULT 0.8
#define INFAMOUS_BOUNTY_REWARD_MULT 0.9
#define INFAMOUS_BOUNTY_GHOST_BONUS_MULT 1.5
#define INFAMOUS_BOUNTY_SUPPORT_CHANCE 50
#define INFAMOUS_BOUNTY_INTERFERENCE_TP 180
#define NOTORIOUS_BOUNTY_PLAYER_BONUS 80
#define NOTORIOUS_BOUNTY_PLAYER_BONUS_EXTRA 50
#define NOTORIOUS_BOUNTY_LIEUTENANT_BONUS 30 // Its still a player
// A lieutenant worth less threat than this brings escorts to make up the difference.
#define NOTORIOUS_BOUNTY_LIEUTENANT_SLOT_TP 30
#define NOTORIOUS_BOUNTY_LIEUTENANT_ESCORT_CAP 3
// Roster entries below this are only made goons when the faction has nothing better.
#define NOTORIOUS_BOUNTY_GOON_MIN_TP THREAT_LOW
// Roster weight is multiplied by threat points when picking goons so we are biased toward the dangerous one.
#define NOTORIOUS_BOUNTY_GOON_THREAT_BIAS 2
#define NOTORIOUS_BOUNTY_GOON_MAX_OVERSHOOT 1.5

// When there's not enough goons, lieutenant will be compensated for with NPC goons
#define NOTORIOUS_BOUNTY_LIEUTENANT_GOON_TP 25
#define NOTORIOUS_BOUNTY_LIEUTENANT_GOON_CAP 2

#define NOTORIOUS_BOUNTY_SUCCOUR_BLOOD 250
#define NOTORIOUS_BOUNTY_SUCCOUR_DAMAGE 50
#define NOTORIOUS_BOUNTY_SUCCOUR_RECHECK (5 SECONDS)
#define NOTORIOUS_BOUNTY_OOC_NOTE_LINE "A Notorious or Infamous Contract heals its participants when the contract ends, win or lose. But only to the point of survival. This is an OOC abstraction and should not be talked about. DNR will be respected and these characters will not receive any revival. Anyone who dies will receive the revived penalty."
#define NOTORIOUS_BOUNTY_NPC_BONUS 48
#define NOTORIOUS_BOUNTY_SOLO_SHARE 0.4
#define NOTORIOUS_BOUNTY_PLAYER_BONUS_SOLO round(NOTORIOUS_BOUNTY_PLAYER_BONUS * NOTORIOUS_BOUNTY_SOLO_SHARE, 1)
#define NOTORIOUS_BOUNTY_NPC_BONUS_SOLO round(NOTORIOUS_BOUNTY_NPC_BONUS * NOTORIOUS_BOUNTY_SOLO_SHARE, 1)

#define BOSS_CLASS_TANK "tank"
#define BOSS_CLASS_DUELIST "duelist"
#define BOSS_CLASS_RANGER "ranger"
#define BOSS_CLASS_PYROMANCER "pyromancer"
#define BOSS_CLASS_FULGURMANCER "fulgurmancer"
#define BOSS_CLASS_GEOMANCER "geomancer"
#define BOSS_CLASS_TELOMANCER "telomancer"
#define BOSS_CLASS_CRYOMANCER "cryomancer"
#define BOSS_CLASS_FERRAMANCER "ferramancer"
#define BOSS_CLASS_SPELLBLADE "spellblade"
#define BOSS_CLASS_PHALANGITE "phalangite"
#define BOSS_CLASS_MACEBEARER "macebearer"
#define BOSS_CLASS_SPELLFIST "spellfist"
#define BOSS_CLASS_GOBLIN_CHIEF "goblin_chief"
#define BOSS_CLASS_MOON_GOBLIN_CHIEF "moon_goblin_chief"
#define BOSS_CLASS_HELL_GOBLIN_CHIEF "hell_goblin_chief"
#define BOSS_CLASS_WARLORD "warlord"
#define BOSS_CLASS_SCOURGE "scourge"
#define BOSS_CLASS_LICH "lich"
#define BOSS_CLASS_WATCHER "watcher"
#define BOSS_CLASS_HERETIC "heretic"
#define BOSS_CLASS_ZIZITE "zizite"
#define BOSS_CLASS_GRAGGARITE "graggarite"
#define BOSS_CLASS_DOPPELGANGER "doppelganger"
#define BOSS_CLASS_BERSERKER "berserker"
#define BOSS_CLASS_PUGILIST "pugilist"
#define BOSS_CLASS_THESPIAN "thespian"
#define BOSS_CLASS_FALLEN_PALADIN "fallen_paladin"
#define BOSS_CLASS_BATTLEMASTER "battlemaster"
#define BOSS_CLASS_SWORDMASTER "swordmaster"
#define BOSS_CLASS_MACEMASTER "macemaster"
#define BOSS_CLASS_SPEARMASTER "spearmaster"
#define BOSS_CLASS_PURSUER "pursuer"
#define BOSS_CLASS_ASSASSIN "assassin"
#define BOSS_CLASS_DOPPELSOLDNER "doppelsoldner"
#define BOSS_CLASS_HALBERDIER "halberdier"
#define BOSS_CLASS_GEFECHTSGELEHRTER "gefechtsgelehrter"
#define BOSS_CLASS_ISENBAN "isenban"
#define BOSS_CLASS_HORNWULF "hornwulf"
#define BOSS_CLASS_VARANGIAN "varangian"
#define BOSS_CLASS_JARNKLAEDDUR "jarnklaeddur"
#define BOSS_CLASS_LEDURHALS "ledurhals"
#define BOSS_CLASS_SKEMMDARVARGUR "skemmdarvargur"
#define BOSS_CLASS_ROUTIER "routier"
#define BOSS_CLASS_ROUTIER_MACE "routier_mace"
#define BOSS_CLASS_ROUTIER_FLAIL "routier_flail"
#define BOSS_CLASS_ROUTIER_LANCER "routier_lancer"
#define BOSS_CLASS_ROUTIER_LONGSWORD "routier_longsword"
#define BOSS_CLASS_ROUTIER_STRETCHER "routier_stretcher"
#define BOSS_CLASS_FORLORN "forlorn"
#define BOSS_CLASS_JANISSARY "janissary"
#define BOSS_CLASS_ZEYBEK "zeybek"
#define BOSS_CLASS_CONDOTTIERO "condottiero"
#define BOSS_CLASS_BALESTRIERO "balestriero"
#define BOSS_CLASS_FREIFECHTER_FENCER "freifechter_fencer"
#define BOSS_CLASS_FREIFECHTER_LANCER "freifechter_lancer"
#define BOSS_CLASS_FREIFECHTER_SABRIST "freifechter_sabrist"
#define BOSS_CLASS_KOUKEN "kouken"
#define BOSS_CLASS_SZABRISTA "szabrista"
#define BOSS_CLASS_ARKASZ "arkasz"
#define BOSS_CLASS_KOZAK "kozak"
#define BOSS_CLASS_DRUZHINA "druzhina"
#define BOSS_CLASS_ALMAH "almah"
#define BOSS_CLASS_SAHIR "sahir"
#define BOSS_CLASS_SHAMAN "shaman"
#define BOSS_CLASS_HIEROPHANT "hierophant"
#define BOSS_CLASS_PONTIFEX "pontifex"
#define BOSS_CLASS_INQUISITOR "inquisitor"
#define BOSS_CLASS_ORDINATOR "ordinator"
#define BOSS_CLASS_BLACKOAK_GUARDIAN "blackoak_guardian"
#define BOSS_CLASS_BLACKOAK_ADEPT "blackoak_adept"
#define BOSS_CLASS_BLACKOAK_RANGER "blackoak_ranger"
#define BOSS_CLASS_GUNIN "gunin"
#define BOSS_CLASS_SASU "sasu"
#define BOSS_CLASS_VAQUERO "vaquero"
#define BOSS_CLASS_OUTLAW "outlaw"
#define BOSS_CLASS_FREE_BLADE "free_blade"
#define BOSS_CLASS_DESERTER "deserter"
#define BOSS_CLASS_DISGRACED_KNIGHT "disgraced_knight"
#define BOSS_CLASS_MISTWALKER "mistwalker"
#define BOSS_CLASS_PARIAH "pariah"
#define BOSS_CLASS_POACHER "poacher"
#define BOSS_CLASS_MAESTRO "maestro"
#define BOSS_CLASS_HERETIC_AZURCAEPHAN "heretic_azurcaephan"
#define BOSS_CLASS_HERETIC_SPELLFIST "heretic_spellfist"
#define BOSS_CLASS_ROGUE_MAGE "rogue_mage"
#define BOSS_CLASS_GNOLL_CHAMPION "gnoll_champion"
#define BOSS_CLASS_MINOTAUR "minotaur"
#define BOSS_CLASS_TROLL "troll"
#define BOSS_CLASS_DRAKKYN "drakkyn"

#define NOTORIOUS_BOUNTY_TRIUMPH 1
#define NOTORIOUS_BOUNTY_ENGAGE_RANGE 10
#define NOTORIOUS_BOUNTY_ENGAGED_TICKS 3
// Grace period between the boss dying and the player being released to a ghost.
#define NOTORIOUS_BOUNTY_DEATH_RELEASE (5 SECONDS)

// Marques Otava mails to the Purge issuer when a Purge heretic dies.
#define PURGE_BLOOD_MARQUES_PLAYED 8
#define PURGE_BLOOD_MARQUES_NPC 2
#define PURGE_POSTING_COST 100
#define PURGE_SUCCESS_REFUND 1
#define PURGE_LIEUTENANT_SLOT_TP 65
#define PURGE_COOLDOWN (15 MINUTES)
#define PURGE_HUNT_TIMER (20 MINUTES)


#define QUEST_SOURCE_POOL "pool"
#define QUEST_SOURCE_RUMOR "rumor"
#define QUEST_SOURCE_DEFENSE "defense"
#define QUEST_SOURCE_BLOCKADE "blockade"
#define QUEST_SOURCE_TOWNER "towner"
#define QUEST_SOURCE_GM "gm"
#define QUEST_SOURCE_INQUISITION "inquisition"

#define QUEST_DELIVERY_DISTANCE_DIVISOR 10 // Divides the distance for reward calculation
#define QUEST_DELIVERY_DISTANCE_BONUS 1 // Adds a bonus for longer distances
#define QUEST_COURIER_BONUS_FLAT 7 // Flat bonus for courier quests, since you gotta wait for a person to open a package
#define QUEST_DELIVERY_PER_ITEM_BONUS 2 // Bonus per item delivered
// Threat-scaled reward layered on top of distance / item bonuses for retrieval & courier quests.
// Multiplied by (region's delivery_reward_multiplier - 1.0), so a 1.0× region adds nothing and a
// 2.0× region (Terrorbog, Mt Decap, Underdark) adds the full amount.
#define QUEST_DELIVERY_THREAT_BONUS 15

#define BLOCKADE_FELLOWSHIP_REQUIREMENT 3
#define QUEST_STREAM_TIMER_DS (15 MINUTES)
#define QUEST_STREAM_HORN_EXTRARANGE 10
#define QUEST_STREAM_WARN_FIRST (7.5 MINUTES)
#define QUEST_STREAM_WARN_SECOND (5 MINUTES)
#define QUEST_STREAM_WARN_THIRD (2 MINUTES)
#define NOM_DE_GUERRE_MAX_LENGTH 60
#define MERC_STATUE_ADVERT_MIN (2 MINUTES)
#define MERC_STATUE_ADVERT_MAX (4 MINUTES)
#define MERC_STATUE_ADVERT_RANGE 7

// Minimum Pledge to call a hoard recovery writ from a fellowship without being the Steward.
#define HOARD_RECOVERY_PLEDGE 200
#define HOARD_RECOVERY_HOARD_MINIMUM 200

#define BLOCKADE_TOTAL_WAVES 2
#define BLOCKADE_WAVE_BASE_TP 180
#define BLOCKADE_FIRST_WAVE_TP_MULT 1.2
#define BLOCKADE_FINAL_WAVE 3
#define BLOCKADE_FINAL_WAVE_TP_MULT 1.5
#define BLOCKADE_FINAL_WAVE_OFFER_DS (4 MINUTES)
#define BLOCKADE_FINAL_WAVE_ARTIFACTS 1
#define BLOCKADE_FINAL_WAVE_MAMMON_PER_PARTICIPANT 60
#define BLOCKADE_MISSING_DEFENDER_PAY_CUT 0.20
#define BLOCKADE_FINAL_WAVE_MIN_PARTY 2
#define BLOCKADE_GREATER_CHALLENGE_LARGE_PARTY 4
#define BLOCKADE_GREATER_CHALLENGE_GHOSTS_SMALL 1
#define BLOCKADE_GREATER_CHALLENGE_SECOND_ARTIFACT_CHANCE 25
#define BLOCKADE_GREATER_CHALLENGE_GHOSTS 2
#define BLOCKADE_GREATER_CHALLENGE_ARTIFACTS 2
#define BLOCKADE_GREATER_CHALLENGE_TRIUMPH NOTORIOUS_BOUNTY_TRIUMPH
#define BLOCKADE_GREATER_CHALLENGE_TAKEOVER_DELAY (QUEST_BOSS_RENAME_DELAY + 1 SECONDS)
#define BLOCKADE_INTERMISSION_DS (2 MINUTES)
#define BLOCKADE_INTERMISSION_BELL_DS (15 SECONDS)
#define QUEST_STREAM_GROUP_TP 80
#define QUEST_STREAM_OPENING_SHARE 0.35
#define QUEST_STREAM_REINFORCE_INTERVAL (2 MINUTES)
#define QUEST_STREAM_REINFORCE_SHARE 0.10
#define QUEST_STREAM_TICK (5 SECONDS)
#define QUEST_STREAM_BATCH_MAX 3
#define QUEST_STREAM_FIELD_MAX_MOBS QUEST_KILL_MAX_MOBS
#define QUEST_STREAM_FINAL_WAVE_BROKEN_SHARE 0.75
#define QUEST_STREAM_FINAL_WAVE_TIME_MIN (6 MINUTES)
#define QUEST_STREAM_FINAL_WAVE_TIME_MAX (8 MINUTES)
#define BLOCKADE_CLEAR_TRIUMPHS 3
#define BLOCKADE_CLEAR_OFFICIAL_TRIUMPHS 1
#define BLOCKADE_TRIUMPH_NOTE "OOC Note: Finishing a Blockade gives all fellowship participants [BLOCKADE_CLEAR_TRIUMPHS] Triumphs and all Steward / Clerk +[BLOCKADE_CLEAR_OFFICIAL_TRIUMPHS] Triumphs"

#define QUEST_STREAM_ARCHETYPE_WARBAND "warband"
#define QUEST_STREAM_ARCHETYPE_SWARM "swarm"
#define QUEST_STREAM_ARCHETYPE_ELITE "elite"
#define QUEST_STREAM_ARCHETYPE_WEIGHTS list(\
	QUEST_STREAM_ARCHETYPE_WARBAND = 55,\
	QUEST_STREAM_ARCHETYPE_SWARM = 25,\
	QUEST_STREAM_ARCHETYPE_ELITE = 20,\
)
#define QUEST_STREAM_ARCHETYPE_PIVOT_TP 20
#define QUEST_STREAM_ARCHETYPE_BIAS_STRENGTH 1.5

#define MERC_CONTRACT_MAX_DAYS 6
#define MERC_CONTRACT_MAX_RATE 500 // Surely no one will enter this
#define MERC_CONTRACT_DAY_LENGTH ((24 HOURS) / SSticker.station_time_rate_multiplier)
#define MERC_CONTRACT_RANGE 7
#define MERC_CONTRACT_ACCEPT_TIMEOUT (30 SECONDS)
#define MERC_CONTRACT_END_ASK_COOLDOWN (3 MINUTES)

#define MERC_HIRER_TOWNER "towner"
#define MERC_HIRER_OUTLAW "outlaw"
#define MERC_HIRER_INQUISITION "inquisition"
#define MERC_HIRER_UNIVERSITY "university"

#define MERC_STIPEND_TOWNER 100
#define MERC_STIPEND_OUTLAW 100
#define MERC_STIPEND_INQUISITION 80
#define MERC_STIPEND_UNIVERSITY 100

// Incentivizes Mercenary to be hired out by others to complete contracts
#define MERC_CONTRACT_SHARE_BONUS 0.25
#define MERC_CONTRACT_SHARE_BONUS_LINE "You will get a +[round(MERC_CONTRACT_SHARE_BONUS * 100)]% bonus from your share of any contracts completed by anyone in the fellowship that isn't yourself."

#define MERC_CONTRACT_MEDAL_DAYS 2
#define MERC_CONTRACT_MEDAL_TRIUMPHS 3

#define MERC_CONTRACT_HOLD_RETRY_INTERVAL (30 SECONDS)

#define MERC_CONTRACT_OOC_NOTE_LINE "OOC Note: Abusing this, such as making phony contracts with a friend and then not doing anything actually for them but just to benefit from the free stipend, will result in actions including but not limited to jobban."
