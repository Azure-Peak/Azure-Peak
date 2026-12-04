/datum/antagonist/unbound_death_knight
	name = "Unbound Death Knight"
	roundend_category = "Unbound Death Knight"
	antagpanel_category = "Unbound Death Knight"
	job_rank = ROLE_UNBOUND_DEATHKNIGHT
	confess_lines = list(
		"I WILL LIVE ETERNAL!",
		"YOU CANNOT KILL ME!",
		"I AM ALREADY DEAD YOU MORON!"
	)
	rogue_enabled = TRUE

/datum/antagonist/unbound_death_knight/on_gain()
	. = ..()
	skeletonize()
	equip_knight()
	forge_objectives()

/// Skeletonizes the owner using shared become_skeleton() proc.
/datum/antagonist/unbound_death_knight/proc/skeletonize()
	var/mob/living/carbon/human/L = owner.current
	L.become_skeleton(FALSE)
	ADD_TRAIT(L, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(L, TRAIT_SHATTER_KILL, TRAIT_GENERIC)
	ADD_TRAIT(L, TRAIT_NONAMESTEAL, TRAIT_GENERIC)
	ADD_TRAIT(L, TRAIT_SKELETAL_GIB_ON_DEATH, TRAIT_GENERIC)

/datum/antagonist/unbound_death_knight/proc/equip_knight()
	owner.unknow_all_people()
	for (var/datum/mind/MF in get_minds())
		owner.become_unknown_to(MF)

	var/mob/living/carbon/human/H = owner.current
	H.cmode_music = 'sound/music/combat_cult.ogg'
	H.faction = list(FACTION_UNDEAD)
	INVOKE_ASYNC(H, TYPE_PROC_REF(/mob/living/carbon/human, equipOutfit), /datum/outfit/job/roguetown/unbound_deathknight)

/datum/antagonist/unbound_death_knight/greet()
	sleep(5 SECONDS) // Lets all other messages finish before we start.
	to_chat(owner, span_warning("You feel the power of unknown energy course through you."))
	sleep(1 SECONDS)
	to_chat(owner, span_warning("You are... Awake? But how?"))
	sleep(1 SECONDS)
	to_chat(owner, span_warning("The realization of what is happening slowly overwhelms you with horror..."))
	sleep(2 SECONDS)
	to_chat(owner, "<span class='pulsedeath'>Your master is gone!</span>")
	sleep(1 SECONDS)
	to_chat(owner, "<span class='pulsedeath'>You have no orders!</span>")
	sleep(1 SECONDS)
	to_chat(owner, "<span class='pulsedeath'>You have no goal!</span>")
	sleep(2 SECONDS)
	to_chat(owner, "<span class='pulsedeath'>You have no reason to be here. But you are awake.</span>")

/datum/antagonist/unbound_death_knight/proc/forge_objectives()
	var/list/hoomans = list()
	for(var/mob/living/carbon/human/H in GLOB.player_list)
		if(H.stat != CONSCIOUS)
			continue

		if(H?.mind == owner)
			continue

		hoomans |= H

	INVOKE_ASYNC(src, PROC_REF(greet)) // Solvful text while we wait 30 seconds for poll to finish
	// Firstly, we will try finding targets for protect/kill.
	var/list/targets = pollCandidates(
		"Would you like to be a target for a death knight?",
		ignore_category = POLL_IGNORE_DEATHKNIGHT_TARGET,
		group = hoomans
	)
	if(!length(targets))
		return

	var/mob/living/carbon/human/poor_sod
	for(var/i = 0 to 3)
		var/mob/living/carbon/human/candidate = pick_n_take(targets)
		if(!candidate?.mind)
			continue

		poor_sod = candidate
		break

	if(poor_sod) // Prioritizing player to player interactions at all costs
		var/datum/objective/lordscommandment
		if(rand(50))
			lordscommandment = new /datum/objective/protect
		else
			lordscommandment = new /datum/objective/assassinate

		lordscommandment.target = poor_sod.mind
		lordscommandment.owner = owner
		lordscommandment.update_explanation_text()
		objectives += lordscommandment
	else // "Freeform" objective is assigned if no players opt in
		var/datum/objective/free = new /datum/objective
		free.name = "Protect area"
		if(prob(50))
			free.explanation_text = "Keep the living out of the Northern Hamlet."
		else
			free.explanation_text = "Defend the Northern Hamlet against trespassers."
		objectives += free

	to_chat(owner, "<span class='pulsedeath'>Suddenly, you remember your master's last commandment...</span>")
	owner.announce_objectives()

/datum/outfit/job/roguetown/unbound_deathknight
	name = "Unbound Death Knight"
	class_choices = list(
		/datum/class_choice/unbound_helm,
		/datum/class_choice/unbound_deathknight_weapon,
	)

/datum/outfit/job/roguetown/unbound_deathknight/pre_equip(mob/living/carbon/human/H)
	..()

	change_origin(H, /datum/virtue/origin/unselectable/skeleton, "Legion")

	H.adjust_skillrank(/datum/skill/combat/knives, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 4, TRUE) //Full antagonist, they keep this.
	H.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/riding, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/reading, 4, TRUE)
	H.mind.AddSpell(new /datum/action/cooldown/spell/bonemend)

	beltl = /obj/item/rogueweapon/scabbard/sword
	belt = /obj/item/storage/belt/rogue/leather
	pants = /obj/item/clothing/under/roguetown/platelegs/blkknight/death
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/blkknight
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/black
	armor = /obj/item/clothing/suit/roguetown/armor/plate/blkknight/death
	gloves = /obj/item/clothing/gloves/roguetown/plate/blkknight/death
	backr = /obj/item/storage/backpack/rogue/satchel/black

	H.change_stat(STATKEY_INT, 3)
	H.change_stat(STATKEY_STR, 2)
	H.change_stat(STATKEY_WIL, 2)
	H.change_stat(STATKEY_CON, 2)
	H.change_stat(STATKEY_SPD, -3)

	H.ambushable = FALSE
	//we allow swift intent, solo full antag undead
	H.adjust_blindness(-3)

	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife/idagger/steel/special = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1
	)
	H.set_blindness(0)
	var/datum/skeleton_features/features = new(H, FALSE, null, TRUE)
	var/list/questions = list()
	var/list/defaults = list()
	var/list/validators = list()
	var/list/descriptions = list()
	features.add_questions(questions, defaults, validators, descriptions)
	features.apply(H, ask_class_choices(H, questions, defaults, validators, descriptions))

