/datum/intent/simple/elemental_unarmed
	name = "elemental unarmed"
	icon_state = "instrike"
	attack_verb = list("punches", "strikes", "rolls on", "crushes")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	hitsound = list('sound/combat/hits/onstone/wallhit.ogg', 'sound/combat/hits/onstone/wallhit2.ogg', 'sound/combat/hits/onstone/wallhit3.ogg')
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3

/datum/intent/simple/elementalt2_unarmed
	name = "elemental unarmed"
	icon_state = "instrike"
	attack_verb = list("punches", "strikes", "kicks", "steps on", "crushes")
	animname = "strike"
	blade_class = BCLASS_SMASH
	hitsound = list('sound/combat/hits/onstone/wallhit.ogg', 'sound/combat/hits/onstone/wallhit2.ogg', 'sound/combat/hits/onstone/wallhit3.ogg')
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3

/datum/intent/simple/elementalt2_unarmed/dryad
	hitsound = "woodimpact"

/datum/intent/simple/watcher_slam
	name = "slam"
	desc = "A quick slam with your body."
	icon_state = "inbash"
	attack_verb = list("slams into", "rams")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = "punch_hard"
	penfactor = PEN_NONE
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	damfactor = 1.2
	swingdelay = 3
	clickcd = CLICK_CD_QUICK
	miss_sound = "bluntwooshmed"

/datum/intent/simple/magma_lash
	name = "Magma's Lash"
	desc = "Lashes out with a flaming whip of lava at a distant foe, inflicting burning damage."
	icon_state = "inlash"
	attack_verb = list("lashes", "sears")
	animname = "strike"
	blade_class = BCLASS_BURN
	item_d_type = "fire"
	melee_damage_type = BURN
	hitsound = 'sound/items/firelight.ogg'
	penfactor = PEN_NONE
	reach = 2
	damfactor = 1.5
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_HEAVY
	ai_reuse_cooldown = 6 SECONDS
	miss_text = "lashes at nothing"
	miss_sound = "bluntwooshmed"
