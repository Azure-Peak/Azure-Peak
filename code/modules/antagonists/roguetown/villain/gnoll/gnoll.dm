// Scaling: No storyteller slot caps or solo event. Gnoll slots come from:
//	- The Gnoll job's gnollslot_update() (storyteller-driven job slot scaling)
//	- Migrant waves (+2 slots, capped by storyteller maxcap)
/datum/antagonist/gnoll
	name = "Gnoll"
	roundend_category = "Gnolls"
	antagpanel_category = "Gnolls"
	job_rank = ROLE_GNOLL
	storyteller_antag_flags = STORYTELLER_ANTAG_SOFT

/datum/antagonist/gnoll/on_gain()
	owner.special_role = "Gnoll"
	if(ishuman(owner.current))
		ADD_TRAIT(owner.current, TRAIT_OUTLAW, TRAIT_GENERIC)

	return ..()

/datum/antagonist/gnoll/on_removal()
	. = ..()
	if(owner)
		owner.special_role = null

/mob/living/carbon/human/proc/gnoll_feed(mob/living/carbon/human/target, healing_amount = 10)
	if(!istype(target))
		return
	if(has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder) || has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder/blessed))
		to_chat(src, span_notice("My power is weakened, I cannot heal!"))
		return
	if(target.mind)
		if(target.mind.has_antag_datum(/datum/antagonist/zombie))
			to_chat(src, span_warning("I should not feed on rotten flesh."))
			return
		if(target.mind.has_antag_datum(/datum/antagonist/vampire))
			to_chat(src, span_warning("I should not feed on corrupted flesh."))
			return
		if(target.mind.has_antag_datum(/datum/antagonist/gnoll))
			to_chat(src, span_warning("I should not feed on my kin's flesh."))
			return

	to_chat(src, span_warning("I feed on succulent flesh. I feel reinvigorated."))
	return src.reagents.add_reagent(/datum/reagent/medicine/healthpot, healing_amount)

/datum/intent/simple/werewolf/gnoll

/obj/item/rogueweapon/werewolf_claw/gnoll
	name = "Gnoll Claw"
	wlength = WLENGTH_SHORT
	wbalance = WBALANCE_NORMAL
	possible_item_intents = list(/datum/intent/simple/gnoll_cut, /datum/intent/simple/werewolf/gnoll, /datum/intent/mace/smash/werewolf/gnoll, /datum/intent/mace/strike/gnoll)
	alt_grips = list(/datum/alt_grip/gnoll_dig)

/obj/item/rogueweapon/werewolf_claw/gnoll/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)
	AddComponent(/datum/component/spade, TRUE)

/obj/item/rogueweapon/werewolf_claw/gnoll/on_drop_key(mob/living/user)
	user.temporarilyRemoveItemFromInventory(src, force = TRUE)
	qdel(src)
	return TRUE

/obj/item/rogueweapon/werewolf_claw/gnoll/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Dropping the claw retracts it, freeing that hand. Using Gnoll claws.")
	. += span_info("In the digging grip, the 'SCOOP' intent will dig like a shovel.")
	. += span_info("Right clicking the claw while it's not in your active hand will swap between the modes for SCOOP: digging a hole, sifting for clay and stone, or sifting for bait.")

/obj/item/rogueweapon/werewolf_claw/gnoll/generic
	abstract_type = /obj/item/rogueweapon/werewolf_claw/gnoll/generic
	force = GNOLL_CLAW_FORCE_GENERIC
	wdefense = GNOLL_CLAW_WDEFENSE_GENERIC
	special = /datum/special_intent/dagger_dash

/obj/item/rogueweapon/werewolf_claw/gnoll/generic/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/generic/left
	icon_state = "claw_l"

/obj/item/rogueweapon/werewolf_claw/gnoll/champion
	abstract_type = /obj/item/rogueweapon/werewolf_claw/gnoll/champion
	force = GNOLL_CLAW_FORCE_CHAMPION
	wdefense = GNOLL_CLAW_WDEFENSE_CHAMPION
	special = /datum/special_intent/shin_swipe

/obj/item/rogueweapon/werewolf_claw/gnoll/champion/right
	icon_state = "claw_r"

/obj/item/rogueweapon/werewolf_claw/gnoll/champion/left
	icon_state = "claw_l"

/datum/intent/simple/werewolf/gnoll
	name = "claw"
	icon_state = "inchop"
	blade_class = BCLASS_CHOP
	attack_verb = list("claws", "mauls", "eviscerates")
	animname = "chop"
	hitsound = list('sound/combat/hits/bladed/genchop (1).ogg', 'sound/combat/hits/bladed/genchop (2).ogg', 'sound/combat/hits/bladed/genchop (3).ogg')
	hitsound = "genslash"
	penfactor = PEN_MEDIUM
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	item_d_type = "slash"
	damfactor = 1.4
	swingdelay = 0.8 SECONDS
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_CHARGED

/datum/intent/mace/smash/werewolf/gnoll
	name = "thrash"
	desc = "A powerful, smash of lycan muscle that deals normal damage but can throw a standing opponent back and slow them down, based on your strength. Ineffective below 10 strength. Slowdown & Knockback scales to your Strength up to 15 (1 - 5 tiles). Cannot be used consecutively more than every 5 seconds on the same target. Prone targets halve the knockback distance."
	icon_state = "insmash"
	maxrange = 5
	chargetime = 1
	penfactor = PEN_NONE

/datum/intent/simple/gnoll_cut
	name = "cutting claw"
	hitsound = "genslash"
	penfactor = PEN_LIGHT
	candodge = TRUE
	canparry = TRUE
	miss_text = "slashes the air!"
	miss_sound = "bluntwooshlarge"
	icon_state = "incut"
	attack_verb = list("cuts", "slashes")
	animname = "cut"
	blade_class = BCLASS_CUT
	item_d_type = "slash"

/datum/intent/mace/strike/gnoll
	name = "armor rending strike"
	miss_text = "strikes the air!"
	miss_sound = "bluntwooshlarge"
	attack_verb = list("punches", "strikes", "tears")

/obj/item/storage/backpack/rogue/satchel/gnoll
	name = "stained satchel"
	desc = "A fetid sack fashioned into a storage accessory. Whatever's put there inevitably comes out twice the bloody."
	mob_overlay_icon = null
