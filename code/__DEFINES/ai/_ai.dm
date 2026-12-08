#define GET_AI_BEHAVIOR(behavior_type) SSai_behaviors.ai_behaviors[behavior_type]
#define HAS_AI_CONTROLLER_TYPE(thing, type) istype(thing?.ai_controller, type)
#define AI_STATUS_ON		1
#define AI_STATUS_OFF		2
#define AI_STATUS_IDLE		3

/// INT baseline at which NPC tactical chances are at 100%. Below scales down, above stays capped.
#define AI_INT_BASELINE 10
#define AI_PER_BASELINE 10
/// Scales a probability by the pawn's INT relative to baseline. INT 4 = 40%, INT 10 = 100%. Capped at 100%.
#define AI_INT_SCALE_PROB(pawn, chance) prob(min(chance, chance * pawn.STAINT / AI_INT_BASELINE))

///Carbon checks
#define SHOULD_RESIST(source) (source.on_fire || source.buckled || HAS_TRAIT(source, TRAIT_RESTRAINED) || source.pulledby)
#define SHOULD_STAND(source) (source.resting)
#define IS_DEAD_OR_INCAP(source) (source.incapacitated() || source.stat)

// How far should we, by default, be looking for interesting things to de-idle?
#define AI_DEFAULT_INTERESTING_DIST 10

///Max pathing attempts before auto-fail
#define MAX_PATHING_ATTEMPTS 30
///Flags for ai_behavior new()
#define AI_CONTROLLER_INCOMPATIBLE (1<<0)

//Return flags for ai_behavior/perform()
///Update this behavior's cooldown
#define AI_BEHAVIOR_DELAY (1<<0)
///Finish the behavior successfully
#define AI_BEHAVIOR_SUCCEEDED (1<<1)
///Finish the behavior unsuccessfully
#define AI_BEHAVIOR_FAILED (1<<2)

#define AI_BEHAVIOR_INSTANT (NONE)

///How long a behavior stuck inside perform() blocks re-entry before we assume it died to a runtime
#define AI_BEHAVIOR_REENTRY_TIMEOUT (30 SECONDS)

///Does this task require movement from the AI before it can be performed?
#define AI_BEHAVIOR_REQUIRE_MOVEMENT (1<<0)
///Does this require the current_movement_target to be adjacent and in reach?
#define AI_BEHAVIOR_REQUIRE_REACH (1<<1)
///Does this task let you perform the action while you move closer? (Things like moving and shooting)
#define AI_BEHAVIOR_MOVE_AND_PERFORM (1<<2)
///Does finishing this task not null the current movement target?
#define AI_BEHAVIOR_KEEP_MOVE_TARGET_ON_FINISH (1<<3)
///Does finishing this task make the AI stop moving towards the target?
#define AI_BEHAVIOR_KEEP_MOVING_TOWARDS_TARGET_ON_FINISH (1<<4)
///Does this behavior NOT block planning?
#define AI_BEHAVIOR_CAN_PLAN_DURING_EXECUTION (1<<5)
///This behavior executes before all others and does not consume the process tick, allowing normal behaviors to run after it
#define AI_BEHAVIOR_EXECUTE_ALONGSIDE (1<<6)

///Cooldown on planning if planning failed last time
#define AI_FAILED_PLANNING_COOLDOWN 1.5 SECONDS

///Subtree defines
///This subtree should cancel any further planning, (Including from other subtrees)
#define SUBTREE_RETURN_FINISH_PLANNING 1

///AI flags
#define STOP_MOVING_WHEN_PULLED (1<<0)

//Blackboard

//Generic BB keys
#define BB_CURRENT_MIN_MOVE_DISTANCE "min_move_distance"

/// Signal sent when a blackboard key is set to a new value
#define COMSIG_AI_BLACKBOARD_KEY_SET(blackboard_key) "ai_blackboard_key_set_[blackboard_key]"
#define COMSIG_AI_BLACKBOARD_KEY_CLEARED(blackboard_key) "ai_blackboard_key_clear_[blackboard_key]"

///sent from ai controllers when they pick behaviors: (list/datum/ai_behavior/old_behaviors, list/datum/ai_behavior/new_behaviors)
#define COMSIG_AI_CONTROLLER_PICKED_BEHAVIORS "ai_controller_picked_behaviors"
///sent from ai controllers when a behavior is inserted into the queue: (list/new_arguments)
#define AI_CONTROLLER_BEHAVIOR_QUEUED(type) "ai_controller_behavior_queued_[type]"

