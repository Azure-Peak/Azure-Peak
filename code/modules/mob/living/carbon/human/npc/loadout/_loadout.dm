GLOBAL_LIST_INIT(npc_loadout_slots, list(
	"head",
	"mask",
	"neck",
	"ears",
	"glasses",
	"id",
	"wrists",
	"gloves",
	"cloak",
	"suit",
	"suit_store",
	"armor",
	"shirt",
	"undershirt",
	"pants",
	"shoes",
	"saiga_shoes",
	"belt",
	"beltl",
	"beltr",
	"back",
	"backl",
	"backr",
	"l_pocket",
	"r_pocket",
	"mouth",
	"accessory",
	"l_hand",
	"r_hand",
))

GLOBAL_LIST_INIT(npc_patron_amulets, list(
	/datum/patron/inhumen/graggar = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar,
	/datum/patron/inhumen/zizo = /obj/item/clothing/neck/roguetown/psicross/inhumen/iron,
	/datum/patron/inhumen/matthios = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios,
	/datum/patron/inhumen/baotha = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha,
	/datum/patron/old_god = /obj/item/clothing/neck/roguetown/psicross,
	/datum/patron/divine/undivided = /obj/item/clothing/neck/roguetown/psicross/undivided,
	/datum/patron/divine/ravox = /obj/item/clothing/neck/roguetown/psicross/ravox,
	/datum/patron/divine/astrata = /obj/item/clothing/neck/roguetown/psicross/astrata,
	/datum/patron/divine/malum = /obj/item/clothing/neck/roguetown/psicross/malum,
	/datum/patron/divine/noc = /obj/item/clothing/neck/roguetown/psicross/noc,
	/datum/patron/divine/abyssor = /obj/item/clothing/neck/roguetown/psicross/abyssor,
	/datum/patron/divine/dendor = /obj/item/clothing/neck/roguetown/psicross/dendor,
))

GLOBAL_LIST_INIT(npc_gronn_talismans, list(
	/datum/patron/inhumen/zizo = /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn,
	/datum/patron/inhumen/graggar = /obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn,
	/datum/patron/inhumen/matthios = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn,
	/datum/patron/inhumen/baotha = /obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn,
	/datum/patron/divine/abyssor = /obj/item/clothing/neck/roguetown/psicross/abyssor/gronn,
	/datum/patron/divine/dendor = /obj/item/clothing/neck/roguetown/psicross/dendor/gronn,
))

GLOBAL_LIST_INIT(npc_custom_fit_categories, list(
	/obj/item/clothing,
	/obj/item/rogueweapon,
	/obj/item/gun,
	/obj/item/storage/belt/rogue/leather,
))

GLOBAL_LIST_INIT(npc_custom_fit_common_metals, list(
	/obj/item/ingot/iron,
	/obj/item/ingot/bronze,
	/obj/item/ingot/copper,
	/obj/item/ingot/tin,
))

GLOBAL_LIST_INIT(npc_custom_fit_exempt, list(
	/obj/item/clothing/cloak/apron/blacksmith,
	/obj/item/clothing/cloak/half/orange,
	/obj/item/clothing/head/roguetown/armingcap,
	/obj/item/clothing/head/roguetown/helmet/leather,
	/obj/item/clothing/neck/roguetown/coif,
	/obj/item/clothing/neck/roguetown/leather,
	/obj/item/clothing/wrists/roguetown/bracers/leather,
	/obj/item/clothing/wrists/roguetown/bracers/leather/heavy,
	/obj/item/clothing/gloves/roguetown/leather,
	/obj/item/clothing/gloves/roguetown/fingerless_leather,
	/obj/item/clothing/suit/roguetown/armor/leather,
	/obj/item/clothing/suit/roguetown/armor/gambeson,
	/obj/item/clothing/suit/roguetown/armor/gambeson/light,
	/obj/item/clothing/suit/roguetown/shirt/undershirt/black,
	/obj/item/clothing/under/roguetown/trou,
	/obj/item/clothing/under/roguetown/trou/leather,
	/obj/item/clothing/under/roguetown/heavy_leather_pants,
	/obj/item/clothing/shoes/roguetown/boots/leather,
	/obj/item/clothing/shoes/roguetown/boots/leather/reinforced,
	/obj/item/storage/belt/rogue/leather,
	/obj/item/storage/belt/rogue/leather/black,
	/obj/item/rogueweapon/shield/wood,
))

