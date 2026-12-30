/datum/quest_faction/freebooter
	id = QUEST_FACTION_FREEBOOTER
	name_singular = "freebooter"
	name_plural = "freebooters"
	group_word = "crew"
	faction_tag = FACTION_BANDITS
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter/deckhand = 30,
		/mob/living/carbon/human/species/human/northern/freebooter = 40,
		/mob/living/carbon/human/species/human/northern/freebooter/bruiser = 20,
		/mob/living/carbon/human/species/human/northern/freebooter/crossbowman = 20,
	)
	boss_mob_types = list(
		/mob/living/carbon/human/species/human/northern/outlaw_duelist = 1,
		/mob/living/carbon/human/species/human/northern/outlaw_battlemaster/sword = 1,
	)
	infamous_boss_types = list(
		/mob/living/carbon/human/species/human/northern/freebooter_captain = 1,
	)
	boss_name_file = "strings/rt/names/human/humnorm.txt"
	boss_female_name_file = "strings/rt/names/human/humnorf.txt"
	crime_weights = list(
		/datum/quest_crime/piracy = 12,
		/datum/quest_crime/receiving_stolen = 8,
		/datum/quest_crime/coastal_burning = 5,
		/datum/quest_crime/burglary = 5,
		/datum/quest_crime/coin_clipping = 4,
		/datum/quest_crime/murder_watch = 4,
		/datum/quest_crime/seal_forgery = 3,
		/datum/quest_crime/poaching_fish = 3,
		/datum/quest_crime/petty_brawl = 2,
	)