///Targetting keys for something to run away from, if you need to store this separately from current target
#define BB_BASIC_MOB_FLEE_TARGET "BB_basic_flee_target"
#define BB_BASIC_MOB_FLEE_TARGET_HIDING_LOCATION "BB_basic_flee_target_hiding_location"
#define BB_FLEE_TARGETTING_DATUM "flee_targetting_datum"
#define BB_LIVESTOCK_CORNERED_UNTIL "BB_livestock_cornered_until"

#define BB_FUTURE_MOVEMENT_PATH "BB_future_path"
#define BB_RESISTING "BB_resisting"
#define BB_RESISTING_GRAB "BB_resisting_grab"

#define BB_MOB_AGGRO_TABLE "aggro_table" // Associative list of [mob] -> threat_level
#define BB_AGGRO_DECAY_TIMER "aggro_decay_timer"
#define BB_HIGHEST_THREAT_MOB "highest_threat_mob"
#define BB_THREAT_THRESHOLD "threat_threshold" // Minimum threat to be considered hostile
#define BB_AGGRO_RANGE "aggro_range" // Range at which mobs can detect and add threats
#define BB_AGGRO_MAINTAIN_RANGE "aggro_maintain_range" // Range at which target is dropped if exceeded

#define BB_TARGET_LAST_SEEN			"target_last_seen"
#define BB_TARGET_LAST_SEEN_TURF	"target_last_seen_turf"
#define BB_TARGET_LAST_SEEN_TIME	"target_last_seen_time"
#define BB_TARGET_SEARCH_TURF		"target_search_turf"
#define AI_TARGET_SIGHT_MEMORY		(5 SECONDS)
#define AI_HOT_PURSUIT_GRACE		(15 SECONDS)

///time until we should next eat, set by the generic hunger subtree
#define BB_NEXT_HUNGRY "BB_NEXT_HUNGRY"
///what we're going to eat next
#define BB_BASIC_MOB_FOOD_TARGET "BB_basic_food_target"
///what corpse we'll next try to eat
#define BB_BASIC_MOB_CORPSE_TARGET "BB_basic_mob_corpse_target"
///What creature we want to cocoon
#define BB_BASIC_MOB_COCOON_TARGET "BB_basic_mob_cocoon_target"
///Who we want dead above all else...
#define BB_MAIN_TARGET "BB_main_target"
///How many times we'll attack defendants before getting disinterested
#define BB_RETALIATE_ATTACKS_LEFT "BB_relatiate_attacks_left"
#define BB_RETALIATE_COOLDOWN "BB_retaliate_cooldown"

#define BB_BASIC_MOB_TAMED "BB_basic_mob_tamed"

#define BB_WANDER_POINT "BB_wander_point"

#define BB_MOB_EQUIP_TARGET "BB_equip_target"
#define BB_WEAPON_TYPE "BB_weapon_type"
#define BB_ARMOR_CLASS "BB_armorclass"

//farm animals ai
#define BB_CHICKEN_LAY_EGG "BB_chicken_lay_egg"
#define BB_CHICKEN_NESTING_BOX "BB_chicken_nest_box"
#define BB_COW_TIP_REACTING "BB_cow_tip_reacting"
#define	BB_COW_TIPPER "BB_cow_tipper"

//Move then recheck ai
#define MOVEMENT_LOOP_START_FAST (1<<0)

#define SPT_PROB_RATE(prob_per_second, seconds_per_tick) (1 - (1 - (prob_per_second)) ** (seconds_per_tick))
#define SPT_PROB(prob_per_second_percent, seconds_per_tick) (prob(100*SPT_PROB_RATE((prob_per_second_percent)/100, (seconds_per_tick))))

