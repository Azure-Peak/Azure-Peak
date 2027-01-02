/obj/item/trade_curio
	name = "curio"
	icon = 'icons/roguetown/items/valuable.dmi'
	icon_state = "urn_gold"
	w_class = WEIGHT_CLASS_NORMAL
	experimental_inhand = TRUE
	smeltresult = null
	grid_width = 32
	grid_height = 64
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_CURIO

/obj/item/trade_curio/Initialize(mapload)
	roll_curio()
	return ..()

/obj/item/trade_curio/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/trade_curio/proc/roll_curio()
	var/static/list/quality_weights = list(
		ITEM_QUALITY_PREFIX_CRUDE = 1,
		ITEM_QUALITY_PREFIX_ROUGH = 2,
		ITEM_QUALITY_PREFIX_FINE = 4,
		ITEM_QUALITY_PREFIX_FLAWLESS = 2,
		ITEM_QUALITY_PREFIX_MASTERWORK = 1,
	)
	var/static/list/quality_prices = list(
		ITEM_QUALITY_PREFIX_CRUDE = ARTIFACT_SELLPRICE_LOW,
		ITEM_QUALITY_PREFIX_ROUGH = ARTIFACT_SELLPRICE_LOW,
		ITEM_QUALITY_PREFIX_FINE = ARTIFACT_SELLPRICE,
		ITEM_QUALITY_PREFIX_FLAWLESS = ARTIFACT_SELLPRICE_HIGH,
		ITEM_QUALITY_PREFIX_MASTERWORK = ARTIFACT_SELLPRICE_HIGH,
	)
	var/static/list/materials = list(
		/obj/item/forgeable/gold = "gold",
		/obj/item/forgeable/silver = "silver",
		/obj/item/forgeable/bronze = "bronze",
	)
	var/static/list/material_adjectives = list("golden ", "silver ", "bronze ")
	var/material_path = pick(materials)
	var/obj/item/forgeable/shape = pick(get_curio_shapes(material_path))
	var/quality = pickweight(quality_weights)
	var/shape_name = initial(shape.name)
	icon = initial(shape.icon)
	icon_state = initial(shape.icon_state)
	grid_width = initial(shape.grid_width)
	grid_height = initial(shape.grid_height)
	sellprice = quality_prices[quality]
	name = "[quality] [shape_name]"
	for(var/adjective in material_adjectives)
		shape_name = replacetext(shape_name, adjective, "")
	desc = "A [quality] quality [shape_name] of [pick(get_curio_origins())] origin. It is made out of [materials[material_path]]. It depicts [roll_curio_subject()]."

/proc/get_curio_shapes(material_path)
	var/static/list/shapes = list()
	if(!shapes[material_path])
		var/list/found = list()
		for(var/obj/item/forgeable/shape as anything in subtypesof(material_path))
			if(!initial(shape.artifact_glow))
				found += shape
		shapes[material_path] = found
	return shapes[material_path]

/proc/get_curio_origins()
	var/static/list/origins
	if(!origins)
		origins = list()
		for(var/datum/virtue/origin/origin as anything in subtypesof(/datum/virtue/origin))
			if(ispath(origin, /datum/virtue/origin/unknown) || ispath(origin, /datum/virtue/origin/racial) || ispath(origin, /datum/virtue/origin/unselectable))
				continue
			origins += initial(origin.name)
	return origins

/proc/get_curio_roles()
	var/static/list/roles
	if(!roles)
		var/list/titles = GLOB.noble_positions | GLOB.courtier_positions | GLOB.retinue_positions | GLOB.garrison_positions | GLOB.church_positions | GLOB.burgher_positions | GLOB.atc_positions | GLOB.bathhouse_positions | GLOB.tavern_positions | GLOB.peasant_positions | GLOB.sidefolk_positions | GLOB.wanderer_positions | GLOB.inquisition_positions
		roles = titles.Copy()
		for(var/datum/job/job as anything in subtypesof(/datum/job/roguetown))
			if((initial(job.title) in titles) && initial(job.f_title))
				roles |= initial(job.f_title)
	return roles

/proc/curio_article(text)
	return findtext("aeiou", copytext(text, 1, 2)) ? "an" : "a"

