// Azure Coast - the northern part of the map - may not be actually coast
/area/rogue/outdoors/beach/forest
	name = "Azure Coast"
	loot_budget = LOOT_BUDGET_AZURE_COAST
	loot_pool_key = "azure_coast"
	icon_state = "beach"
	icon_state = "woods"
	ambientsounds = AMB_FORESTDAY
	ambientnight = AMB_FORESTNIGHT
	spookysounds = SPOOKY_CROWS
	spookynight = SPOOKY_FOREST
	droning_sound = 'sound/music/area/forest.ogg'
	droning_sound_dusk = 'sound/music/area/septimus.ogg'
	droning_sound_night = 'sound/music/area/sleeping.ogg'
	soundenv = 15
	ambush_factions = list()
	ambush_mobs = list(
		/mob/living/carbon/human/species/hobgoblin/npc/ambush = 4,
		/datum/npc_warband/huscarl_raiding_party = 4,
		/datum/npc_warband/direvolfcoastpack = 6,
	)
	first_time_text = "THE AZURE COAST"
	converted_type = /area/rogue/indoors/shelter/woods
	deathsight_message = "somewhere betwixt Abyssor's realm and Dendor's bounty"
	threat_region = THREAT_REGION_AZUREAN_COAST
	detail_text = DETAIL_TEXT_NORTH_COAST
	area_sniff_message = "You smell deadite animals."

/area/rogue/outdoors/beach/forest/hamlet
	name = "The Azure Coast - Hamlet"
	first_time_text = "THE HAMLET"
	ambush_mobs = null // We don't want actual ambushes in Hamlet but we also don't want to misuse outdoors/beach lol
	ambush_factions = null
	threat_region = THREAT_REGION_AZUREAN_COAST
	detail_text = DETAIL_TEXT_NORTH_COAST_HAMLET
	area_sniff_message = "You smell deadites and the sea."

/area/rogue/outdoors/beach/forest/north
	name = "The Azure Coast - North"
	threat_region = THREAT_REGION_AZUREAN_COAST

/area/rogue/outdoors/beach/forest/south
	name = "The Azure Coast - South"
	threat_region = THREAT_REGION_AZUREAN_COAST

/area/rogue/under/cave/dukecourt
	name = "Mad Duke's Manor"
	loot_budget = LOOT_BUDGET_DUKE_COURT
	ceiling_protected = TRUE
	icon_state = "duke"
	first_time_text = "MAD DUKE'S MANOR"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	dungeon_area = TRUE
	deathsight_message = "somewhere betwixt Abyssor's realm and Dendor's bounty"
	threat_region = THREAT_REGION_AZUREAN_COAST
	detail_text = DETAIL_TEXT_MAD_DUKE_COURT
	area_sniff_message = "You smell an old fool."
