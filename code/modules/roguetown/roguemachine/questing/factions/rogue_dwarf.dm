/datum/quest_faction/rogue_dwarf
	id = QUEST_FACTION_ROGUE_DWARF
	name_singular = "rogue dwarf"
	name_plural = "rogue dwarves"
	group_word = "company"
	faction_tag = FACTION_BANDITS
	infamous_only = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf = 40,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/shieldbearer = 20,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/crossbowman = 20,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner = 30,
		/mob/living/carbon/human/species/dwarf/mountain/rogue_dwarf/miner/bomber = 8,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng/rogue = 50,
		/mob/living/carbon/human/species/dwarf/mountain/hornwulf/rogue = 50,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/isenban_dreng = 1,
		/mob/living/carbon/human/species/dwarf/mountain/hornwulf = 1,
	)
	boss_name_file = "strings/rt/names/dwarf/dwarmm.txt"
	boss_female_name_file = "strings/rt/names/dwarf/dwarmf.txt"
	crime_weights = list(
		/datum/quest_crime/brigandage = 8,
		/datum/quest_crime/road_robbery = 8,
		/datum/quest_crime/burglary = 5,
		/datum/quest_crime/coin_clipping = 4,
		/datum/quest_crime/receiving_stolen = 4,
		/datum/quest_crime/murder_watch = 3,
		/datum/quest_crime/granary_burning = 2,
		/datum/quest_crime/oath_betrayal = 3,
		/datum/quest_crime/petty_brawl = 3,
		/datum/quest_crime/petty_guest_wine = 1,
	)
