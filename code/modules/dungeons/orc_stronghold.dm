/datum/dungeon/orc_stronghold
	name = "Orc Stronghold"
	threat_region = THREAT_REGION_AZUREAN_COAST
	area_types = list(/area/rogue/under/cave/orc_stronghold)
	threat_bands_cleared = ORC_STRONGHOLD_THREAT_BANDS
	recommended_size = ORC_STRONGHOLD_FELLOWSHIP_SIZE
	clear_value = ORC_STRONGHOLD_CLEAR_VALUE
	artifact_rolls = ORC_STRONGHOLD_ARTIFACT_ROLLS
	boss_guards = ORC_STRONGHOLD_BOSS_GUARDS
	horde_boss_fight = TRUE
	ghost_boss_guards = ORC_STRONGHOLD_GHOST_BOSS_GUARDS
	extra_bosses = ORC_STRONGHOLD_EXTRA_BOSSES
	guard_spot_share = ORC_STRONGHOLD_GUARD_SPOT_SHARE
	lever_rooms = ORC_STRONGHOLD_LEVER_ROOMS
	lever_room_loot = ORC_STRONGHOLD_LEVER_ROOM_LOOT
	lever_room_guards = ORC_STRONGHOLD_LEVER_ROOM_GUARDS
	stash_rooms = ORC_STRONGHOLD_STASH_ROOMS
	stash_room_loot = ORC_STRONGHOLD_STASH_ROOM_LOOT
	stash_room_guards = ORC_STRONGHOLD_STASH_ROOM_GUARDS
	major = TRUE
	occupying_factions = list(
		/datum/dungeon_faction/orc_stronghold/orcs = 40,
		/datum/dungeon_faction/orc_stronghold/gronn = 30,
		/datum/dungeon_faction/graggarites = 15,
		/datum/dungeon_faction/rogue_aavnic = 15,
	)

/datum/dungeon_faction/orc_stronghold/orcs
	family = "orcs"
	name = "orcs"
	faction_id = QUEST_FACTION_ORC
	boss_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord/infamous = 1,
		/mob/living/carbon/human/species/orc/npc/juggernaut/infamous = 1,
	)
	extra_boss_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord = 1,
		/mob/living/carbon/human/species/orc/npc/juggernaut = 1,
	)
	excluded_guard_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord,
		/mob/living/carbon/human/species/orc/npc/juggernaut,
	)
	mook_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush/cave = 3,
		/mob/living/carbon/human/species/goblin/npc/ambush = 2,
		/mob/living/carbon/human/species/goblin/npc/ambush/sea = 1,
		/mob/living/carbon/human/species/goblin/npc/archer = 2,
		/mob/living/carbon/human/species/goblin/npc/slinger = 1,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 1,
	)
	bomber_types = list(
		/mob/living/carbon/human/species/goblin/npc/bomber = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/orc/npc/warlord = 2,
		/mob/living/carbon/human/species/orc/npc/juggernaut = 2,
		/mob/living/carbon/human/species/goblin/npc/large = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/stoneaxe/battle/artifact = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/artifact = 1,
		/obj/item/rogueweapon/mace/goden/steel/artifact = 1,
		/obj/item/quiver/sling/artifact = 1,
	)
	utility_pool = list(
		/obj/structure/handcart/artifact = 1,
	)

/datum/dungeon_faction/orc_stronghold/gronn
	name = "Gronnic raiders"
	faction_id = QUEST_FACTION_GRONNMAN
	mook_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/initiate = 3,
		/mob/living/carbon/human/species/human/northern/searaider/archer/initiate = 1,
	)
	elite_types = list(
		/mob/living/carbon/human/species/human/northern/searaider/huscarl/ambush = 3,
		/mob/living/carbon/human/species/human/northern/searaider/berserker = 1,
	)
	completion_pool = list(
		/obj/item/rogueweapon/greataxe/steel/doublehead/artifact = 1,
		/obj/item/ammo_casing/caseless/rogue/javelin/steel/artifact = 1,
		/obj/item/rogueweapon/stoneaxe/hurlbat/artifact = 1,
		/obj/item/rogueweapon/halberd/artifact = 1,
		/obj/item/clothing/gloves/roguetown/knuckles/artifact = 1,
	)

/obj/structure/winch/boss/orc_stronghold

/obj/structure/gate/boss/orc_stronghold