GLOBAL_LIST_INIT(npc_steel_upgrades, list(
	/obj/item/rogueweapon/shield/iron = /obj/item/rogueweapon/shield/tower/metal,
	/obj/item/rogueweapon/shield/heater = /obj/item/rogueweapon/shield/tower/metal,
	/obj/item/clothing/head/roguetown/helmet/heavy/aalloy = /obj/item/clothing/head/roguetown/helmet/heavy/paalloy,
	/obj/item/clothing/head/roguetown/helmet/heavy/guard/aalloy = /obj/item/clothing/head/roguetown/helmet/heavy/guard/paalloy,
	/obj/item/clothing/head/roguetown/helmet/heavy/knight/aalloy = /obj/item/clothing/head/roguetown/helmet/heavy/knight/paalloy,
	/obj/item/clothing/head/roguetown/helmet/kettle/aalloy = /obj/item/clothing/head/roguetown/helmet/kettle/paalloy,
	/obj/item/clothing/mask/rogue/facemask/aalloy = /obj/item/clothing/mask/rogue/facemask/steel/paalloy,
	/obj/item/clothing/neck/roguetown/chaincoif/iron/aalloy = /obj/item/clothing/neck/roguetown/chaincoif/paalloy,
	/obj/item/clothing/neck/roguetown/gorget/aalloy = /obj/item/clothing/neck/roguetown/gorget/paalloy,
	/obj/item/clothing/suit/roguetown/armor/chainmail/aalloy = /obj/item/clothing/suit/roguetown/armor/chainmail/paalloy,
	/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/aalloy = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/paalloy,
	/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/aalloy/heavy = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/paalloy/heavy,
	/obj/item/clothing/suit/roguetown/armor/plate/aalloy = /obj/item/clothing/suit/roguetown/armor/plate/paalloy,
	/obj/item/clothing/suit/roguetown/armor/plate/cuirass/aalloy = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/paalloy,
	/obj/item/clothing/wrists/roguetown/bracers/aalloy = /obj/item/clothing/wrists/roguetown/bracers/paalloy,
	/obj/item/clothing/wrists/roguetown/bracers/aalloy/chain = /obj/item/clothing/wrists/roguetown/bracers/paalloy/chain,
	/obj/item/clothing/gloves/roguetown/chain/aalloy = /obj/item/clothing/gloves/roguetown/chain/paalloy,
	/obj/item/clothing/gloves/roguetown/plate/aalloy = /obj/item/clothing/gloves/roguetown/plate/paalloy,
	/obj/item/clothing/under/roguetown/chainlegs/kilt/aalloy = /obj/item/clothing/under/roguetown/chainlegs/kilt/paalloy,
	/obj/item/clothing/under/roguetown/platelegs/aalloy = /obj/item/clothing/under/roguetown/platelegs/paalloy,
	/obj/item/clothing/shoes/roguetown/boots/aalloy = /obj/item/clothing/shoes/roguetown/boots/paalloy,
	/obj/item/rogueweapon/sword/sabre/alloy = /obj/item/rogueweapon/sword/sabre/palloy,
	/obj/item/rogueweapon/greatsword/aalloy = /obj/item/rogueweapon/greatsword/paalloy,
	/obj/item/rogueweapon/greatsword/grenz/flamberge/aalloy = /obj/item/rogueweapon/greatsword/grenz/flamberge/paalloy,
	/obj/item/rogueweapon/mace/alloy = /obj/item/rogueweapon/mace/steel/palloy,
	/obj/item/rogueweapon/mace/goden/aalloy = /obj/item/rogueweapon/mace/goden/steel/paalloy,
	/obj/item/rogueweapon/mace/warhammer/alloy = /obj/item/rogueweapon/mace/warhammer/steel/paalloy,
	/obj/item/rogueweapon/stoneaxe/woodcut/aaxe = /obj/item/rogueweapon/stoneaxe/woodcut/steel/paaxe,
	/obj/item/rogueweapon/flail/aflail = /obj/item/rogueweapon/flail/sflail/paflail,
	/obj/item/rogueweapon/spear/aalloy = /obj/item/rogueweapon/spear/paalloy,
	/obj/item/rogueweapon/halberd/bardiche/aalloy = /obj/item/rogueweapon/halberd/bardiche/paalloy,
	/obj/item/rogueweapon/shield/tower/metal/alloy = /obj/item/rogueweapon/shield/tower/metal/palloy,
	/obj/item/rogueweapon/shield/bronze/aalloy = /obj/item/rogueweapon/shield/bronze/paalloy,
	/obj/item/rogueweapon/shield/bronze/great/aalloy = /obj/item/rogueweapon/shield/bronze/great/paalloy,
))

GLOBAL_LIST_INIT(npc_parts, build_npc_parts())

/proc/build_npc_parts()
	. = list()
	for(var/root in list(/datum/npc_archetype, /datum/npc_body, /datum/npc_loadout, /datum/npc_statpack, /datum/npc_warband, /datum/name_culture))
		for(var/datum/npc_part/part_type as anything in subtypesof(root))
			if(IS_ABSTRACT(part_type))
				continue
			.[part_type] = new part_type()

/proc/get_npc_part(datum/npc_part/part)
	if(istype(part))
		return part
	if(!ispath(part))
		return null
	. = GLOB.npc_parts[part]
	if(!.)
		stack_trace("get_npc_part called with unregistered part type [part]")

/proc/get_npc_class_name(mob/living/npc)
	if(!npc)
		return null
	var/datum/npc_archetype/archetype = get_npc_part(npc.npc_archetype)
	return archetype?.name || npc.advjob