/// Returns lists of existing descriptor strings, keyed by "body", "stature" and "feature".
/proc/get_curio_descriptors()
	var/static/list/descriptors
	if(descriptors)
		return descriptors
	var/static/list/custom_types = typecacheof(list(
		/datum/mob_descriptor/body/custom,
		/datum/mob_descriptor/stature/custom,
		/datum/mob_descriptor/prominent/custom,
		/datum/mob_descriptor/face_exp/custom,
	))
	var/static/list/excluded = list(
		"curvy",
		"voluptuous",
		"top heavy",
		"bottom heavy",
		"wench",
		"degenerate",
		"creep",
		"harlot",
		"strumpet",
		"hussy",
		"slattern",
		"bitch",
		"plump figure",
		"prominent chest",
		"prominent posterior",
		"prominent thighs",
		"sensual manners",
		"chaste mannerisms",
		"slave tattoos",
		"cleft lip",
		"bitchy",
		"salacious",
		"coy",
	)
	descriptors = list(
		"body" = list(),
		"stature" = list(),
		"feature" = list(),
	)
	for(var/path in GLOB.mob_descriptors)
		var/datum/mob_descriptor/descriptor = GLOB.mob_descriptors[path]
		if(custom_types[path] || (descriptor.describe in excluded))
			continue
		if(ispath(path, /datum/mob_descriptor/body))
			descriptors["body"] += descriptor.describe
		else if(ispath(path, /datum/mob_descriptor/stature))
			descriptors["stature"] += descriptor.describe
		else if(ispath(path, /datum/mob_descriptor/face_exp))
			descriptors["feature"] += "[curio_article(descriptor.describe)] [descriptor.describe] face"
		else if(ispath(path, /datum/mob_descriptor/prominent) && descriptor.verbage == "%HAVE%")
			descriptors["feature"] += "[descriptor.pre_string][descriptor.describe]"
	return descriptors

/proc/roll_curio_subject()
	var/static/list/poses = list(
		"in a fetal position",
		"hunched over",
		"striking a menacing pose",
		"making a plaintive gesture",
		"cringing",
		"laughing",
		"weeping",
		"screaming",
		"praying",
		"contemplating",
		"traveling",
		"falling",
		"looking dejected",
		"looking terrified",
		"looking offended",
		"looking confused",
		"looking fogged",
		"sewing padded armor",
		"ordering from the blacksmith",
		"attacked by mirespiders",
		"attacked by deep ones",
		"attacked by cultists",
		"attacked by goblins",
		"asleep at their post",
		"counting mammons",
		"picking a lock",
		"reading a wanted poster",
		"selling a curio",
		"admiring a curio",
	)
	/// Work both alone and with a second figure.
	var/static/list/activities = list(
		"delving into a ruin",
		"delving into a dungeon",
		"doing a contract",
		"swimming in the river",
		"falling down the moat",
		"stepping into kneestingers",
		"fighting in the arena",
		"eating",
		"drinking",
		"fishing off the pier",
		"digging a grave",
		"being chased by volves",
		"fleeing from a troll",
		"riding a saiga",
		"hiding in a closet",
		"waiting for the Steward",
		"getting lost in the bog",
		"arguing over steel gears",
	)
	var/static/list/shared_actions = list(
		"playing chess with",
		"playing checkers with",
		"sparring with",
		"magic dueling with",
		"having a theological debate with",
		"having a wretched barfight with",
		"haggling with",
		"signing a contract with",
		"losing at dice with",
		"blaming a failed dungeon delve on",
	)
	var/list/townsfolk = get_curio_townsfolk()
	. = roll_curio_figure(townsfolk)
	if(prob(CURIO_SECOND_SUBJECT_CHANCE))
		var/action = pick(shared_actions + activities)
		if(action in activities)
			action += " with"
		. += ", [action] [roll_curio_figure(townsfolk)]"
	else
		. += ", [pick(poses + activities)]"

/// Picks a living name out of townsfolk, or makes up a figure. A picked name is removed so it cannot repeat.
/proc/roll_curio_figure(list/townsfolk)
	if(length(townsfolk) && prob(CURIO_LIVING_SUBJECT_CHANCE))
		return pick_n_take(townsfolk)
	var/list/descriptors = get_curio_descriptors()
	var/body = pick(descriptors["body"])
	var/role = prob(CURIO_ROLE_SUBJECT_CHANCE) ? pick(get_curio_roles()) : pick(descriptors["stature"])
	. = "[curio_article(body)] [body] [role]"
	if(prob(CURIO_FEATURE_CHANCE))
		. += " with [pick(descriptors["feature"])]"

/proc/get_curio_townsfolk()
	. = list()
	var/list/wanted = GLOB.outlawed_players | GLOB.excommunicated_players
	for(var/datum/bounty/bounty as anything in GLOB.head_bounties)
		wanted |= bounty.target
	for(var/mob/living/carbon/human/candidate in GLOB.player_list)
		if(candidate.stat == DEAD || !candidate.real_name || (candidate.real_name in wanted))
			continue
		if(HAS_TRAIT(candidate, TRAIT_OUTLAW) || (candidate.job in GLOB.antagonist_positions))
			continue
		var/area/candidate_area = get_area(candidate)
		if(candidate_area && GLOB.roguetown_areas_typecache[candidate_area.type])
			. += candidate.real_name
