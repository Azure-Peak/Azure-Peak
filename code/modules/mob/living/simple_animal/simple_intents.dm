/datum/intent/simple/bite/crunch
	name = "crunch"
	icon_state = "incrush"
	attack_verb = list("crunches", "clamps down on")
	hitsound = "smashlimb"
	penfactor = PEN_HEAVY
	swingdelay = 0.5 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_CHARGED
	ai_reuse_cooldown = 8 SECONDS
	miss_sound = "bladewooshmed"

/datum/intent/simple/bite/crunch/committed
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL

/datum/intent/simple/claw/mossback/crush
	name = "crushing claw"
	icon_state = "incrush"
	attack_verb = list("crushes", "clamps down on")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = "smashlimb"
	swingdelay = 1 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	damfactor = 1.25
	candodge = FALSE
	canparry = FALSE
	clickcd = 1.3 SECONDS
	ai_reuse_cooldown = 12 SECONDS
	miss_text = "snaps its claw shut on nothing"
	miss_sound = "bluntwooshlarge"

/datum/intent/simple/claw/dragon
	attack_verb = list("claws", "rakes", "slashes")
	hitsound = "genslash"
	reach = 2
	clickcd = DRAGON_ATTACK_SPEED
	ai_reuse_cooldown = 6 SECONDS
	cleave = /datum/cleave_pattern/horizontal_sweep
	miss_sound = "bladewooshlarge"

/datum/intent/simple/maul
	name = "maul"
	icon_state = "inrend"
	attack_verb = list("mauls", "rends", "tears into")
	animname = "cut"
	blade_class = BCLASS_CUT
	item_d_type = "slash"
	hitsound = "genslash"
	chargetime = 0
	penfactor = PEN_NONE
	damfactor = 1.25
	swingdelay = 1 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	candodge = FALSE
	canparry = FALSE
	clickcd = 1.3 SECONDS
	ai_reuse_cooldown = 12 SECONDS
	miss_text = "tears at nothing"
	miss_sound = "bladewooshlarge"

/datum/intent/simple/maul/sweep
	name = "sweeping maul"
	icon_state = "insweep"
	cleave = /datum/cleave_pattern/horizontal_sweep

/datum/intent/simple/body_slam
	name = "slam"
	icon_state = "insmash"
	attack_verb = list("slams into", "rams", "tramples")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = "smashlimb"
	chargetime = 0
	penfactor = PEN_NONE
	damfactor = 1.25
	swingdelay = 1 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	candodge = FALSE
	canparry = FALSE
	clickcd = 1.3 SECONDS
	ai_reuse_cooldown = 15 SECONDS
	miss_text = "slams the ground"
	miss_sound = "bluntwooshlarge"

/datum/intent/simple/body_slam/heavy
	damfactor = 1
	swingdelay = 1.3 SECONDS
	clickcd = 1.4 SECONDS

/datum/intent/simple/body_slam/heavy/dragon
	reach = 2
	cleave = /datum/cleave_pattern/horizontal_sweep

/datum/intent/simple/body_slam/stone
	attack_verb = list("slams", "crushes", "pounds")
	hitsound = list('sound/combat/hits/onstone/wallhit.ogg', 'sound/combat/hits/onstone/wallhit2.ogg', 'sound/combat/hits/onstone/wallhit3.ogg')
	cleave = /datum/cleave_pattern/horizontal_sweep

/datum/intent/simple/body_slam/wood
	hitsound = "woodimpact"
