/datum/ai_controller/generic //Placeholder for mobs missing their AI Controller
	can_climb_structures = FALSE //farm animals stay penned

	ai_movement = /datum/ai_movement/hybrid_pathing

	blackboard = list(
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_FLEE_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
	)

	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate/to_flee,
		/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,

		/datum/ai_planning_subtree/simple_self_recovery/genericanimal,
	)

	idle_behavior = /datum/idle_behavior/idle_random_walk/less_walking

/datum/ai_controller/generic/swine
	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate/to_flee,
		/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,

		/datum/ai_planning_subtree/find_dead_bodies,
		/datum/ai_planning_subtree/eat_dead_body,

		/datum/ai_planning_subtree/simple_self_recovery/genericanimal,
	)

/datum/ai_controller/generic/swine/hog
	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate,
		/datum/ai_planning_subtree/basic_melee_attack_subtree,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,

		/datum/ai_planning_subtree/find_dead_bodies,
		/datum/ai_planning_subtree/eat_dead_body,

		/datum/ai_planning_subtree/simple_self_recovery/genericanimal,
	)

/datum/ai_controller/generic/goat
	can_climb_structures = TRUE //goats are renowned mountaineers

	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate,
		/datum/ai_planning_subtree/basic_melee_attack_subtree,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,
		)

/datum/ai_controller/generic/retaliate
	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate,
		/datum/ai_planning_subtree/basic_melee_attack_subtree,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,

		/datum/ai_planning_subtree/simple_self_recovery/genericanimal,
	)

/datum/ai_controller/generic/critter
	planning_subtrees = list()

/datum/ai_controller/generic/critter/retaliate
	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate,
		/datum/ai_planning_subtree/basic_melee_attack_subtree,
	)

/datum/ai_controller/generic/skittish
	blackboard = list(
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
		BB_FLEE_TARGETTING_DATUM = new /datum/targetting_datum/basic(),
	)

	planning_subtrees = list(
		/datum/ai_planning_subtree/target_retaliate/to_flee,
		/datum/ai_planning_subtree/flee_target/from_flee_key/retaliation/cornered,

		/datum/ai_planning_subtree/find_food,
		/datum/ai_planning_subtree/eat_food/farm_animals,

		/datum/ai_planning_subtree/simple_self_recovery/genericanimal,
	)