/datum/class_choice/unbound_helm
	name = "Helm"
	slot = "head"
	options = list(
		"Pigface Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/black,
		"Steel Savoyard" = /obj/item/clothing/head/roguetown/helmet/heavy/guard/black,
		"Barred Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/sheriff/black,
		"Bucket Helmet" = /obj/item/clothing/head/roguetown/helmet/heavy/bucket/black,
		"Knight's Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/black,
		"Visored Sallet" = /obj/item/clothing/head/roguetown/helmet/sallet/visored/black,
		"Armet" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/black,
		"Hounskull Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/black,
		"Klappvisier Bascinet" = /obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/black,
		"Slitted Kettle" = /obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle/black,
		"None",
	)

/datum/class_choice/unbound_deathknight_weapon
	name = "Weapon"
	options = list(
		"Longsword" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
			"l_hand" = /obj/item/rogueweapon/sword/long,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Steel Warhammer" = list(
			"skills" = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/mace/warhammer/steel,
			"backl" = /obj/item/rogueweapon/shield/tower/metal,
		),
		"Halberd" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT),
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"r_hand" = /obj/item/rogueweapon/halberd,
		),
	)

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/guard/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/sheriff/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/bucket/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/knight/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/sallet/visored/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan/black
	color = CLOTHING_BLACK

/obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle/black
	color = CLOTHING_BLACK

/obj/item/clothing/suit/roguetown/armor/plate/blkknight/death
	color = CLOTHING_BLACK

/obj/item/clothing/shoes/roguetown/boots/armor/blkknight/death
	color = CLOTHING_BLACK

/obj/item/clothing/gloves/roguetown/plate/blkknight/death
	color = CLOTHING_BLACK

/obj/item/clothing/under/roguetown/platelegs/blkknight/death
	color = CLOTHING_BLACK