#define BB_HUMAN_BEG_TARGET "human_beg_target"
#define BB_HUMAN_NPC_SWINGS_TAKEN		"human_npc_swings_taken"
#define BB_ABILITY_COMMITTED_UNTIL		"ability_committed_until"
#define BB_CASTER_NEXT_CAST				"caster_next_cast"
#define BB_CASTER_RESERVE				"caster_stamina_reserve"
#define BB_CASTER_SPELL_TARGET			"caster_spell_target"
#define BB_CASTER_BIG_READY_AT			"caster_big_ready_at"
#define BB_CASTER_HOLD_UNTIL			"caster_hold_until"
#define BB_CASTER_MELEE					"caster_melee"
#define BB_MELEE_CLOSE_IN_UNTIL			"melee_close_in_until"
#define BB_NPC_WINDED					"npc_winded"
#define BB_NPC_WINDED_AT				"npc_winded_at"
#define BB_SPRINT_READY_AT				"sprint_ready_at"
#define BB_STRAFE_SIDE					"strafe_side"
#define BB_STRAFE_KEEP_DISTANCE			"strafe_keep_distance"
#define BB_STRAFE_STEPS_LEFT			"strafe_steps_left"
#define BB_STRAFE_RESUME_AT				"strafe_resume_at"
/// Last time anything landed a hit on us, melee included. Written by on_pawn_attacked.
#define BB_LAST_HIT_TIME					"bb_last_hit_time"
/// Swings thrown since we last repositioned.
#define BB_SWINGS_SINCE_CIRCLING			"bb_swings_since_circling"
#define BB_HUMAN_NPC_SWINGS_TARGET		"human_npc_swings_target"
#define BB_HUMAN_NPC_ZONE_COMMIT_COUNTER "human_npc_zone_commit_counter"
#define BB_HUMAN_NPC_LAST_ATTACK_ZONE	"human_npc_last_attack_zone"
#define BB_HUMAN_NPC_WEAKPOINT			"human_npc_weakpoint"
#define BB_HUMAN_NPC_JUMP_COOLDOWN		"human_npc_jump_cooldown"
#define BB_HUMAN_NPC_HARASS_MODE			"human_npc_harass_mode"
#define BB_HUMAN_NPC_HARASS_RETREATING	"human_npc_harass_retreating"
#define BB_HUMAN_NPC_HARASS_COOLDOWN		"human_npc_harass_cooldown"
#define BB_HUMAN_NPC_FEINT_COOLDOWN		"human_npc_feint_cooldown"
#define BB_HUMAN_NPC_TECHNIQUE_CD		"human_npc_technique_cd"
#define BB_HUMAN_NPC_SPECIAL_EVAL_AT		"human_npc_special_eval_at"
#define BB_HUMAN_NPC_STAND_UP_AT			"human_npc_stand_up_at"
#define BB_HUMAN_NPC_ATTACK_INTENT_SWINGS_LEFT	"human_npc_attack_intent_swings_left"
#define BB_NPC_INPUT_FREE_AT				"npc_input_free_at"
#define NPC_STAND_UP_DELAY_MIN			(2 SECONDS)
#define NPC_STAND_UP_DELAY_MAX			(4 SECONDS)
#define BB_AI_ALERT_MODE_UNTIL			"ai_alert_mode_until"
#define AI_ALERT_MODE_DURATION			(30 SECONDS)
#define BB_HUMAN_NPC_CURRENT_INTENT_ATTACKS_LEFT "human_npc_intent_attacks"
#define BB_BEGGING_FOOD_ITEM "item_beg_target"
#define BB_ARCHER_NPC_TARGET_ARROW		"archer_target_arrow"
#define BB_ARCHER_NPC_STASHED_WEAPON	"archer_stashed_weapon"
#define BB_ARCHER_NPC_EQUIPMENT_CACHE_EXPIRY "archer_npc_equipment_cache_expiry"
#define BB_ARCHER_NPC_BOW				"archer_npc_bow"
#define BB_ARCHER_NPC_QUIVER			"archer_npc_quiver"
#define BB_ARCHER_NPC_NEXT_SHOT			"archer_next_shot"		// world.time the archer may next loose an arrow
#define BB_ARCHER_NPC_REPOSITION_TURF	"archer_reposition_turf"	// post-shot juke destination we're committed to
#define BB_ARCHER_NPC_REPOSITION_UNTIL	"archer_reposition_until" // world.time the post-shot juke commitment expires
#define BB_ARCHER_NPC_AIM_LOCK_TURF		"archer_aim_lock_turf"	// Where the target was when the shot is fired
#define BB_ARCHER_NPC_AIM_RELEASE		"archer_aim_release"		// The time where it was actually shot
#define BB_ARCHER_NPC_HOLD_UNTIL		"archer_hold_until"
#define BB_ARCHER_NPC_MELEE_UNTIL		"archer_melee_until"
#define BB_ARCHER_NPC_DISENGAGE_UNTIL	"archer_disengage_until"
#define BB_INVENTORY_MAP		"inventory_map"		// list(category = list(item_ref = slot_name))
#define BB_CONTAINER_REFS		"container_refs"		// list(slot_name = item_ref)
#define BB_INVENTORY_DIRTY		"inventory_dirty"		// bool, triggers reappraisal
#define BB_HELD_CONSUMABLE		"held_consumable"		// item we pulled out to use
#define BB_THROW_WINDUP_UNTIL	"throw_windup_until"	// world.time the drawn throwable may be loosed (NPC holds it visibly until then)
#define BB_TARGET_ZONE_OVERRIDE	"bb_target_override"
#define BB_FORCED_ATTACK_ZONE	"bb_forced_attack_zone"
#define BB_LOOT_TARGET "loot_target"
#define BB_LOOT_BLACKLIST "loot_blacklist"
#define BB_LOOT_NEXT_SCAN "loot_next_scan"
#define BB_MUG_DEMAND_ELAPSED "mug_elapsed_time"
#define BB_MUG_TARGET "mug_target"
#define BB_MUG_TARGET_ITEM "mug_rootbeer"

