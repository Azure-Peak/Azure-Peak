/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe
	name = "troll skull-splitter"
	desc = "This one seems smarter than the rest... And its axe could cut a man in two."
	icon = 'icons/roguetown/mob/monster/trolls/troll_axe.dmi'
	threat_point = THREAT_ELITE
	combat_skill = SKILL_LEVEL_JOURNEYMAN
	boss_class = BOSS_CLASS_TROLL
	perfect_butcher_results = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak/troll = 5,
		/obj/item/natural/hide = 5,
		/obj/item/natural/bundle/bone/full = 1,
		/obj/item/alch/sinew = 7,
		/obj/item/alch/horn = 2,
		/obj/item/alch/viscera = 3,
	)
	head_butcher = /obj/item/natural/head/troll/axe
	health = CAVETROLL_HEALTH // More health compared to normal troll
	maxHealth = CAVETROLL_HEALTH
	regen_rate = 0.01
	melee_damage_lower = 55 // More damage compared to the normal troll
	melee_damage_upper = 70
	base_intents = list(/datum/intent/simple/troll_axe, /datum/intent/simple/troll_axe/chop, /datum/intent/simple/troll_axe/heavy, /datum/intent/simple/troll_stomp)
	attack_sound = BLADEWOOSH_HUGE
	loot = list(/obj/item/rogueweapon/stoneaxe/woodcut/troll)
	ai_controller = /datum/ai_controller/troll_cave

/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe/Initialize(mapload)
	. = ..()
	var/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/axe/troll/swipe = new(src)
	swipe.Grant(src)

/mob/living/simple_animal/hostile/retaliate/rogue/troll/axe/notorious
	health = TROLL_NOTORIOUS_HEALTH
	maxHealth = TROLL_NOTORIOUS_HEALTH

/datum/intent/simple/troll_axe
	name = "cut"
	icon_state = "incut"
	attack_verb = list("cuts", "slashes")
	animname = "cut"
	hitsound = "genslash"
	blade_class = BCLASS_CUT
	penfactor = PEN_LIGHT
	reach = 2
	item_d_type = "slash"
	swingdelay = 3
	wbalance = WBALANCE_HEAVY
	clickcd = TROLL_AXE_ATTACK_SPEED
	miss_text = "hacks at nothing"
	miss_sound = "bladewooshhuge"

/datum/intent/simple/troll_axe/chop
	name = "chop"
	icon_state = "inchop"
	attack_verb = list("chops", "hacks")
	animname = "chop"
	hitsound = "genchop"
	blade_class = BCLASS_CHOP
	penfactor = PEN_MEDIUM
	damfactor = 1.15
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	ai_reuse_cooldown = 4 SECONDS

/datum/intent/simple/troll_axe/heavy
	name = "hack"
	icon_state = "inhack"
	attack_verb = list("chops", "hacks")
	animname = "chop"
	hitsound = "genchop"
	blade_class = BCLASS_CHOP
	penfactor = PEN_HEAVY
	damfactor = 1.25
	swingdelay = 1.3 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	candodge = FALSE
	canparry = FALSE
	clickcd = 1.4 SECONDS
	ai_reuse_cooldown = 10 SECONDS

/datum/intent/simple/troll_stomp
	name = "stomp"
	desc = "A slow stomp that wears down armor."
	icon_state = "insmash"
	attack_verb = list("stomps on", "tramples")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = "smashlimb"
	penfactor = PEN_NONE
	intent_intdamage_factor = 2
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_HEAVY
	ai_reuse_cooldown = 5 SECONDS
	miss_text = "stomps the ground"
	miss_sound = "bluntwooshlarge"
