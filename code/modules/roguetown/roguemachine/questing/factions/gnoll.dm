/datum/quest_faction/gnoll
	id = QUEST_FACTION_GNOLL
	name_singular = "gnoll"
	name_plural = "gnolls"
	group_word = "pack"
	faction_tag = FACTION_ORCS
	category = FACTION_CAT_HUMANOID
	patron_name = "Graggar"
	cmode_music = 'sound/music/combat_graggar.ogg'
	mob_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 40,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 100,
	)
	lieutenant_mob_types = list(
		/mob/living/carbon/human/species/gnoll/notorious = 1,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/gnoll/notorious/champion = 1,
		/mob/living/carbon/human/species/gnoll/notorious/shaman = 1,
	)
	infamous_support_types = list(
		/mob/living/carbon/human/species/gnoll/notorious/shaman = 1,
	)
	backfill_mob_types = list(
		/mob/living/carbon/human/species/goblin/npc/ambush = 63,
		/mob/living/carbon/human/species/goblin/npc/archer = 16,
		/mob/living/carbon/human/species/goblin/npc/slinger = 6,
		/mob/living/carbon/human/species/goblin/npc/bomber = 7,
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 15,
		/mob/living/carbon/human/species/goblin/npc/magos = 4,
		/mob/living/carbon/human/species/goblin/npc/brickomancer = 3,
		/mob/living/carbon/human/species/goblin/npc/knifomancer = 3,
	)
	crime_weights = list(
		/datum/quest_crime/murder_stealth = 10,
		/datum/quest_crime/cattle_lifting = 8,
		/datum/quest_crime/pilgrim_slaughter = 6,
		/datum/quest_crime/poaching_land = 6,
		/datum/quest_crime/murder_watch = 6,
		/datum/quest_crime/tomb_desecration = 4,
		/datum/quest_crime/priestly_blood = 4,
		/datum/quest_crime/inhumen_invocation = 4,
	)

/datum/quest_faction/gnoll/roll_boss_gender(boss_type)
	return pick(MALE, FEMALE)

/datum/quest_faction/gnoll/pick_boss_name(gender, boss_type)
	return gnoll_pack_name()

/proc/gnoll_pack_name()
	return "[pick(GLOB.wolf_prefixes)] [pick(GLOB.wolf_suffixes)]"