#define ARCHER_NPC_EQUIPMENT_CACHE_TIME (40 SECONDS)
#define ARCHER_NPC_MIN_RANGE			4
#define ARCHER_NPC_KITE_FLOOR			1
#define ARCHER_NPC_KITE_RANGE			3
#define ARCHER_NPC_SHOOT_RANGE			6
// We want to somewhat simulate an actual draw. A Nock Time has no slowdown and simulate mouse
// travelling to click on the Quiver, the min aim time simulate the process of holding the bow and
// then actually aiming at the target and is added to the draw time, and the draw time is the
// actual mechanical limiter
#define ARCHER_NPC_NOCK_TIME			(1.5 SECONDS)
#define ARCHER_NPC_MIN_AIM_TIME			(0.4 SECONDS)
#define ARCHER_NPC_ROF_PENALTY			1
#define ARCHER_NPC_RETREAT_PROJECT		4
#define ARCHER_NPC_JUKE_MIN_DIST		4
#define ARCHER_NPC_REPOSITION_TIME		(0.6 SECONDS) // how long a post-shot random juke commits before the straight retreat resumes
#define ARCHER_NPC_BURST_PER_TILE		(0.6 SECONDS)
#define ARCHER_NPC_PLANT_TIME			(1 SECONDS)
#define ARCHER_NPC_MELEE_COMMIT_MIN		(4 SECONDS)
#define ARCHER_NPC_MELEE_COMMIT_MAX		(7 SECONDS)
#define ARCHER_NPC_DISENGAGE_TIME		(2 SECONDS)
#define ARCHER_NPC_ARROW_SEARCH_RANGE	9
#define ARCHER_NPC_SIMULATED_CHARGETIME 1.5 SECONDS // fallback bow charge time
#define ARCHER_NPC_AIM_BASELINE			10
#define ARCHER_NPC_AIM_WINDOW_BASE		8
#define ARCHER_NPC_AIM_WINDOW_MIN		5
#define ARCHER_NPC_AIM_PER_STAT_POINT	3

#define ARCHER_NPC_MAX_LEAD				2 // Overly large lead, especially with slow projectile often leads to wildly ridiculous shots from AI, so we clamp it to just range 2
#define ARCHER_NPC_STATIONARY_MISS		15
#define ARCHER_NPC_MOVING_TARGET_ERROR	10
#define ARCHER_NPC_LEAD_ERROR_PER_POINT 3
#define ARCHER_NPC_LEAD_ERROR_MAX_BONUS 15
#define ARCHER_NPC_LEAD_ERROR_PER_POOR	5
#define ARCHER_NPC_LEAD_ERROR_FLOOR		5
#define ARCHER_NPC_LEAD_ERROR_CEILING	85
#define CASTER_NPC_LEAD_ERROR_BONUS		20
#define ARCHER_NPC_MISS_OFFSET_TILES	1
#define ARCHER_NPC_BASE_SPREAD			30
#define ARCHER_NPC_SPREAD_BASELINE		15
#define ARCHER_NPC_SPREAD_PER_POINT		6
#define ARCHER_NPC_ARC_MISS_TILES		3
#define ARCHER_NPC_SCAVENGE_COMBAT_FLOOR 2
#define ARCHER_NPC_SCAVENGE_RESERVE		1
#define ARCHER_NPC_SCAVENGE_SAFE_DIST	3
#define ARCHER_NPC_LANE_SEARCH			3
#define ARCHER_NPC_DEFAULT_PROJECTILE_SPEED 0.8

#define MELEE_NPC_REACTION_TIME_BASE		5
#define MELEE_NPC_REACTION_TIME_MIN		2
#define MELEE_NPC_REACTION_PER_STAT_POINT 12
#define MELEE_NPC_WHIFF_FLOOR_CHANCE		8
#define MELEE_NPC_TRACK_CEILING_CHANCE	40

