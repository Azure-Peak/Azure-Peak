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
	name = "Drakkyn's Claw"
	desc = "A quick swiping claw attack."
	attack_verb = list("claws", "rakes", "slashes")
	hitsound = "genslash"
	reach = 2
	damfactor = 1.1
	clickcd = CLICK_CD_QUICK
	miss_sound = "bladewooshlarge"

/datum/intent/simple/bite/dragon
	name = "Drakkyn's Bite"
	desc = "Bite at your enemies with teeth, sinking into their armor and piercing through. Leaves you very vulnerable."
	icon_state = "inimpale"
	attack_verb = list("bites", "sinks its teeth into")
	blade_class = BCLASS_STAB
	hitsound = "genstab"
	penfactor = PEN_MEDIUM
	damfactor = 1.2
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_HEAVY
	ai_reuse_cooldown = 6 SECONDS
	miss_sound = "bladewooshlarge"

/datum/intent/simple/dragon_tail
	name = "Tail Jab"
	desc = "3 tiles reach blunt attack with high damage. Leaves you vulnerable for 1.5s after using the attack."
	icon_state = "injab"
	attack_verb = list("jabs", "rams")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	item_d_type = "blunt"
	hitsound = "smashlimb"
	penfactor = PEN_NONE
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	reach = 3
	damfactor = 1.3
	swingdelay = 3
	clickcd = CLICK_CD_HEAVY
	ai_reuse_cooldown = 8 SECONDS
	self_vulnerable = 1.5 SECONDS
	miss_text = "jabs its tail at nothing"
	miss_sound = "bluntwooshlarge"

/datum/intent/simple/dragon_tail/swipe
	name = "Tail Swipe"
	desc = "Sweeping Attack on a 3x3 tiles in front of you, blunt damage. High delay but devastating."
	icon_state = "insweep"
	attack_verb = list("sweeps through", "smashes across")
	damfactor = 1.4
	swingdelay = 1.3 SECONDS
	swingdelay_type = SWINGDELAY_CANCEL
	candodge = FALSE
	canparry = FALSE
	clickcd = CLICK_CD_GLACIAL
	ai_reuse_cooldown = 15 SECONDS
	self_vulnerable = 0
	cleave = /datum/cleave_pattern/frontal_square
	miss_text = "sweeps its tail through nothing"
	miss_sound = "bluntwooshhuge"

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

/datum/intent/simple/body_slam/stone
	attack_verb = list("slams", "crushes", "pounds")
	hitsound = list('sound/combat/hits/onstone/wallhit.ogg', 'sound/combat/hits/onstone/wallhit2.ogg', 'sound/combat/hits/onstone/wallhit3.ogg')
	cleave = /datum/cleave_pattern/horizontal_sweep

/datum/intent/simple/body_slam/wood
	hitsound = "woodimpact"