/proc/resolve_npc_pick(entry)
	if(!islist(entry))
		return entry
	var/list/options = entry
	if(!length(options))
		return null
	if(isnull(options[options[1]]))
		return pick(options)
	return pickweight(options.Copy())

/datum/npc_part
	abstract_type = /datum/npc_part

/datum/npc_loadout
	parent_type = /datum/npc_part
	abstract_type = /datum/npc_loadout
	var/statpack
	var/list/skills
	var/list/traits
	var/list/weapons
	var/list/clear_slots
	var/list/custom_fit_slots
	var/list/bound_weapons
	var/list/scavenged_from
	var/list/backpack_contents
	var/list/magic_aspects
	var/list/spells
	var/spellblade_chant
	var/miracle_tier
	var/bard_tier

	var/head
	var/mask
	var/neck
	var/ears
	var/glasses
	var/id
	var/wrists
	var/gloves
	var/cloak
	var/suit
	var/suit_store
	var/armor
	var/shirt
	var/datum/sprite_accessory/undershirt
	var/pants
	var/shoes
	var/saiga_shoes
	var/belt
	var/beltl
	var/beltr
	var/back
	var/backl
	var/backr
	var/l_pocket
	var/r_pocket
	var/mouth
	var/accessory
	var/l_hand
	var/r_hand
	var/head_aesthetic
	var/armor_aesthetic

/datum/npc_loadout/proc/apply(datum/outfit/npc/outfit, mob/living/carbon/human/H, visualsOnly = FALSE)
	if(!istype(outfit))
		CRASH("npc loadout [type] applied to a non-npc outfit")
	for(var/slot in clear_slots)
		if(!(slot in GLOB.npc_loadout_slots))
			stack_trace("npc loadout [type] clears unknown slot [slot]")
			continue
		outfit.vars[slot] = null
	for(var/slot in GLOB.npc_loadout_slots)
		var/entry = vars[slot]
		if(isnull(entry))
			continue
		var/resolved = resolve_npc_pick(entry)
		if(resolved == NPC_NOTHING)
			continue
		if(resolved == NPC_PATRON_AMULET)
			resolved = npc_patron_amulet(H)
			if(!resolved)
				continue
		if(resolved == NPC_GRONN_TALISMAN)
			resolved = npc_gronn_talisman(H)
		outfit.vars[slot] = resolved
		if(slot in custom_fit_slots)
			LAZYOR(outfit.custom_fit_types, resolved)
	if(!isnull(head_aesthetic))
		outfit.head_aesthetic = resolve_npc_pick(head_aesthetic)
	if(!isnull(armor_aesthetic))
		outfit.armor_aesthetic = resolve_npc_pick(armor_aesthetic)
	for(var/path in bound_weapons)
		LAZYOR(outfit.bound_types, path)
	for(var/path in scavenged_from)
		LAZYSET(outfit.steel_swaps, path, scavenged_from[path])
	apply_weapons(outfit)
	apply_backpack(outfit)
	if(!visualsOnly)
		apply_statpack(H)
		apply_skills(H)
		apply_traits(H)

/datum/npc_loadout/proc/npc_patron_amulet(mob/living/carbon/human/H)
	var/datum/patron/god = H?.patron
	if(!god)
		return null
	return GLOB.npc_patron_amulets[god.type]

/datum/npc_loadout/proc/npc_gronn_talisman(mob/living/carbon/human/H)
	var/datum/patron/god = H?.patron
	return (god && GLOB.npc_gronn_talismans[god.type]) || /obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/special

/datum/npc_loadout/proc/apply_statpack(mob/living/carbon/human/H)
	if(!H || !statpack)
		return
	var/datum/npc_statpack/pack = get_npc_part(statpack)
	pack?.apply(H)

/datum/npc_loadout/proc/apply_weapons(datum/outfit/npc/outfit)
	if(!length(weapons))
		return
	var/list/row = pick(weapons)
	if(row[1] == NPC_NOTHING)
		return
	outfit.r_hand = row[1]
	if(length(row) < 2)
		return
	if(prob(length(row) > 2 ? row[3] : 100))
		outfit.l_hand = row[2]

/datum/npc_loadout/proc/apply_backpack(datum/outfit/npc/outfit)
	for(var/path in backpack_contents)
		var/count = backpack_contents[path]
		if(!isnum(count))
			count = 1
		LAZYINITLIST(outfit.backpack_contents)
		outfit.backpack_contents[path] += count

/datum/npc_loadout/proc/apply_skills(mob/living/carbon/human/H)
	if(!H)
		return
	for(var/skill in skills)
		H.adjust_skillrank_up_to(skill, skills[skill], TRUE)

/datum/npc_loadout/proc/apply_traits(mob/living/carbon/human/H)
	if(!H)
		return
	for(var/trait in traits)
		var/trait_source = traits[trait] || INNATE_TRAIT
		ADD_TRAIT(H, trait, trait_source)

/datum/npc_loadout/armor
	abstract_type = /datum/npc_loadout/armor

/datum/npc_loadout/weapon
	abstract_type = /datum/npc_loadout/weapon

/datum/npc_loadout/kit
	abstract_type = /datum/npc_loadout/kit
