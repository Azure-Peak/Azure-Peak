/datum/economic_event/fish
	kind = ECON_EVENT_KIND_FISH

/datum/economic_event/fish/great_storm
	name = "Great Storm"
	description = "A vicious gale has battered the Bleakisles. The fishing fleets are grounded."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = ECON_GOODS_SEA_FISH

/datum/economic_event/fish/herring_swarm
	name = "Herring Swarm"
	description = "A huge shoal of herring has swum into the Bleakisles. There is not enough salt to salt them all."
	shortage_goods = list(TRADE_GOOD_SALT)
	glut_goods = ECON_GOODS_SEA_FISH

/datum/economic_event/fish/river_drought
	name = "River Drought"
	description = "A dry spell has dried out River Azur and fish ponds. Carp and eel are hard to find."
	exclusive = list(ECON_EVENT_EXCLUSIVE_WEATHER)
	shortage_goods = ECON_GOODS_FRESH_WATER_FISH

/datum/economic_event/fish/spawning_run
	name = "Spawning Run"
	description = "Salmon are running upriver and carp are spawning in large numbers."
	glut_goods = ECON_GOODS_FRESH_WATER_FISH

/datum/economic_event/fish/mirespider_swarm
	name = "Mirespider Swarm"
	description = "The mirespiders in the Terrorbog are unusually active, devouring all of the swamp fish. Their honey is plentiful."
	shortage_goods = ECON_GOODS_SWAMP_CATCH
	glut_goods = list(TRADE_GOOD_HONEY)

/datum/economic_event/fish/teeming_mire
	name = "Teeming Mire"
	description = "Blackholt reports the swamp is unusually rich and full of mudskippers."
	glut_goods = ECON_GOODS_SWAMP_CATCH
