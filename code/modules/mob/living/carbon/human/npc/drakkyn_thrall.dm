/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall
	MAP_LABEL("ZARD - THRALL")
	name = "drakkyn thrall"
	npc_archetype = /datum/npc_archetype/highwayman/mount_reaver/drakkyn_thrall
	ai_controller = /datum/ai_controller/human_npc
	faction = list(FACTION_LIZARDS)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_TOUGH

/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/archer
	MAP_LABEL("ZARD - T ARC")
	npc_archetype = /datum/npc_archetype/highwayman/archer/drakkyn_thrall
	threat_point = THREAT_HIGH

/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/pyromancer
	MAP_LABEL("ZARD - T PYRO")
	npc_archetype = /datum/npc_archetype/highwayman/caster/pyromancer/drakkyn_thrall
	threat_point = THREAT_HIGH + THREAT_CASTER_PREMIUM

/mob/living/carbon/human/species/lizardfolk/drakkyn_thrall/guard
	MAP_LABEL("ZARD - T GUARD")
	npc_archetype = /datum/npc_archetype/highwayman/road_knight/drakkyn_thrall
	threat_point = THREAT_DEADLY

/datum/npc_archetype/highwayman/mount_reaver/drakkyn_thrall
	name = "Drakkyn Thrall"
	job = "Drakkyn Thrall"
	category = FACTION_LIZARDS
	faction_tag = FACTION_LIZARDS
	origin = /datum/virtue/origin/lirvas
	body = /datum/npc_body/drakkyn_thrall

/datum/npc_archetype/highwayman/archer/drakkyn_thrall
	name = "Drakkyn Thrall Archer"
	job = "Drakkyn Thrall Archer"
	category = FACTION_LIZARDS
	faction_tag = FACTION_LIZARDS
	origin = /datum/virtue/origin/lirvas
	body = /datum/npc_body/drakkyn_thrall

/datum/npc_archetype/highwayman/caster/pyromancer/drakkyn_thrall
	name = "Drakkyn Thrall Pyromancer"
	job = "Drakkyn Thrall Pyromancer"
	category = FACTION_LIZARDS
	faction_tag = FACTION_LIZARDS
	origin = /datum/virtue/origin/lirvas
	body = /datum/npc_body/drakkyn_thrall

/datum/npc_archetype/highwayman/road_knight/drakkyn_thrall
	name = "Drakkyn Thrall Guard"
	job = "Drakkyn Thrall Guard"
	category = FACTION_LIZARDS
	faction_tag = FACTION_LIZARDS
	origin = /datum/virtue/origin/lirvas
	body = /datum/npc_body/drakkyn_thrall

/datum/npc_body/drakkyn_thrall
	species = /datum/species/lizardfolk
	random_hair = FALSE

/datum/npc_body/drakkyn_thrall/get_head_sellprice()
	return HEAD_BOUNTY_HIGHWAYMAN

/datum/npc_body/drakkyn_thrall/apply_appearance(mob/living/carbon/human/H)
	. = ..()
	if(!H)
		return
	var/static/list/thrall_accessories = list(
		ORGAN_SLOT_SNOUT = list(/datum/sprite_accessory/snout/sharpdualcolor, /datum/sprite_accessory/snout/rounddualcolor),
		ORGAN_SLOT_HORNS = list(/datum/sprite_accessory/horns/zard, /datum/sprite_accessory/horns/simple, /datum/sprite_accessory/horns/short),
		ORGAN_SLOT_FRILLS = list(/datum/sprite_accessory/frills/simple, /datum/sprite_accessory/frills/short),
	)
	for(var/slot in thrall_accessories)
		var/obj/item/organ/feature = H.getorganslot(slot)
		if(feature)
			feature.accessory_type = pick(thrall_accessories[slot])
			feature.build_colors_for_accessory()
	var/obj/item/organ/tail = H.getorganslot(ORGAN_SLOT_TAIL)
	tail?.build_colors_for_accessory()