#define BB_EVADE_SHOOTER				"evade_shooter"
#define BB_EVADE_UNTIL					"evade_until"
#define BB_EVADE_ESCAPING				"evade_escaping"
#define BB_EVADE_COMMIT_UNTIL			"evade_commit_until"
#define RANGED_NPC_REACTION_TIME_BASE	5
#define RANGED_NPC_REACTION_TIME_MIN	3
#define RANGED_NPC_REACTION_PER_STAT_POINT 12
#define RANGED_NPC_REACTION_JITTER		5
#define RANGED_EVADE_SIDESTEP_COOLDOWN			(3 SECONDS)
#define RANGED_EVADE_NOTICE_RANGE		10
#define RANGED_EVADE_WINDOW_MARGIN		(2 SECONDS)
#define RANGED_EVADE_NOTICE_BASE		60
#define RANGED_EVADE_NOTICE_PER_STAT_POINT		5
#define RANGED_EVADE_NOTICE_PERIPHERAL	20
#define RANGED_EVADE_NOTICE_PER_ENEMY	10
#define RANGED_EVADE_NOTICE_MIN			10
#define RANGED_EVADE_NOTICE_MAX			95
#define RANGED_EVADE_NOTICE_UNWATCHED_MULT 0.5
#define RANGED_EVADE_TELEGRAPH_ESCAPE_STEPS 3
#define RANGED_EVADE_TELEGRAPH_MIN_INT	8
#define RANGED_EVADE_TELEGRAPH_RENOTICE	(1 SECONDS)
#define RANGED_EVADE_BOW_REACTION_MULT	3
#define RANGED_EVADE_JUKE_CHANCE		50
#define RANGED_EVADE_TELEGRAPH_COMMIT_CHANCE	30
#define RANGED_EVADE_TELEGRAPH_COMMIT_MELEE	25
#define RANGED_EVADE_JUKE_TIMING_ERROR	3
#define RANGED_EVADE_MISTAKE_BASE		30
#define RANGED_EVADE_MISTAKE_PER_STAT_POINT	3
#define RANGED_EVADE_MISTAKE_PER_ENEMY	10
#define RANGED_EVADE_MISTAKE_MELEE		20
#define RANGED_EVADE_MISTAKE_MIN		10
#define RANGED_EVADE_MISTAKE_MAX		80
#define RANGED_EVADE_MISTAKE_HESITATE_SHARE	50
#define RANGED_EVADE_HESITATION			(0.5 SECONDS)

#define PACK_SWING_SPACING				(0.6 SECONDS)

#define THROW_NPC_REACTION_MIN			4
#define THROW_NPC_REACTION_MAX			8
#define THROW_NPC_REACTION_STALE		(1 SECONDS)
#define THROW_NPC_TRACK_CHANCE			40

#define AGGRO_PICK_WEIGHT_BASE		100
#define AGGRO_PICK_WEIGHT_MIN		15
#define AGGRO_PICK_DISTANCE_FALLOFF	8
#define AGGRO_CROWD_PENALTY_BASE		1
#define AGGRO_CROWD_PENALTY_WARBAND	2.5
#define AGGRO_CALL_FOR_HELP_THREAT	12
#define AGGRO_THREAT_FOCUS_CALL		100

#define AGGRO_THREAT_CAP				300
#define AGGRO_THREAT_DECAY_MULT		0.75
#define AGGRO_THREAT_DECAY_FLAT		1
#define AGGRO_THREAT_SWITCH_MARGIN	10
#define AGGRO_THREAT_PEEL_BONUS		2
#define AGGRO_THREAT_TAUNT			250

// Keys used by one and only one behavior
// Used to hold state without making bigass lists
/// For /datum/ai_behavior/find_potential_targets, what if any field are we using currently
#define BB_FIND_TARGETS_FIELD(type) "bb_find_targets_field_[type]"


#define AI_ITEM_THROWING		(1<<0)
#define AI_ITEM_QUIVER			(1<<1)

GLOBAL_LIST_INIT(ai_item_flags, list(
	AI_ITEM_THROWING,
	AI_ITEM_QUIVER,
))

// Azure equip signals and get_item_by_slot() speak small-int SLOT_* ids, not ITEM_SLOT_* bitflags.
#define AI_INVENTORY_WATCHED_SLOTS list(SLOT_BELT, SLOT_BELT_L, SLOT_BELT_R, SLOT_BACK, SLOT_BACK_L, \
	SLOT_BACK_R, SLOT_ARMOR, SLOT_PANTS, SLOT_SHIRT, SLOT_CLOAK, SLOT_NECK, SLOT_WRISTS)


