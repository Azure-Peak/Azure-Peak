/datum/status_effect/buff
	status_type = STATUS_EFFECT_REFRESH
	/// Buffs sharing this group are mutually exclusive; only the highest exclusive_priority stays.
	var/exclusive_group = null
	/// Higher wins within a group; on a tie the newcomer replaces the incumbent.
	var/exclusive_priority = 0
	/// TRUE if refused on-apply by a stronger group member
	var/rejected_by_exclusion = FALSE
	var/exclusive_quiet = FALSE

/datum/status_effect/buff/on_apply()
	if(exclusive_group && owner)
		var/list/outranked = list()
		for(var/datum/status_effect/buff/rival in owner.status_effects)
			if(rival == src || rival.exclusive_group != exclusive_group)
				continue
			if(rival.exclusive_priority > exclusive_priority)
				rejected_by_exclusion = TRUE
				effectedstats = list()
				if(!exclusive_quiet)
					owner.balloon_alert_to_viewers("superseded!")
				return FALSE
			outranked += rival
		for(var/datum/status_effect/buff/loser in outranked)
			qdel(loser) // Destroy() handles list cleanup + on_remove
	return ..()

/datum/status_effect/buff/altar_divine_favor
	id = "altar_divine_favor"
	alert_type = /atom/movable/screen/alert/status_effect/buff/altar_divine_favor
	duration = 10 MINUTES
	effectedstats = list(STATKEY_WIL = 1, STATKEY_LCK = 1)

/atom/movable/screen/alert/status_effect/buff/altar_divine_favor
	name = "Divine Favor"
	desc = "The Ten have accepted my offering. I am blessed."
	icon_state = "stressvg"


/datum/status_effect/buff/drunk
	id = "drunk"
	alert_type = /atom/movable/screen/alert/status_effect/buff/drunk
	effectedstats = list(STATKEY_INT = -2, STATKEY_WIL = 1)
	duration = 5 MINUTES

/datum/status_effect/buff/drunk/on_creation(mob/living/new_owner)
	new_owner.sate_addiction(/datum/charflaw/addiction/alcoholic)
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	. = ..()

/atom/movable/screen/alert/status_effect/buff/drunk
	name = "Drunk"
	desc = ""
	icon_state = "drunk"

/atom/movable/screen/alert/status_effect/buff/drunkmurk
	name = "Murk-Knowledge"
	desc = ""
	icon_state = "drunk"

/atom/movable/screen/alert/status_effect/buff/drunknoc
	name = "Noc-Shine Strength"
	desc = ""
	icon_state = "drunk"

/atom/movable/screen/alert/status_effect/buff/fyreball
	name = "Fyreball Endurance"
	desc = "It burns so good..."
	icon_state = "drunk"

/datum/status_effect/buff/murkwine
	id = "murkwine"
	alert_type = /atom/movable/screen/alert/status_effect/buff/drunkmurk
	effectedstats = list(STATKEY_INT = 5)
	duration = 2 MINUTES

/datum/status_effect/buff/murkwine/on_creation(mob/living/new_owner)
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	. = ..()

/datum/status_effect/buff/nocshine
	id = "nocshine"
	alert_type = /atom/movable/screen/alert/status_effect/buff/drunknoc
	effectedstats = list(STATKEY_STR = 1, STATKEY_WIL = 1)
	duration = 2 MINUTES

/datum/status_effect/buff/nocshine/on_creation(mob/living/new_owner)
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	. = ..()

/datum/status_effect/buff/fyreball
	id = "fyreball"
	alert_type = /atom/movable/screen/alert/status_effect/buff/fyreball
	effectedstats = list(STATKEY_WIL = 1) // Feel the burn. Endure the burn. (Two sips / 10 drams gets you drunk, for a total of +2will/-2int)
	duration = 2 MINUTES

/datum/status_effect/buff/fyreball/on_creation(mob/living/new_owner)
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	. = ..()

/datum/status_effect/buff/snackbuff
	id = "snack"
	alert_type = /atom/movable/screen/alert/status_effect/buff/snackbuff
	effectedstats = list(STATKEY_WIL = 1)
	duration = 8 MINUTES

/datum/status_effect/buff/snackbuff/on_creation(mob/living/new_owner)
	. = ..()
	if(!.)
		return FALSE
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	return TRUE

/atom/movable/screen/alert/status_effect/buff/snackbuff
	name = "Good Snack"
	desc = "Better than plain bread. Tasty."
	icon_state = "snackbuff"

/datum/status_effect/buff/snackbuff/on_apply() //can't stack two snack buffs, it'll keep the highest one
	. = ..()
	owner.add_stress(/datum/stressevent/goodsnack)
	if(owner.has_status_effect(/datum/status_effect/buff/mealbuff))
		owner.remove_status_effect(/datum/status_effect/buff/mealbuff)
	if(owner.has_status_effect(/datum/status_effect/buff/greatsnackbuff) || owner.has_status_effect(/datum/status_effect/buff/greatmealbuff))
		owner.remove_status_effect(/datum/status_effect/buff/snackbuff)


/datum/status_effect/buff/greatsnackbuff
	id = "greatsnack"
	alert_type = /atom/movable/screen/alert/status_effect/buff/greatsnackbuff
	effectedstats = list(STATKEY_CON = 1,STATKEY_WIL = 1)
	duration = 10 MINUTES

/datum/status_effect/buff/greatsnackbuff/on_creation(mob/living/new_owner)
	. = ..()
	if(!.)
		return FALSE
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	return TRUE

/atom/movable/screen/alert/status_effect/buff/greatsnackbuff
	name = "Great Snack!"
	desc = "Nothing like a great and nutritious snack to help you on that final stretch. I feel invigorated."
	icon_state = "snackbuff"

/datum/status_effect/buff/greatsnackbuff/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/greatsnack)
	if(owner.has_status_effect(/datum/status_effect/buff/mealbuff) || owner.has_status_effect(/datum/status_effect/buff/snackbuff))
		owner.remove_status_effect(/datum/status_effect/buff/mealbuff)
		owner.remove_status_effect(/datum/status_effect/buff/snackbuff)
	if (owner.has_status_effect(/datum/status_effect/buff/greatmealbuff))
		owner.remove_status_effect(/datum/status_effect/buff/greatsnackbuff)

/datum/status_effect/buff/mealbuff
	id = "meal"
	alert_type = /atom/movable/screen/alert/status_effect/buff/mealbuff
	effectedstats = list(STATKEY_CON = 1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/mealbuff
	name = "Good Meal"
	desc = "A meal a day keeps the barber away, or at least it makes it slightly easier."
	icon_state = "foodbuff"

/datum/status_effect/buff/mealbuff/on_creation(mob/living/new_owner)
	. = ..()
	if(!.)
		return FALSE
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	return TRUE

/datum/status_effect/buff/mealbuff/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/goodmeal)
	if(owner.has_status_effect(/datum/status_effect/buff/snackbuff))
		owner.remove_status_effect(/datum/status_effect/buff/snackbuff)
	if (owner.has_status_effect(/datum/status_effect/buff/greatsnackbuff) || owner.has_status_effect(/datum/status_effect/buff/greatmealbuff))
		owner.remove_status_effect(/datum/status_effect/buff/mealbuff)

/datum/status_effect/buff/greatmealbuff
	id = "greatmeal"
	alert_type = /atom/movable/screen/alert/status_effect/buff/greatmealbuff
	effectedstats = list(STATKEY_CON = 1, STATKEY_WIL = 1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/greatmealbuff
	name = "Great Meal!"
	desc = "That meal was something akin to a noble's feast! It's bound to keep me energized for an entire day."
	icon_state = "foodbuff"

/datum/status_effect/buff/greatmealbuff/on_creation(mob/living/new_owner)
	. = ..()
	if(!.)
		return FALSE
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	return TRUE

/datum/status_effect/buff/greatmealbuff/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/greatmeal)
	if(owner.has_status_effect(/datum/status_effect/buff/mealbuff) || owner.has_status_effect(/datum/status_effect/buff/snackbuff) || owner.has_status_effect(/datum/status_effect/buff/greatsnackbuff))
		owner.remove_status_effect(/datum/status_effect/buff/mealbuff)
		owner.remove_status_effect(/datum/status_effect/buff/snackbuff)
		owner.remove_status_effect(/datum/status_effect/buff/greatsnackbuff)

/datum/status_effect/buff/sweet
	id = "sugar"
	alert_type = /atom/movable/screen/alert/status_effect/buff/sweet
	effectedstats = list(STATKEY_LCK = 1)
	duration = 8 MINUTES

/datum/status_effect/buff/sweet/on_creation(mob/living/new_owner)
	if(HAS_TRAIT(new_owner, TRAIT_NOHUNGER))
		return FALSE
	. = ..()

/atom/movable/screen/alert/status_effect/buff/sweet
	name = "Sweet Embrace"
	desc = "Sweets are always a sign of good luck, everything goes well when you eat some of them."
	icon_state = "sweetbuff"

/datum/status_effect/buff/sweet/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/sweet)

/datum/status_effect/buff/druqks
	id = "druqks"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_INT = 5,STATKEY_SPD = 3,STATKEY_LCK = -5)
	duration = 2 MINUTES
	examine_text = "They're high as a kite! They seem wired, with blown pupils and words tumbling out too fast."

/datum/status_effect/buff/druqks/on_apply()
	. = ..()
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/canopy) in owner.client.screen
			PM.backdrop(owner)
			owner.add_stress(/datum/stressevent/high)

/datum/status_effect/buff/druqks/on_remove()
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/canopy) in owner.client.screen
			PM.backdrop(owner)
			owner.remove_stress(/datum/stressevent/high)

	. = ..()

/atom/movable/screen/alert/status_effect/buff/druqks
	name = "High"
	desc = ""
	icon_state = "acid"

/datum/status_effect/buff/ozium
	id = "ozium"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = -5, STATKEY_PER = 2)
	duration = 30 SECONDS
	examine_text = "They're high as a kite! They seem dull-eyed and sluggish, numb to any pain."

/datum/status_effect/buff/ozium/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/ozium)
	ADD_TRAIT(owner, TRAIT_NOPAIN, id)

/datum/status_effect/buff/ozium/on_remove()
	owner.remove_stress(/datum/stressevent/ozium)
	REMOVE_TRAIT(owner, TRAIT_NOPAIN, id)
	. = ..()

/datum/status_effect/buff/moondust
	id = "moondust"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = 2, STATKEY_WIL = 2, STATKEY_INT = -2)
	duration = 30 SECONDS
	examine_text = "They're high as a kite! They seem twitchy, sniffling and unable to keep still."

/datum/status_effect/buff/moondust/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/moondust)

/datum/status_effect/buff/moondust_purest
	id = "purest moondust"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = 3, STATKEY_WIL = 3, STATKEY_INT = -2)
	duration = 40 SECONDS
	examine_text = "They're high as a kite! They seem violently jittery, jaw grinding and eyes darting everywhere."

/datum/status_effect/buff/moondust_purest/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/moondust_purest)

/datum/status_effect/buff/herozium
	id = "herozium"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = -5, STATKEY_WIL = 4, STATKEY_INT = -3, STATKEY_CON = 3)
	duration = 80 SECONDS
	var/originalcmode = ""
	examine_text = "They're high as a kite! They seem heavy-lidded and slow, as if transcending reality in their own lenses."

/datum/status_effect/buff/herozium/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/ozium)
	ADD_TRAIT(owner, TRAIT_NOPAIN, id)
	ADD_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, id)
	originalcmode = owner.cmode_music
	owner.cmode_music = 'sound/music/combat_ozium.ogg'

/datum/status_effect/buff/herozium/on_remove()
	owner.remove_stress(/datum/stressevent/ozium)
	REMOVE_TRAIT(owner, TRAIT_NOPAIN, id)
	REMOVE_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, id)
	owner.cmode_music = originalcmode
	. = ..()

/datum/status_effect/buff/starsugar
	id = "starsugar"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = 4, STATKEY_WIL = 4, STATKEY_INT = -3, STATKEY_CON = -3)
	duration = 80 SECONDS
	var/originalcmode = ""
	examine_text = "They're high as a kite! They seem frantic, with huge pupils and a body that won't stop moving."

/datum/status_effect/buff/starsugar/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/starsugar)
	ADD_TRAIT(owner, TRAIT_DODGEEXPERT, id)
	ADD_TRAIT(owner, TRAIT_DARKVISION, id)
	if(owner.has_status_effect(/datum/status_effect/debuff/sleepytime))
		owner.remove_status_effect(/datum/status_effect/debuff/sleepytime)
	originalcmode = owner.cmode_music
	owner.cmode_music = 'sound/music/combat_starsugar.ogg'


/datum/status_effect/buff/starsugar/on_remove()
	REMOVE_TRAIT(owner, TRAIT_DODGEEXPERT, id)
	REMOVE_TRAIT(owner, TRAIT_DARKVISION, id)
	owner.remove_stress(/datum/stressevent/starsugar)
	owner.cmode_music = originalcmode
	. = ..()

/datum/status_effect/buff/weed
	id = "weed"
	alert_type = /atom/movable/screen/alert/status_effect/buff/weed
	effectedstats = list(STATKEY_INT = 2,STATKEY_SPD = -2,STATKEY_LCK = 2)
	duration = 10 SECONDS
	examine_text = "They're high as a kite! They seem mellow and red-eyed, lost in slow thought."

/datum/status_effect/buff/weed/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/weed)
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/canopy) in owner.client.screen
			PM.backdrop(owner)

/datum/status_effect/buff/weed/on_remove()
	if(owner?.client)
		if(owner.client.screen && owner.client.screen.len)
			var/atom/movable/screen/plane_master/game_world/PM = locate(/atom/movable/screen/plane_master/game_world) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_fov_hidden) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/game_world_above) in owner.client.screen
			PM.backdrop(owner)
			PM = locate(/atom/movable/screen/plane_master/canopy) in owner.client.screen
			PM.backdrop(owner)

	. = ..()

/atom/movable/screen/alert/status_effect/buff/weed
	name = "Dazed"
	desc = ""
	icon_state = "weed"

/datum/status_effect/buff/vitae
	id = "druqks"
	alert_type = /atom/movable/screen/alert/status_effect/buff/vitae
	effectedstats = list(STATKEY_LCK = 2)
	duration = 1 MINUTES

/datum/status_effect/buff/vitae/on_apply()
	. = ..()
	owner.add_stress(/datum/stressevent/high)
	SEND_SIGNAL(owner, COMSIG_LUX_TASTED)

/datum/status_effect/buff/vitae/on_remove()
	owner.remove_stress(/datum/stressevent/high)

	. = ..()

/datum/status_effect/buff/abyss //for smokes
	id = "abyss"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_SPD = -1, STATKEY_PER = 1)
	duration = 30 SECONDS
	examine_text = "They're high as a kite! They seem paranoid, staring at things that aren't there."

/datum/status_effect/buff/abyss/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_PSYCHOSIS, id)

/datum/status_effect/buff/abyss/on_remove()
	REMOVE_TRAIT(owner, TRAIT_PSYCHOSIS, id)
	. = ..()

/datum/status_effect/buff/fermented_crab
	id = "fermented_crab"
	alert_type = /atom/movable/screen/alert/status_effect/buff/fermented_crab
	effectedstats = list(STATKEY_WIL = 2, STATKEY_CON = -2)
	duration = 5 MINUTES
	/// TRUE if the user had TRAIT_LIMPDICK and we have to reapply if after the trait expires
	var/had_limpdick = FALSE
	/// TRUE if the user had disfunctional pintle and we have to make it disfunctional again on trait expiration
	var/had_disfunctional_pintle = FALSE

/datum/status_effect/buff/fermented_crab/on_apply()
	. = ..()
	if(HAS_TRAIT(owner, TRAIT_LIMPDICK))
		REMOVE_TRAIT(owner, TRAIT_LIMPDICK, TRAIT_GENERIC)
		had_limpdick = TRUE

	var/obj/item/organ/penis/pintle = owner.getorganslot(ORGAN_SLOT_PENIS)
	if(!pintle.functional)
		pintle.functional = TRUE
		had_disfunctional_pintle = TRUE

	var/datum/component/arousal/arousal_comp = owner?.GetComponent(/datum/component/arousal)
	if(arousal_comp)
		arousal_comp.set_charge(SEX_MAX_CHARGE)	// Fully restore charge

/datum/status_effect/buff/fermented_crab/on_remove()
	. = ..()
	if(had_limpdick)
		ADD_TRAIT(owner, TRAIT_LIMPDICK, TRAIT_GENERIC)
	if(had_disfunctional_pintle)
		var/obj/item/organ/penis/pintle = owner.getorganslot(ORGAN_SLOT_PENIS)
		pintle.functional = FALSE

/atom/movable/screen/alert/status_effect/buff/fermented_crab
	name = "INVIGORATED"
	desc = "Fermented crab tasted like shit. But I'm full of vigor now!"

/atom/movable/screen/alert/status_effect/buff/vitae
	name = "Invigorated"
	desc = "I have supped on the finest of delicacies: life!"

// Featherfall, Darkvision, Longstrider status effects moved to augmentation_status_effects.dm


/atom/movable/screen/alert/status_effect/buff/guardbuffone
	name = "Vigilant Guardsman"
	desc = "My home. I watch vigilantly and respond swiftly."
	icon_state = "guardsman"

/atom/movable/screen/alert/status_effect/buff/innkeeperbuff
	name = "Vigilant Tavernkeep"
	desc = "My home. I watch vigilantly and respond swiftly."
	icon_state = "drunk"

/atom/movable/screen/alert/status_effect/buff/knightbuff
	name = "Sworn Defender"
	desc = "I've sworn an oath to defend this castle. My resolve will not waver."
	icon_state = "guardsman"

/atom/movable/screen/alert/status_effect/buff/wardenbuff
	name = "Woodsman"
	desc = "I've trekked these woods for some time now. I find traversal easier here."
	icon_state = "guardsman"

/atom/movable/screen/alert/status_effect/buff/anthraxbuff
	name = "Apex Predator"
	desc = "These are my hunting grounds. My prey won't escape me."
	icon_state = "buff"

/datum/status_effect/buff/wardenbuff
	id = "wardenbuff"
	alert_type = /atom/movable/screen/alert/status_effect/buff/wardenbuff
	effectedstats = list(STATKEY_PER = 2, STATKEY_WIL = 1, STATKEY_SPD = 1)

/datum/status_effect/buff/innkeeperbuff
	id = "innkeeperbuff"
	alert_type = /atom/movable/screen/alert/status_effect/buff/innkeeperbuff
	effectedstats = list(STATKEY_CON = 1, STATKEY_WIL = 1, STATKEY_SPD = 1, STATKEY_STR = 3)

/datum/status_effect/buff/innkeeperbuff/process()

	.=..()
	var/area/rogue/our_area = get_area(owner)
	if(!(our_area.tavern_area))
		owner.remove_status_effect(/datum/status_effect/buff/innkeeperbuff)

/datum/status_effect/buff/guardbuffone
	id = "guardbuffone"
	alert_type = /atom/movable/screen/alert/status_effect/buff/guardbuffone
	effectedstats = list(STATKEY_CON = 1,STATKEY_WIL = 1, STATKEY_SPD = 1)

/datum/status_effect/buff/anthraxbuff
	id = "anthraxbuff"
	alert_type = /atom/movable/screen/alert/status_effect/buff/anthraxbuff
	effectedstats = list(STATKEY_SPD = 3,STATKEY_PER = 1)

/datum/status_effect/buff/guardbuffone/process()

	.=..()
	var/area/rogue/our_area = get_area(owner)
	if(!(our_area.town_area))
		owner.remove_status_effect(/datum/status_effect/buff/guardbuffone)

/datum/status_effect/buff/anthraxbuff/process()

	.=..()
	var/area/rogue/our_area = get_area(owner)
	if(!(our_area.drow_area))
		owner.remove_status_effect(/datum/status_effect/buff/anthraxbuff)

/datum/status_effect/buff/wardenbuff/process()

	.=..()
	var/area/rogue/our_area = get_area(owner)
	if(!(our_area.warden_area))
		owner.remove_status_effect(/datum/status_effect/buff/wardenbuff)

// Lesser Miracle effect
/atom/movable/screen/alert/status_effect/buff/healing
	name = "Healing Miracle"
	desc = "Divine intervention relieves me of my ailments."
	icon_state = "lesser_heal"

#define MIRACLE_HEALING_FILTER "miracle_heal_glow"

/datum/status_effect/buff/healing
	id = "healing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = 10 SECONDS
	examine_text = "SUBJECTPRONOUN is bathed in a restorative aura!"
	var/healing_on_tick = 1
	var/outline_colour = "#c42424"
	var/tech_healing_modifier = 1
	var/block_combat_mode = FALSE

/datum/status_effect/buff/healing/on_creation(mob/living/new_owner, new_healing_on_tick, is_inhumen = FALSE)
	if(!isnull(new_healing_on_tick))
		healing_on_tick = new_healing_on_tick
	tech_healing_modifier = SSchimeric_tech.get_healing_multiplier()
	if(is_inhumen)
		// The penalty/benefit of healing tech is halved for inhumen followers
		tech_healing_modifier = 1 + ((tech_healing_modifier - 1) * 0.5)
	healing_on_tick *= tech_healing_modifier
	return ..()

/datum/status_effect/buff/healing/on_apply()
	SEND_SIGNAL(owner, COMSIG_LIVING_MIRACLE_HEAL_APPLY, healing_on_tick, src)
	var/filter = owner.get_filter(MIRACLE_HEALING_FILTER)
	if (!filter)
		owner.add_filter(MIRACLE_HEALING_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/healing/tick()
	if(block_combat_mode && owner.cmode)
		return
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#FF0000"
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume+healing_on_tick, BLOOD_VOLUME_NORMAL)
	var/list/wCount = owner.get_wounds()
	if(length(wCount))
		owner.heal_wounds(healing_on_tick)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)
// Lesser miracle effect end

#define REWIND_AURA "originhealing"

/datum/status_effect/buff/originhealing // not affected by the heartbeast, since this is not really "healing", you're restoring someone in time. It will also only heal one limb at a time, to differ from other heals that are more uniform.
	id = "originhealing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = 10 SECONDS
	examine_text = "<font color='#ffae00'>SUBJECTPRONOUN is slowly being rewound in time!</font>"
	var/healing_on_tick = 3
	var/outline_colour = "#ffc558"

/datum/status_effect/buff/originhealing/on_creation(mob/living/new_owner, new_healing_on_tick)
	if(!isnull(new_healing_on_tick))
		healing_on_tick = new_healing_on_tick
	return ..()

/datum/status_effect/buff/originhealing/on_apply()
	var/filter = owner.get_filter(REWIND_AURA)
	if (!filter)
		owner.add_filter(REWIND_AURA, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/originhealing/on_remove()
	. = ..()
	owner.remove_filter(REWIND_AURA)

/datum/status_effect/buff/originhealing/tick()
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/psyheal_rogue(get_turf(owner))
	H.color = "#ffda95"

	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume + (BLOOD_VOLUME_NORMAL * 0.02), BLOOD_VOLUME_NORMAL)

	// Rewind the most damaged limb.
	if(ishuman(owner))
		var/mob/living/carbon/human/HM = owner
		var/obj/item/bodypart/most_damaged
		for(var/obj/item/bodypart/BP in HM.bodyparts)
			if(QDELETED(BP))
				continue
			if(!most_damaged || (BP.brute_dam + BP.burn_dam) > (most_damaged.brute_dam + most_damaged.burn_dam))
				most_damaged = BP

		if(most_damaged)
			var/total_damage = most_damaged.brute_dam + most_damaged.burn_dam
			if(total_damage > 0)
				var/brute_heal = healing_on_tick
				var/burn_heal = healing_on_tick
				// Additional 8% rewind of current limb damage.
				brute_heal += most_damaged.brute_dam * 0.08
				burn_heal += most_damaged.burn_dam * 0.08
				most_damaged.heal_damage(brute_heal, burn_heal)
				HM.update_damage_overlays()

	var/list/wCount = owner.get_wounds()

	if(length(wCount))
		owner.heal_wounds(healing_on_tick * 2)
		owner.update_damage_overlays()

	owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)

	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

	owner.stamina_add(-6)
	owner.energy_add(9)

#undef REWIND_AURA

/datum/status_effect/buff/healing/soap
	block_combat_mode = TRUE
	healing_on_tick = 5 // quarter strength, sorry! it's soap, what'd you expect

/atom/movable/screen/alert/status_effect/buff/healing/campfire
	name = "Camp Rest"
	desc = "The warmth of a fire and a bed soothes my ails."
	icon_state = "campfire"

/atom/movable/screen/alert/status_effect/buff/campfire_stamina
	name = "Warming Respite"
	desc = "A break by the fire restores some of my energy."
	icon_state = "campfire"

#define CAMPFIRE_BASE_FILTER "campfire_stamina"

/datum/status_effect/buff/campfire_stamina
	id = "stamina_campfire"
	alert_type = /atom/movable/screen/alert/status_effect/buff/campfire_stamina
	duration = 5 SECONDS
	examine_text = "SUBJECTPRONOUN is enjoying a brief respite."
	var/healing_on_tick = 5
	var/outline_colour = "#7e6a3e"
	var/tech_healing_modifier = 1

/datum/status_effect/buff/campfire_stamina/on_apply()
	var/filter = owner.get_filter(CAMPFIRE_BASE_FILTER)
	if (!filter)
		owner.add_filter(CAMPFIRE_BASE_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/campfire_stamina/tick()
	if(HAS_TRAIT(owner, TRAIT_NOREGEN) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(owner.is_in_combat())
		return
	owner.energy_add(healing_on_tick * 2)

/datum/status_effect/buff/campfire_stamina/on_remove()
	owner.remove_filter(CAMPFIRE_BASE_FILTER)

/datum/status_effect/buff/campfire
	id = "healing_campfire"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing/campfire
	examine_text = null
	var/healing_on_tick = 2
	duration = 6 SECONDS

/datum/status_effect/buff/campfire/tick()
	if(owner.is_in_combat())
		return
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue/campfire(get_turf(owner))
	H.color = "#c7aa5c"
	var/bleeding = owner.bleed_rate > 1 ? TRUE : FALSE
	var/wound_heal = bleeding ? 1 : healing_on_tick
	if(owner.blood_volume < BLOOD_VOLUME_OKAY && !bleeding)
		owner.blood_volume = min(owner.blood_volume+healing_on_tick, BLOOD_VOLUME_OKAY)
	var/list/wCount = owner.get_wounds()
	if(length(wCount))
		owner.heal_wounds(wound_heal, list(/datum/wound/slash, /datum/wound/puncture, /datum/wound/bite, /datum/wound/bruise, /datum/wound/dynamic, /datum/wound/dislocation), excluded_types = list(/datum/wound/slash/incision))
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	if(!bleeding)
		owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

#undef CAMPFIRE_BASE_FILTER


#define BLOODHEAL_DUR_SCALE_PER_LEVEL 3 SECONDS
#define BLOODHEAL_RESTORE_DEFAULT 5
#define BLOODHEAL_RESTORE_SCALE_PER_LEVEL 2
#define BLOODHEAL_DUR_DEFAULT 10 SECONDS
// Bloodheal miracle effect
/atom/movable/screen/alert/status_effect/buff/bloodheal
	name = "Blood Miracle"
	desc = "Divine intervention is infusing me with lyfe's blood."
	icon_state = "bloodheal"

#define MIRACLE_BLOODHEAL_FILTER "miracle_bloodheal_glow"

/datum/status_effect/buff/bloodheal
	id = "bloodheal"
	alert_type = /atom/movable/screen/alert/status_effect/buff/bloodheal
	duration = BLOODHEAL_DUR_DEFAULT
	examine_text = "SUBJECTPRONOUN is bathed in a thick, pungent aura of iron!"
	var/healing_on_tick = BLOODHEAL_RESTORE_DEFAULT
	var/skill_level
	var/outline_colour = "#c42424"

/datum/status_effect/buff/bloodheal/on_creation(mob/living/new_owner, associated_skill)
	healing_on_tick = BLOODHEAL_RESTORE_DEFAULT + ((associated_skill > SKILL_LEVEL_NOVICE) ? (BLOODHEAL_RESTORE_SCALE_PER_LEVEL * associated_skill) : 0)
	skill_level = associated_skill
	duration = BLOODHEAL_DUR_DEFAULT + ((associated_skill > SKILL_LEVEL_NOVICE) ? (BLOODHEAL_DUR_SCALE_PER_LEVEL * associated_skill) : 0)
	return ..()

/datum/status_effect/buff/bloodheal/on_apply()
	var/filter = owner.get_filter(MIRACLE_BLOODHEAL_FILTER)
	if (!filter)
		owner.add_filter(MIRACLE_BLOODHEAL_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/bloodheal/on_remove()
	. = ..()
	owner.remove_filter(MIRACLE_BLOODHEAL_FILTER)

/datum/status_effect/buff/bloodheal/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_blood(get_turf(owner))
	H.color = "#FF0000"
	if(skill_level >= SKILL_LEVEL_JOURNEYMAN)
		if(owner.blood_volume < BLOOD_VOLUME_SURVIVE)
			owner.blood_volume = BLOOD_VOLUME_SURVIVE
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume + healing_on_tick, BLOOD_VOLUME_NORMAL)

#undef BLOODHEAL_DUR_SCALE_PER_LEVEL
#undef BLOODHEAL_RESTORE_DEFAULT
#undef BLOODHEAL_RESTORE_SCALE_PER_LEVEL
#undef BLOODHEAL_DUR_DEFAULT
// Bloodheal miracle effect end

// Necra's Vow healing effect
/datum/status_effect/buff/healing/necras_vow
	id = "healing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = -1
	healing_on_tick = 3
	outline_colour = "#bbbbbb"

/datum/status_effect/buff/healing/necras_vow/on_apply()
	healing_on_tick = max(owner.get_skill_level(/datum/skill/magic/holy), 3)
	return TRUE

/datum/status_effect/buff/healing/necras_vow/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#a5a5a5"
	var/list/wCount = owner.get_wounds()
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume + (healing_on_tick + 10), BLOOD_VOLUME_NORMAL)
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick, list(/datum/wound/slash, /datum/wound/puncture, /datum/wound/bite, /datum/wound/bruise, /datum/wound/dynamic))
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

/atom/movable/screen/alert/status_effect/buff/psyhealing
	name = "Enduring"
	desc = "I am awash with sentimentality."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/psyvived
	name = "Absolved"
	desc = "I feel a strange sense of peace."
	icon_state = "buff"

#define PSYDON_HEALING_FILTER "psydon_heal_glow"
#define PSYDON_REVIVED_FILTER "psydon_revival_glow"

/datum/status_effect/buff/psyhealing
	id = "psyhealing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/psyhealing
	duration = 15 SECONDS
	examine_text = "SUBJECTPRONOUN stirs with a sense of ENDURING!"
	var/healing_on_tick = 1
	var/outline_colour = "#d3d3d3"

/datum/status_effect/buff/psyhealing/on_creation(mob/living/new_owner, new_healing_on_tick)
	healing_on_tick = new_healing_on_tick
	return ..()

/datum/status_effect/buff/psyhealing/on_apply()
	SEND_SIGNAL(owner, COMSIG_LIVING_MIRACLE_HEAL_APPLY, healing_on_tick, src)
	var/filter = owner.get_filter(PSYDON_HEALING_FILTER)
	if (!filter)
		owner.add_filter(PSYDON_HEALING_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/psyhealing/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	var/heal = healing_on_tick
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		heal /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/psyheal_rogue(get_turf(owner))
	H.color = "#d3d3d3"
	owner.adjustOxyLoss(-heal * 2.25, 0)
	var/list/wCount = owner.get_wounds()
	if(!wCount.len)
		return
	for(var/datum/wound/wound as anything in wCount)
		if(wound.woundpain)
			wound.woundpain = max(0, wound.woundpain - heal)
	owner.heal_wounds(heal * 2.25, maxsev = WOUND_SEVERITY_MODERATE)
	owner.update_damage_overlays()

/datum/status_effect/buff/psyvived
	id = "psyvived"
	alert_type = /atom/movable/screen/alert/status_effect/buff/psyvived
	duration = 30 SECONDS
	examine_text = "SUBJECTPRONOUN moves with an air of ABSOLUTION!"
	var/outline_colour = "#aa1717"

/datum/status_effect/buff/psyvived/on_creation(mob/living/new_owner)
	return ..()

/datum/status_effect/buff/psyvived/on_apply()
	var/filter = owner.get_filter(PSYDON_REVIVED_FILTER)
	if (!filter)
		owner.add_filter(PSYDON_REVIVED_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/psyvived/tick()
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/psyheal_rogue(get_turf(owner))
	H.color = "#aa1717"

////////////////////////////////////////////////////////////////////////////////////////////

#define ROCKEATER_AURA "rockeater_aura"

/atom/movable/screen/alert/status_effect/buff/oremuncher
	name = "Processing: Ore"
	desc = "I am currently processing complex minerals, regenerating my shell's integrity."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/ingotmuncher
	name = "Processing: Refined"
	desc = "I am currently processing refined minerals, greatly regenerating my shell's integrity."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/gemmuncher
	name = "Processing: Gem"
	desc = "I am currently processing an arcyne conduit, efficiently regenerating my shell's integrity and reinvigorating my core."
	icon_state = "buff"

//////////////////////////////////////////////////////////////////////////////////////////

/datum/status_effect/buff/oremuncher // heals like old rockmunch
	id = "oremuncher"
	duration = 10 SECONDS
	var/healing_on_tick = 4
	alert_type = /atom/movable/screen/alert/status_effect/buff/oremuncher

/datum/status_effect/buff/oremuncher/on_creation(mob/living/new_owner, new_healing_on_tick)
	healing_on_tick = new_healing_on_tick
	return ..()

/datum/status_effect/buff/oremuncher/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || !HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#ceb8a3"
	var/list/wCount = owner.get_wounds()
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(0.15*-healing_on_tick, 0)
	owner.adjustFireLoss(0.15*-healing_on_tick, 0)
	owner.adjustOxyLoss(0.15*-healing_on_tick, 0)
	owner.adjustToxLoss(0.15*-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, 0.15*-healing_on_tick)
	owner.adjustCloneLoss(0.15*-healing_on_tick, 0)

//////////////////////////////////////////////////////////////////////////////////////////

/datum/status_effect/buff/ingotmuncher // better than ore, worse than gem
	id = "ingotmuncher"
	duration = 10 SECONDS
	var/healing_on_tick = 4
	var/outline_colour = "#ffffff"
	alert_type = /atom/movable/screen/alert/status_effect/buff/ingotmuncher

/datum/status_effect/buff/ingotmuncher/on_creation(mob/living/new_owner, new_healing_on_tick)
	healing_on_tick = new_healing_on_tick + 4
	return ..()

/datum/status_effect/buff/ingotmuncher/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || !HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = "#ffffff"
	var/list/wCount = owner.get_wounds()
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(0.2*-healing_on_tick, 0)
	owner.adjustFireLoss(0.2*-healing_on_tick, 0)
	owner.adjustOxyLoss(0.2*-healing_on_tick, 0)
	owner.adjustToxLoss(0.2*-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, 0.15*-healing_on_tick)
	owner.adjustCloneLoss(0.2*-healing_on_tick, 0)

/datum/status_effect/buff/ingotmuncher/on_apply()
	var/filter = owner.get_filter(ROCKEATER_AURA)
	if (!filter)
		owner.add_filter(ROCKEATER_AURA, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/ingotmuncher/on_remove()
	. = ..()
	owner.remove_filter(ROCKEATER_AURA)

//////////////////////////////////////////////////////////////////////////////////////////

/datum/status_effect/buff/gemmuncher // heals all super well, also gives stamina back
	id = "gemmuncher"
	duration = 10 SECONDS
	var/healing_on_tick = 4
	var/outline_colour = "#fff56d"
	alert_type = /atom/movable/screen/alert/status_effect/buff/gemmuncher

/datum/status_effect/buff/gemmuncher/on_creation(mob/living/new_owner, new_healing_on_tick)
	healing_on_tick = new_healing_on_tick
	return ..()

/datum/status_effect/buff/gemmuncher/tick()
	if(HAS_TRAIT(owner, TRAIT_NOHEAL) || !HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	if(HAS_TRAIT(owner, TRAIT_HALFHEAL))
		healing_on_tick /= 2
	var/randomcolor = pick("#ff0000","#ffee00","#09ff00","#00f7ff","#0004ff","#ae00ff","#ff00dd")
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = randomcolor
	var/list/wCount = owner.get_wounds()
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(0.4*-healing_on_tick, 0)
	owner.adjustFireLoss(0.4*-healing_on_tick, 0)
	owner.adjustOxyLoss(0.4*-healing_on_tick, 0)
	owner.adjustToxLoss(0.4*-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, 0.15*-healing_on_tick)
	owner.adjustCloneLoss(0.4*-healing_on_tick, 0)
	owner.energy_add(50)
	owner.stamina_add(-10)

/datum/status_effect/buff/gemmuncher/on_apply()
	var/filter = owner.get_filter(ROCKEATER_AURA)
	if (!filter)
		owner.add_filter(ROCKEATER_AURA, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))
	return TRUE

/datum/status_effect/buff/gemmuncher/on_remove()
	. = ..()
	owner.remove_filter(ROCKEATER_AURA)

#undef ROCKEATER_AURA

///////////////////////////////////////////////////////////////////////////////////////////////////

/datum/status_effect/buff/healing/on_remove()
	owner.remove_filter(MIRACLE_HEALING_FILTER)
	owner.update_damage_hud()

/datum/status_effect/buff/psyhealing/on_remove()
	owner.remove_filter(PSYDON_HEALING_FILTER)
	owner.update_damage_hud()

/datum/status_effect/buff/psyvived/on_remove()
	owner.remove_filter(PSYDON_REVIVED_FILTER)
	owner.update_damage_hud()

/atom/movable/screen/alert/status_effect/buff/fortify
	name = "Fortifying Miracle"
	desc = "Divine intervention bolsters me and aids my recovery."
	icon_state = "fortify"

/atom/movable/screen/alert/status_effect/debuff/diminish
	name = "Diminished"
	desc = "Origin magick has diminished my instincts - my movements feel sluggish and predictable, and my body feels weakened."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/stasis
	name = "Reversion"
	desc = "A part of me has been left behind - I will revert soon."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/censerbuff
	name = "Syon's Blessings"
	desc = "I have been anointed in His comet's radiance; let no evil befall me!"
	icon_state = "censerbuff"

/datum/status_effect/buff/fortify //Increases all healing while it lasts.
	id = "fortify"
	alert_type = /atom/movable/screen/alert/status_effect/buff/fortify
	duration = 1 MINUTES

/datum/status_effect/buff/censerbuff
	id = "censer"
	alert_type = /atom/movable/screen/alert/status_effect/buff/censerbuff
	duration = 15 MINUTES
	effectedstats = list(STATKEY_WIL = 1, STATKEY_CON = 1, STATKEY_LCK = 1)

#define DIMINISH_FILTER "diminish_glow"
/datum/status_effect/debuff/diminish
	var/outline_colour = "#8b2fc9"
	id = "diminish"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/diminish
	duration = 1 MINUTES
	effectedstats = list(STATKEY_STR = -2, STATKEY_CON = -2, STATKEY_PER = -3)

/datum/status_effect/debuff/diminish/on_apply()
	. = ..()
	if(!.)
		return
	var/filter = owner.get_filter(DIMINISH_FILTER)
	if(!filter)
		owner.add_filter(DIMINISH_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 50, "size" = 1))

/datum/status_effect/debuff/diminish/on_remove()
	. = ..()
	owner.remove_filter(DIMINISH_FILTER)
#undef DIMINISH_FILTER

/datum/status_effect/buff/reversion
	id = "stasis"
	alert_type = /atom/movable/screen/alert/status_effect/buff/stasis
	duration = 25 SECONDS

#define CRANKBOX_FILTER "crankboxbuff_glow"
/atom/movable/screen/alert/status_effect/buff/churnerprotection
	name = "Antimagicka"
	desc = "The crankbox's harmonized wails render me immune to all magicka!"
	icon_state = "crankbox_psy"

/atom/movable/screen/alert/status_effect/buff/churnernegative
	name = "Nullmagicka"
	desc = "That infernal contraption is sapping my very arcyne essence!"
	icon_state = "crankbox_debuff"

/datum/status_effect/buff/churnerprotection
	var/outline_colour = "#fad55a"
	id = "soulchurnerprotection"
	alert_type = /atom/movable/screen/alert/status_effect/buff/churnerprotection
	duration = 20 SECONDS

/datum/status_effect/buff/churnerprotection/on_apply()
	. = ..()
	var/filter = owner.get_filter(CRANKBOX_FILTER)
	if (!filter)
		owner.add_filter(CRANKBOX_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))
	to_chat(owner, span_warning("I feel the wailing box distorting magicks around me!"))
	ADD_TRAIT(owner, TRAIT_ANTIMAGIC, MAGIC_TRAIT)

/datum/status_effect/buff/churnerprotection/on_remove()
	. = ..()
	to_chat(owner, span_warning("The wailing box's protection fades.."))
	owner.remove_filter(CRANKBOX_FILTER)
	REMOVE_TRAIT(owner, TRAIT_ANTIMAGIC, MAGIC_TRAIT)

#undef CRANKBOX_FILTER
#undef MIRACLE_HEALING_FILTER

/datum/status_effect/buff/churnernegative
	id = "soulchurnernegative"
	alert_type = /atom/movable/screen/alert/status_effect/buff/churnernegative
	duration = 23 SECONDS

/datum/status_effect/buff/churnernegative/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_SPELLCOCKBLOCK, MAGIC_TRAIT)
	ADD_TRAIT(owner, TRAIT_ANTIMAGIC, MAGIC_TRAIT)
	to_chat(owner, span_warning("My arcyne connections are no more! Something is disrupting the leyline's flow!"))
	owner.visible_message("[owner]'s magicka is suddenly sapped away!")

/datum/status_effect/buff/churnernegative/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_SPELLCOCKBLOCK, MAGIC_TRAIT)
	REMOVE_TRAIT(owner, TRAIT_ANTIMAGIC, MAGIC_TRAIT)
	to_chat(owner, span_warning("The leyline's flow has been restored, and I can feel my fingertips buzzing with restored magicka.."))
	owner.visible_message("[owner]'s magicka gradually flares back up..")

#define BLESSINGOFSUN_FILTER "sun_glow"
/atom/movable/screen/alert/status_effect/buff/guidinglight
	name = "Guiding Light"
	desc = "Astrata's gaze follows me, lighting the path!"
	icon_state = "stressvg"

/datum/status_effect/buff/guidinglight // Hey did u follow us from ritualcircles? Cool, okay this stuff is pretty simple yeah? Most ritual circles use some sort of status effects to get their effects ez.
	id = "guidinglight"
	alert_type = /atom/movable/screen/alert/status_effect/buff/guidinglight
	duration = 20 MINUTES
	status_type = STATUS_EFFECT_REFRESH
	effectedstats = list(STATKEY_PER = 2) // This is for basic stat effects, I would consider these a 'little topping' and not what you should rlly aim for for rituals. Ideally we have cool flavor boons, rather than combat stims.
	examine_text = "SUBJECTPRONOUN walks with Her Light!"
	var/list/mobs_affected
	var/obj/effect/dummy/lighting_obj/moblight/mob_light_obj
	var/outline_colour = "#ffffff"

/datum/status_effect/buff/guidinglight/on_apply()
	. = ..()
	if (!.)
		return
	to_chat(owner, span_notice("Light blossoms into being around me!"))
	var/filter = owner.get_filter(BLESSINGOFSUN_FILTER)
	if (!filter)
		owner.add_filter(BLESSINGOFSUN_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 1))

	if(!mob_light_obj || QDELETED(mob_light_obj))
		mob_light_obj = owner.mob_light("#fdfbd3", 7, 7)
	else
		mob_light_obj.set_light(7, null, 7, l_color = "#fdfbd3")

	return TRUE

/atom/movable/screen/alert/status_effect/buff/guidinglight/undivided
	desc = "I am the light in eternal darkness!"
	icon_state = "guiding_light_undivided"

/datum/status_effect/buff/guidinglight/undivided
	id = "guidinglight"//Admitedly don't want this to stack with Astrata's one because that would result in a flashbang.
	alert_type = /atom/movable/screen/alert/status_effect/buff/guidinglight/undivided
	duration = 3 MINUTES
	status_type = STATUS_EFFECT_REFRESH
	effectedstats = list(STATKEY_LCK = 1)
	examine_text = "SUBJECTPRONOUN carries Their Light!"

/datum/status_effect/buff/guidinglight/on_remove()
	. = ..()
	playsound(owner, 'sound/items/firesnuff.ogg', 75, FALSE)
	to_chat(owner, span_notice("The miraculous light surrounding me has fled..."))
	owner.remove_filter(BLESSINGOFSUN_FILTER)
	QDEL_NULL(mob_light_obj)

#undef BLESSINGOFSUN_FILTER
/datum/status_effect/buff/moonlightdance
	id = "Moonsight"
	alert_type = /atom/movable/screen/alert/status_effect/buff/moonlightdance
	effectedstats = list(STATKEY_INT = 2)
	duration = 20 MINUTES

/atom/movable/screen/alert/status_effect/buff/moonlightdance
	name = "Moonlight Dance"
	desc = "Noc's stony touch lays upon my mind, bringing me wisdom."


/datum/status_effect/buff/moonlightdance/on_apply()
	. = ..()
	to_chat(owner, span_warning("I see through the Moonlight. Silvery threads dance in my vision."))
	ADD_TRAIT(owner, TRAIT_DARKVISION, MAGIC_TRAIT)


/datum/status_effect/buff/moonlightdance/on_remove()
	. = ..()
	to_chat(owner, span_warning("Noc's silver leaves my eyes."))
	REMOVE_TRAIT(owner, TRAIT_DARKVISION, MAGIC_TRAIT)


/datum/status_effect/buff/knowledgerituos
	id = "knowledgerituos"
	alert_type = /atom/movable/screen/alert/status_effect/buff/knowledgerituos
	duration = 20 MINUTES
	effectedstats = list(STATKEY_INT = 1)

/atom/movable/screen/alert/status_effect/buff/knowledgerituos
	name = "Insightful Chant"
	desc = "Zizo's mandate and her absolute truth reshapes my mynd, bringing me clarity from ignorance."
	icon_state = "rituos_exchange"

/datum/status_effect/buff/knowledgerituos/on_apply()
	. = ..()
	if(HAS_TRAIT(owner, TRAIT_NOMOOD))
		to_chat(owner, span_warning("I see through Zizo's vision. No truth can hide from me."))
	else
		to_chat(owner, span_warning("I see through Zizo's vision. No truth can hide from me; I feel a strange hollowness in my chest as my emotions fade away."))
	//Now we add traits after our flavor check.
	ADD_TRAIT(owner, TRAIT_NITEVISION, MAGIC_TRAIT) //better night vision than Noc... but...
	ADD_TRAIT(owner, TRAIT_NOMOOD, MAGIC_TRAIT)


/datum/status_effect/buff/knowledgerituos/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_NITEVISION, MAGIC_TRAIT)
	REMOVE_TRAIT(owner, TRAIT_NOMOOD, MAGIC_TRAIT)
	//we now check for our removal message.
	if(HAS_TRAIT(owner, TRAIT_NOMOOD))
		to_chat(owner, span_warning("Zizo's vision leaves my mynd, the pain from the light recedes."))
	else
		to_chat(owner, span_warning("Zizo's vision leaves my mynd, the pain from the light recedes and I feel that vibrant feeling of emotion again."))


/datum/status_effect/buff/utilityrituos
	id = "utilityrituos"
	alert_type = /atom/movable/screen/alert/status_effect/buff/utilityrituos
	effectedstats = list(STATKEY_WIL = 1) //Bare minimal needed to labor slightly easier.
	duration = 20 MINUTES

/atom/movable/screen/alert/status_effect/buff/utilityrituos
	name = "Progressive Trance"
	desc = "Zizo's mandate and her absolute truth reshapes my mynd, I learn unnaturally fast and my hands work wyrdly fast."
	icon_state = "rituos_exchange"


/datum/status_effect/buff/utilityrituos/on_apply()
	. = ..()
	to_chat(owner, span_warning("My mynd and talent bends to Zizo's will, I learn unnaturally fast."))
	ADD_TRAIT(owner, TRAIT_JACKOFALLTRADES, MAGIC_TRAIT)


/datum/status_effect/buff/utilityrituos/on_remove()
	. = ..()
	to_chat(owner, span_warning("Zizo's will loosens upon my mynd and everything slows back to normal."))
	REMOVE_TRAIT(owner, TRAIT_JACKOFALLTRADES, MAGIC_TRAIT)


/atom/movable/screen/alert/status_effect/buff/flylordstriage
	name = "Flylord's Triage"
	desc = "Pestra's servants crawl through my pores and wounds!"
	icon_state = "buff"

/datum/status_effect/buff/flylordstriage
	id = "healing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/healing
	duration = 20 SECONDS
	var/healing_on_tick = 40

/datum/status_effect/buff/flylordstriage/tick()
	playsound(owner, 'sound/misc/fliesloop.ogg', 100, FALSE, -1)
	owner.flash_fullscreen("redflash3")
	owner.emote("agony")
	new /obj/effect/temp_visual/flies(get_turf(owner))
	var/list/wCount = owner.get_wounds()
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume+100, BLOOD_VOLUME_NORMAL)
	if(wCount.len > 0)
		owner.heal_wounds(healing_on_tick)
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

/obj/effect/temp_visual/flies
	name = "Flylord's Triage"
	duration = 15
	plane = GAME_PLANE_UPPER
	layer = ABOVE_ALL_MOB_LAYER
	icon = 'icons/roguetown/mob/rotten.dmi'
	icon_state = "rotten"


/datum/status_effect/buff/flylordstriage/on_remove()
	to_chat(owner,span_userdanger("It's finally over..."))



/atom/movable/screen/alert/status_effect/buff/undermaidenbargain
	name = "Undermaiden's Bargain"
	desc = "A horrible deal was struck in my name..."
	icon_state = "buff"

/datum/status_effect/buff/undermaidenbargain
	id = "undermaidenbargain"
	alert_type = /atom/movable/screen/alert/status_effect/buff/undermaidenbargain
	duration = 20 MINUTES

/datum/status_effect/buff/undermaidenbargain/on_apply()
	. = ..()
	to_chat(owner, span_danger("You feel as though some horrible deal has been prepared in your name. May you never see it fulfilled..."))
	playsound(owner, 'sound/misc/bell.ogg', 100, FALSE, -1)
	ADD_TRAIT(owner, TRAIT_DEATHBARGAIN, id)

/datum/status_effect/buff/undermaidenbargain/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_DEATHBARGAIN, id)


/datum/status_effect/buff/undermaidenbargainheal/on_apply()
	. = ..()
	owner.remove_status_effect(/datum/status_effect/buff/undermaidenbargain)
	to_chat(owner, span_warning("You feel the deal struck in your name is being fulfilled..."))
	playsound(owner, 'sound/misc/deadbell.ogg', 100, FALSE, -1)
	ADD_TRAIT(owner, TRAIT_NODEATH, id)
	var/dirgeline = rand(1,6)
	spawn(15)
		switch(dirgeline)
			if(1)
				to_chat(owner, span_cultsmall("She watches the city skyline as her crimson pours into the drain."))
			if(2)
				to_chat(owner, span_cultsmall("He only wanted more for his family. He feels comfort on the pavement, the Watchman's blade having met its mark."))
			if(3)
				to_chat(owner, span_cultsmall("A sailor's leg is caught in naval rope. Their last thoughts are of home."))
			if(4)
				to_chat(owner, span_cultsmall("She sobbed over the Venardine's corpse. The Brigand's mace stemmed her tears."))
			if(5)
				to_chat(owner, span_cultsmall("A farm son chokes up his last. At his bedside, a sister and mother weep."))
			if(6)
				to_chat(owner, span_cultsmall("A woman begs at a Headstone. It is your fault."))

/datum/status_effect/buff/undermaidenbargainheal/on_remove()
	. = ..()
	to_chat(owner, span_warning("The Bargain struck in my name has been fulfilled... I am thrown from Necra's embrace, another in my place..."))
	playsound(owner, 'sound/misc/deadbell.ogg', 100, FALSE, -1)
	REMOVE_TRAIT(owner, TRAIT_NODEATH, id)

/datum/status_effect/buff/undermaidenbargainheal
	id = "undermaidenbargainheal"
	alert_type = /atom/movable/screen/alert/status_effect/buff/undermaidenbargainheal
	duration = 10 SECONDS
	var/healing_on_tick = 20

/datum/status_effect/buff/undermaidenbargainheal/tick()
	var/list/wCount = owner.get_wounds()
	if(owner.blood_volume < BLOOD_VOLUME_NORMAL)
		owner.blood_volume = min(owner.blood_volume+60, BLOOD_VOLUME_NORMAL)
	if(wCount.len > 0)
		owner.heal_wounds(100) // we're gonna try really hard to heal someone's arterials and also stabilize their blood, so they don't instantly bleed out again. Ideally they should be 'just' alive.
		owner.update_damage_overlays()
	owner.adjustBruteLoss(-healing_on_tick, 0)
	owner.adjustFireLoss(-healing_on_tick, 0)
	owner.adjustOxyLoss(-healing_on_tick, 0)
	owner.adjustToxLoss(-healing_on_tick, 0)
	owner.adjustOrganLoss(ORGAN_SLOT_BRAIN, -healing_on_tick)
	owner.adjustCloneLoss(-healing_on_tick, 0)

/atom/movable/screen/alert/status_effect/buff/undermaidenbargainheal
	name = "The Fulfillment"
	desc = "My bargain is being fulfilled..."
	icon_state = "buff"



/atom/movable/screen/alert/status_effect/buff/lesserwolf
	name = "Blessing of the Lesser Volf"
	desc = "I swell with the embuement of a predator..."
	icon_state = "buff"

/datum/status_effect/buff/lesserwolf
	id = "lesserwolf"
	alert_type = /atom/movable/screen/alert/status_effect/buff/lesserwolf
	duration = 20 MINUTES

/datum/status_effect/buff/lesserwolf/on_apply()
	. = ..()
	to_chat(owner, span_warning("I feel my leg muscles grow taut, my teeth sharp, I am imbued with the power of a predator. Branches and brush reach out for my soul..."))
	ADD_TRAIT(owner, TRAIT_LONGSTRIDER, id)
	ADD_TRAIT(owner, TRAIT_STRONGBITE, id)

/datum/status_effect/buff/lesserwolf/on_remove()
	. = ..()
	to_chat(owner, span_warning("I feel Dendor's blessing leave my body..."))
	REMOVE_TRAIT(owner, TRAIT_LONGSTRIDER, id)
	REMOVE_TRAIT(owner, TRAIT_STRONGBITE, id)

/atom/movable/screen/alert/status_effect/buff/malumritual
	name = "Blessing of Malum"
	desc = "Tiredness and failure is not an option I must finish my work..."
	icon_state = "buff"

/datum/status_effect/buff/malumritual
	id = "malumritual"
	alert_type = /atom/movable/screen/alert/status_effect/buff/malumritual
	duration = 20 MINUTES

/datum/status_effect/buff/malumritual/on_apply()
	. = ..()
	to_chat(owner, span_warning("I feel Malum's persistence envelop me..."))
	ADD_TRAIT(owner, TRAIT_MALUMCHOSEN , id)

/datum/status_effect/buff/malumritual/on_remove()
	. = ..()
	to_chat(owner, span_warning("I feel Malum's blessing fade away..."))
	REMOVE_TRAIT(owner, TRAIT_MALUMCHOSEN , id)

/atom/movable/screen/alert/status_effect/buff/pacify
	name = "Blessing of Eora"
	desc = "I feel my heart as light as feathers. All my worries have washed away."
	icon_state = "buff"

/datum/status_effect/buff/oresight
	id = "oresight"
	alert_type = /atom/movable/screen/alert/status_effect/buff/oresight
	duration = 999 MINUTES	// Removed by the Oresight component.

/atom/movable/screen/alert/status_effect/buff/oresight
	name = "Oresight"
	desc = "I focus in every few moments and sense the stone around me."
	icon = 'icons/mob/screen_alert_misc.dmi'
	icon_state = "oresight"

/datum/status_effect/buff/pacify
	id = "pacify"
	alert_type = /atom/movable/screen/alert/status_effect/buff/pacify
	duration = 20 MINUTES

/datum/status_effect/buff/pacify/on_apply()
	. = ..()
	to_chat(owner, span_green("Everything feels great!"))
	owner.add_stress(/datum/stressevent/pacified)
	ADD_TRAIT(owner, TRAIT_PACIFISM, id)
	playsound(owner, 'sound/misc/peacefulwake.ogg', 100, FALSE, -1)

/datum/status_effect/buff/pacify/on_remove()
	. = ..()
	to_chat(owner, span_warning("My mind is my own again, no longer awash with foggy peace!"))
	REMOVE_TRAIT(owner, TRAIT_PACIFISM, id)

//A lesser variant of Eoran blessing meant for peacecake consumption.
/atom/movable/screen/alert/status_effect/buff/peacecake
	name = "Lesser blessing of Eora"
	desc = "I feel my heart lighten. All my worries ease away."
	icon_state = "buff"

/datum/status_effect/buff/peacecake
	id = "peacecake"
	alert_type = /atom/movable/screen/alert/status_effect/buff/peacecake
	duration = 5 MINUTES

/datum/status_effect/buff/peacecake/on_apply()
	. = ..()
	to_chat(owner, span_green("Everything feels better."))
	owner.add_stress(/datum/stressevent/pacified)
	ADD_TRAIT(owner, TRAIT_PACIFISM, id)
	playsound(owner, 'sound/misc/peacefulwake.ogg', 100, FALSE, -1)

/datum/status_effect/buff/peacecake/on_remove()
	. = ..()
	to_chat(owner, span_warning("My mind is clear again, no longer clouded with foggy peace!"))
	REMOVE_TRAIT(owner, TRAIT_PACIFISM, id)

/atom/movable/screen/alert/status_effect/buff/xylix_joy
	name = "Trickster's Joy"
	desc = "The sound of merriment fills me with fortune."
	icon_state = "joy"

/datum/status_effect/buff/xylix_joy
	id = "xylix_joy"
	alert_type = /atom/movable/screen/alert/status_effect/buff/xylix_joy
	effectedstats = list(STATKEY_LCK = 1)
	duration = 5 MINUTES
	status_type = STATUS_EFFECT_REFRESH

/datum/status_effect/buff/xylix_joy/on_apply()
	. = ..()
	to_chat(owner, span_info("The sounds of joy fill me with fortune!"))

/datum/status_effect/buff/xylix_joy/on_remove()
	. = ..()
	to_chat(owner, span_info("My fortune returns to normal."))

/datum/status_effect/buff/seelie_drugs
	id = "seelie drugs"
	alert_type = /atom/movable/screen/alert/status_effect/buff/druqks
	effectedstats = list(STATKEY_INT = 2, STATKEY_WIL = 4, STATKEY_SPD = -3)
	duration = 20 SECONDS
	examine_text = "They're high as a kite! They seem dreamy and faraway."

/datum/status_effect/buff/clash
	id = "clash"
	duration = 6 SECONDS
	var/dur
	var/sfx_on_apply = 'sound/combat/clash_initiate.ogg'
	var/swingdelay_mod = 5
	/// Set TRUE when guard successfully deflects a spell. Halves the guard cooldown as reward.
	var/deflected_spell = FALSE
	alert_type = /atom/movable/screen/alert/status_effect/buff/clash

	mob_effect_icon = 'icons/mob/mob_effects.dmi'
	mob_effect_icon_state = "eff_riposte"
	mob_effect_layer = MOB_EFFECT_LAYER_GUARD

//We have a lot of signals as the ability is meant to be interrupted by or interact with a lot of mechanics.
/datum/status_effect/buff/clash/on_creation(mob/living/new_owner, ...)
	//!Danger! Zone!
	//These signals use OVERRIDES and can OVERLAP with anything else using them.
	//At the moment we have no way of prioritising one signal over the other, it's first-come first-serve. Keep this in mind.
	RegisterSignal(new_owner, COMSIG_MOB_ITEM_ATTACK, PROC_REF(process_attack))
	RegisterSignal(new_owner, COMSIG_MOB_ITEM_BEING_ATTACKED, PROC_REF(process_attack))
	RegisterSignal(new_owner, COMSIG_MOB_ITEM_POST_SWINGDELAY_ATTACKED, PROC_REF(process_attack))


	RegisterSignal(new_owner, COMSIG_MOB_ATTACKED_BY_HAND, PROC_REF(process_touch))
	RegisterSignal(new_owner, COMSIG_MOB_ATTACKED_BY_BITE, PROC_REF(process_bite))
	RegisterSignal(new_owner, COMSIG_MOB_ON_KICK, PROC_REF(guard_on_kick))
	RegisterSignal(new_owner, COMSIG_MOB_KICKED, PROC_REF(guard_kicked))
	RegisterSignal(new_owner, COMSIG_LIVING_ONJUMP, PROC_REF(guard_disrupted))
	RegisterSignal(new_owner, COMSIG_CARBON_SWAPHANDS, PROC_REF(guard_swaphands))
	RegisterSignal(new_owner, COMSIG_ITEM_GUN_PROCESS_FIRE, PROC_REF(guard_disrupted_cheesy))
	RegisterSignal(new_owner, COMSIG_ATOM_BULLET_ACT, PROC_REF(guard_struck_by_projectile))
	RegisterSignal(new_owner, COMSIG_LIVING_IMPACT_ZONE, PROC_REF(guard_struck_by_projectile))
	RegisterSignal(new_owner, COMSIG_LIVING_SWINGDELAY_MOD, PROC_REF(guard_swingdelay_mod))	//I dunno if a signal is better here rather than theoretically cycling through _all_ status effects to apply a var'd swingdelay mod.
	. = ..()

/datum/status_effect/buff/clash/proc/guard_swingdelay_mod()
	return swingdelay_mod

/datum/status_effect/buff/clash/proc/process_touch(mob/living/carbon/human/parent, mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	var/obj/item/I = defender.get_active_held_item()
	defender.process_clash(attacker, I, null)
	return COMPONENT_HAND_NO_ATTACK

/datum/status_effect/buff/clash/proc/process_bite(mob/living/carbon/human/parent, mob/living/user)
	if(!ishuman(user))
		return
	if(isanimal(owner))
		var/mob/living/simple_animal/beast = owner
		beast.guard_riposte(user)
		return COMPONENT_HAND_NO_ATTACK
	var/obj/item/I = parent.get_active_held_item()
	parent.process_clash(user, I, null, is_bite = TRUE)
	return COMPONENT_HAND_NO_ATTACK

/datum/status_effect/buff/clash/proc/process_attack(mob/living/parent, mob/living/target, mob/user, obj/item/I)
	var/bad_guard = FALSE
	var/mob/living/U = user
	//We have Guard / Clash active, and are hitting someone who doesn't. Cheesing a 'free' hit with a defensive buff is a no-no. You get punished.
	if(U.has_status_effect(/datum/status_effect/buff/clash) && !target.has_status_effect(/datum/status_effect/buff/clash))
		if(user == parent)
			bad_guard = TRUE
	if(ishuman(target) && (target.get_active_held_item() || target.has_status_effect(/datum/status_effect/buff/clash)) && !bad_guard)
		var/mob/living/carbon/human/HM = target
		var/obj/item/IM = target.get_active_held_item()
		var/obj/item/IU
		if(user.used_intent.masteritem)
			IU = user.used_intent.masteritem
		HM.process_clash(user, IM, IU)
		return COMPONENT_NO_ATTACK
	if(isanimal(target) && target.has_status_effect(/datum/status_effect/buff/clash))
		var/mob/living/simple_animal/beast = target
		beast.guard_riposte(user, user.used_intent.masteritem)
		return COMPONENT_NO_ATTACK
	if(bad_guard)
		if(isliving(user))
			U.bad_guard(span_suicide("I tried to strike while focused on defense whole! It drains me!"), cheesy = TRUE)

//Mostly here so the child (limbguard) can have special behaviour.
// Deflectable magic projectiles are handled earlier via guard_deflect_projectile() in bullet_act,
// so they never reach this signal handler. Only non-deflectable projectiles (arrows, etc.) get here.
/datum/status_effect/buff/clash/proc/guard_struck_by_projectile(datum/source, obj/projectile/P)
	guard_disrupted()

/datum/status_effect/buff/clash/proc/guard_on_kick()
	guard_disrupted()

/datum/status_effect/buff/clash/proc/guard_kicked()
	guard_disrupted()

/datum/status_effect/buff/clash/proc/guard_swaphands()
	guard_disrupted()

/datum/status_effect/buff/clash/proc/apply_cooldown()
	var/newcd = BASE_RCLICK_CD - owner.get_tempo_bonus(TEMPO_TAG_RCLICK_CD_BONUS)
	if(deflected_spell || HAS_TRAIT(owner, TRAIT_PACIFISM))
		newcd *= 0.5
	owner.apply_status_effect(/datum/status_effect/debuff/clashcd, newcd)

//Our guard was disrupted by normal means.
/datum/status_effect/buff/clash/proc/guard_disrupted()
	owner.bad_guard("My focus was disrupted!")

//We tried to cheese it. Generally reserved for egregious things, like attacking / casting while its active.
/datum/status_effect/buff/clash/proc/guard_disrupted_cheesy()
	owner.bad_guard("My focus was <b>heavily</b> disrupted!")

/datum/status_effect/buff/clash/on_apply()
	. = ..()
	dur = world.time
	if(sfx_on_apply)
		playsound(owner, sfx_on_apply, 100, TRUE)

/datum/status_effect/buff/clash/tick()
	if(!(owner.mobility_flags & MOBILITY_STAND))
		owner.bad_guard()
		return
	if(!owner.get_active_held_item())
		if(!owner.can_guard_unarmed())
			owner.bad_guard(span_warning("I'm not skilled enough in the art of unarmed combat to maintain my guard without a weapon!"))

/datum/status_effect/buff/clash/on_remove()
	. = ..()
	apply_cooldown()
	// Optional balance lever -- stamina drain if we let Riposte expire without anything happening.
	/*var/newdur = world.time - dur
	var/mob/living/carbon/human/H = owner
	if(newdur > (initial(duration) - 0.2 SECONDS))	//Not checking exact duration to account for lag and any other tick / timing inconsistencies.
		H.bad_guard(span_warning("I held my focus for too long. It's left me drained."))*/
	UnregisterSignal(owner, COMSIG_ATOM_BULLET_ACT)
	UnregisterSignal(owner, COMSIG_MOB_ATTACKED_BY_HAND)
	UnregisterSignal(owner, COMSIG_MOB_ATTACKED_BY_BITE)
	UnregisterSignal(owner, COMSIG_MOB_ITEM_ATTACK)
	UnregisterSignal(owner, COMSIG_MOB_ITEM_BEING_ATTACKED)
	UnregisterSignal(owner, COMSIG_MOB_ON_KICK)
	UnregisterSignal(owner, COMSIG_MOB_KICKED)
	UnregisterSignal(owner, COMSIG_ITEM_GUN_PROCESS_FIRE)
	UnregisterSignal(owner, COMSIG_CARBON_SWAPHANDS)
	UnregisterSignal(owner, COMSIG_LIVING_IMPACT_ZONE)
	UnregisterSignal(owner, COMSIG_LIVING_ONJUMP)
	UnregisterSignal(owner, COMSIG_LIVING_SWINGDELAY_MOD)

/atom/movable/screen/alert/status_effect/buff/clash
	name = "Ready to Clash"
	desc = span_notice("I am on guard, and ready to clash. If I am hit, I will successfully defend. Attacking will make me lose my focus.")
	icon_state = "clash"

/// Brief buffer after a successful deflection (guard vs spells, projectiles, or weapon specials).
/// While active, subsequent deflectable attacks are also deflected without requiring guard.
/datum/status_effect/buff/parry_buffer
	id = "parry_buffer"
	duration = 1 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/buff/parry_buffer

/datum/status_effect/buff/parry_buffer/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_ATOM_BULLET_ACT, PROC_REF(buffer_struck_by_projectile), TRUE)

/datum/status_effect/buff/parry_buffer/on_remove()
	UnregisterSignal(owner, COMSIG_ATOM_BULLET_ACT)
	. = ..()

/datum/status_effect/buff/parry_buffer/proc/buffer_struck_by_projectile(datum/source, obj/projectile/P)
	if(P.guard_deflectable)
		if(P.on_guard_deflect(owner, silent = TRUE))
			return COMPONENT_ATOM_BLOCK_BULLET

/atom/movable/screen/alert/status_effect/buff/parry_buffer
	name = "Parry"
	desc = span_notice("A brief window of deflection lingers from my guard.")
	icon_state = "clash"

/datum/status_effect/buff/emberward
	id = "emberward"
	duration = 1 SECONDS
	alert_type = null

/atom/movable/screen/alert/status_effect/buff/clash/limbguard
	name = "Limb Guard"
	desc = span_notice("I have focused my attention to guarding one limb. I shall deflect projectiles and blows to that limb with ease.")
	icon_state = "limbguard"

/datum/status_effect/buff/clash/limbguard
	id = "limbguard"
	duration = -1
	alert_type = /atom/movable/screen/alert/status_effect/buff/clash/limbguard
	sfx_on_apply = 'sound/combat/limbguard.ogg'

	var/protected_zone
	var/obj/shield_origin
	var/start_delay = 0.6 SECONDS
	var/is_active = FALSE

	mob_effect_dur = 9999 SECONDS	//It's a toggle, so we'll try to delete this manually when we can.
	mob_effect_icon = 'icons/mob/mob_effects.dmi'
	mob_effect_icon_state = "eff_guard"
	mob_effect_layer = MOB_EFFECT_LAYER_LIMBGUARD

/datum/status_effect/buff/clash/limbguard/on_creation(mob/living/new_owner, zone)
	if(!zone)
		CRASH("Guard (Defend rclick) was called with no valid zone!")
	protected_zone = zone
	set_offsets()
	. = ..()

/datum/status_effect/buff/clash/limbguard/on_apply()
	. = ..()
	if(mob_effect)
		mob_effect.alpha = 0
		animate(mob_effect, alpha = 100, time = start_delay)
		addtimer(CALLBACK(src, PROC_REF(update_status)), start_delay)

/datum/status_effect/buff/clash/limbguard/proc/update_status()
	if(mob_effect && !is_active)
		mob_effect.icon_state = initial(mob_effect_icon_state)+"_[protected_zone]"
		mob_effect.alpha = 255
		is_active = TRUE

/datum/status_effect/buff/clash/limbguard/on_creation(mob/living/new_owner, ...)
	. = ..()
	shield_origin = owner.get_active_held_item()
	if(!shield_origin)
		shield_origin = owner.get_inactive_held_item()

/datum/status_effect/buff/clash/limbguard/on_apply()
	. = ..()
	dur = 999999

/datum/status_effect/buff/clash/limbguard/on_remove()
	. = ..()
	QDEL_NULL(mob_effect)

/datum/status_effect/buff/clash/limbguard/process()
	if(!owner || QDELETED(owner))
		qdel(src)
		return

	if(!owner.stamina)
		remove_self()
		return

	var/datum/reagents/reag = owner.reagents
	if(reag)
		var/datum/reagent/medicine/stampot/stpot = reag.has_reagent(/datum/reagent/medicine/stampot)
		var/datum/reagent/medicine/strongstam/stpotstrong = reag.has_reagent(/datum/reagent/medicine/strongstam)
		if(stpot)
			stpot.metabolization_rate = 20 * REAGENTS_METABOLISM
		if(stpotstrong)
			stpotstrong.metabolization_rate = 20 * REAGENTS_METABOLISM

	if(!owner.cmode)
		remove_self()
		return

	if((owner.get_inactive_held_item() != shield_origin) && (owner.get_active_held_item() != shield_origin))
		remove_self()
		return

	if(!owner.stamina_add(0.2))
		remove_self()

/datum/status_effect/buff/clash/limbguard/proc/set_offsets()
	switch(protected_zone)
		if(BODY_ZONE_L_ARM)
			mob_effect_offset_x = 9
			mob_effect_offset_y = 0
		if(BODY_ZONE_R_ARM)
			mob_effect_offset_x = -9
			mob_effect_offset_y = 0
		if(BODY_ZONE_HEAD)
			mob_effect_offset_x = 0
			mob_effect_offset_y = 17
		if(BODY_ZONE_L_LEG)
			mob_effect_offset_x = 6
			mob_effect_offset_y = -9
		if(BODY_ZONE_R_LEG)
			mob_effect_offset_x = -6
			mob_effect_offset_y = -9

/datum/status_effect/buff/clash/limbguard/process_attack(mob/living/parent, mob/living/target, mob/user, obj/item/I, zone_override)
	if(is_active)
		if(ishuman(user) && target == owner)
			var/mob/living/carbon/human/HM = user
			if(check_zone(HM.zone_selected) == protected_zone || zone_override == protected_zone)	//User has struck the exact limb that was being protected. Bad!
				if(ishuman(user))
					apply_debuffs(HM)
					perform_disarm(HM)
				playsound(owner, 'sound/combat/limbguard_struck.ogg', 100, TRUE)
				if(HM.mind)
					owner.stamina_add(-(owner.max_stamina / 3))
					owner.energy_add((owner.max_energy / 5))
				remove_self()
				return COMPONENT_NO_ATTACK	//We cancel the attack that triggered this.
	if(user == owner && owner.get_active_held_item() == shield_origin)
		remove_self()

/datum/status_effect/buff/clash/limbguard/proc/apply_debuffs(mob/living/carbon/human/target)
	target.Immobilize(3 SECONDS)
	target.apply_status_effect(/datum/status_effect/debuff/clickcd, 5 SECONDS)
	target.apply_status_effect(/datum/status_effect/debuff/exposed, 10 SECONDS)
	target.remove_status_effect(/datum/status_effect/buff/clash/limbguard)
	target.stamina_add((target.max_stamina / 3))
	target.energy_add((-target.max_energy / 5))

#define LGUARD_SHARPNESS_LOSS		150
#define LGUARD_INTEG_LOSS			100

/datum/status_effect/buff/clash/limbguard/proc/perform_disarm(mob/living/carbon/human/target)
	var/obj/item/I = target.get_active_held_item()
	owner.visible_message(span_boldwarning("[owner] anticipated the strike, disarming [target] in a decisive guard!"))
	owner.flash_fullscreen("whiteflash")
	target.flash_fullscreen("whiteflash")
	var/datum/effect_system/spark_spread/S = new()
	var/turf/front = get_step(owner,owner.dir)
	S.set_up(1, 1, front)
	S.start()
	if(I)
		target.disarmed(I)
		if(I.remove_bintegrity(LGUARD_SHARPNESS_LOSS))
			if(I.obj_integrity > (LGUARD_INTEG_LOSS * 0.5))
				I.take_damage((LGUARD_INTEG_LOSS * 0.5), BRUTE, "blunt")
			else
				I.take_damage((I.obj_integrity - 10), BRUTE, "blunt")
		else
			if(I.obj_integrity > LGUARD_INTEG_LOSS)
				I.take_damage((LGUARD_INTEG_LOSS), BRUTE, "blunt")
			else
				I.take_damage((I.obj_integrity - 10), BRUTE, "blunt")	//We try not to annihilate the weapon out of existence.

#undef LGUARD_SHARPNESS_LOSS
#undef LGUARD_INTEG_LOSS

/datum/status_effect/buff/clash/limbguard/proc/remove_self()
	if(owner)
		owner.remove_status_effect(/datum/status_effect/buff/clash/limbguard)
	else
		qdel(src)

// When a spell is blocked and a weapon isn't logically involved. It will deflect, blocks the spell, but will not remotely disarm them, since that make no sense. I.e. Dragons Breath.
/datum/status_effect/buff/clash/limbguard/proc/block_spell(mob/living/target, mob/living/attacker, spell_name = "the spell")
	if(!is_active || target != owner)
		return FALSE
	do_sparks(2, TRUE, get_turf(owner))
	playsound(owner, 'sound/combat/limbguard_struck.ogg', 100, TRUE)
	owner.visible_message(span_warning("[owner] wards [owner.p_their()] [parse_zone(protected_zone)] against [spell_name]!"), \
		span_notice("My guard wards off [spell_name]!"))
	return TRUE

//Projectile struck our protected limb. Unlike regular Riposte, this will block the projectile at no cost.
/datum/status_effect/buff/clash/limbguard/guard_struck_by_projectile(mob/living/target, obj/P, hit_zone)
	var/obj/IP = P
	if(istype(P, /obj/projectile/bullet/reusable))
		var/obj/projectile/bullet/reusable/RP = P	//This will ensure it gets dropped as an item first. Otherwise a non-reusable projectile will get poofed in a cloud of sparks.
		var/temp = RP.handle_drop()
		if(temp)
			IP = temp
	if(check_zone(hit_zone) == protected_zone)
		do_sparks(2, TRUE, get_turf(IP))
		target.visible_message(span_warning("[target] blocks \the [IP]!"))
		if(istype(IP, /obj/item))
			var/obj/item/I = IP
			I.get_deflected(target)
		return COMPONENT_CANCEL_THROW //Also returns COMPONENT_ATOM_BLOCK_BULLET

/datum/status_effect/buff/clash/limbguard/process_touch(mob/living/carbon/human/parent, mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	if(attacker && check_zone(attacker.zone_selected) == protected_zone)
		if(attacker.gloves && !attacker.gloves.obj_broken)	//Gloved hands eat the punishment -- we shred their gloves against our guard instead of breaking their arm (for now).
			attacker.gloves.take_damage(201, BRUTE) // Breaks regular leather gloves and unarmed knuckles. Does not break metal gloves instantly.
			var/obj/item/I = defender.get_active_held_item()
			defender.process_clash(attacker, I, null)
		else	//Bare hands -- your bone is forfeit.
			var/arm_zone = (attacker.active_hand_index % 2 == 0) ? BODY_ZONE_R_ARM : BODY_ZONE_L_ARM
			var/obj/item/bodypart/arm = attacker.get_bodypart(arm_zone)
			if(arm)
				arm.add_wound(/datum/wound/fracture, crit_message = FALSE)
				owner.flash_fullscreen("whiteflash")
				defender.flash_fullscreen("whiteflash")
				var/obj/item/I = defender.get_active_held_item()
				defender.process_clash(attacker, I, null)
				owner.visible_message("<span class='crit'><b>Critical hit!</b> [owner] catches [attacker]'s bare-handed strike and SNAPS [attacker.p_their()] [parse_zone(arm_zone)]!")
		playsound(owner, 'sound/combat/limbguard_struck.ogg', 100, TRUE)
		remove_self()
		return COMPONENT_HAND_NO_ATTACK

//Unlike a weapon strike, there's nothing to disarm here -- we just wrench the guarded limb free and rough them up for it.
/datum/status_effect/buff/clash/limbguard/process_bite(mob/living/parent, mob/user)
	if(!is_active || !ishuman(user))
		return
	var/mob/living/carbon/human/HM = user
	if(check_zone(HM.zone_selected) != protected_zone)
		return
	apply_debuffs(HM)
	counter_bite(HM)
	playsound(owner, 'sound/combat/limbguard_struck.ogg', 100, TRUE)
	if(HM.mind)
		owner.stamina_add(-(owner.max_stamina / 3))
		owner.energy_add((owner.max_energy / 5))
	remove_self()
	return COMPONENT_HAND_NO_ATTACK

/datum/status_effect/buff/clash/limbguard/proc/counter_bite(mob/living/carbon/human/target)
	owner.visible_message("<span class='crit'><b>Critical hit!</b> [owner] deftly counters [target]'s bite with a THUNDEROUS bash, SHATTERING [target.p_their()] jaw!</span>")
	owner.flash_fullscreen("whiteflash")
	target.flash_fullscreen("whiteflash")
	var/obj/item/bodypart/dumb_biter_skull = target.get_bodypart(BODY_ZONE_HEAD)
	dumb_biter_skull.add_wound(/datum/wound/fracture/mouth)
	var/datum/effect_system/spark_spread/S = new()
	var/turf/front = get_step(owner, owner.dir)
	S.set_up(1, 1, front)
	S.start()

/datum/status_effect/buff/clash/limbguard/apply_cooldown()
	owner.apply_status_effect(/datum/status_effect/debuff/specialcd, 60 SECONDS)
	owner.apply_status_effect(/datum/status_effect/debuff/clashcd)

//We don't have a cost to cancelling limbguard, so most of these are overridden.
//No green regen at all + the initial cost is steep already.
/datum/status_effect/buff/clash/limbguard/guard_kicked()
	return

/datum/status_effect/buff/clash/limbguard/guard_swaphands()
	return

/datum/status_effect/buff/clash/limbguard/guard_on_kick()
	return

/datum/status_effect/buff/psydonic_endurance
	id = "psydonic_endurance"
	alert_type = /atom/movable/screen/alert/status_effect/buff/psydonic_endurance
	effectedstats = list(STATKEY_CON = 1,STATKEY_WIL = 1)

/datum/status_effect/buff/psydonic_endurance/on_apply()
	. = ..()
	if(HAS_TRAIT(owner, TRAIT_MEDIUMARMOR) && !HAS_TRAIT(owner, TRAIT_HEAVYARMOR))
		ADD_TRAIT(owner, TRAIT_HEAVYARMOR, REF(src))

/datum/status_effect/buff/psydonic_endurance/on_remove()
	. = ..()
	REMOVE_TRAIT(owner, TRAIT_HEAVYARMOR, REF(src))

/atom/movable/screen/alert/status_effect/buff/psydonic_endurance
	name = "Psydonic Vitality"
	desc = "I feel blessed, underneath this holy armor!"
	icon_state = "stressvg"

/datum/status_effect/buff/sermon
	id = "sermon"
	alert_type = /atom/movable/screen/alert/status_effect/buff/sermon
	effectedstats = list(STATKEY_LCK = 1, STATKEY_CON = 1, STATKEY_WIL = 1, STATKEY_INT = 2)
	duration = 20 MINUTES

/atom/movable/screen/alert/status_effect/buff/sermon
	name = "sermon"
	desc = "I feel inspired by the sermon!"
	icon_state = "divinesermon"

/datum/status_effect/buff/griefflower
	id = "griefflower"
	alert_type = /atom/movable/screen/alert/status_effect/buff/griefflower
	effectedstats = list(STATKEY_CON = 1,STATKEY_WIL = 1,STATKEY_STR = -1)

/datum/status_effect/buff/griefflower/on_apply()
	. = ..()
	to_chat(owner, span_notice("The Rosa’s ring draws blood, but it’s the memories that truly wound. Failure after failure surging through you like thorns blooming inward."))
	ADD_TRAIT(owner, TRAIT_CRACKHEAD, REF(src))

/datum/status_effect/buff/griefflower/on_remove()
	. = ..()
	to_chat(owner, span_notice("You part from the Rosa’s touch. The ache retreats..."))
	REMOVE_TRAIT(owner, TRAIT_CRACKHEAD, REF(src))

/atom/movable/screen/alert/status_effect/buff/griefflower
	name = "Rosa Ring"
	desc = "The Rosa's ring draws blood, but it's the memories that truly wound. Failure after failure surging through you like thorns blooming inward."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/adrenaline_rush
	name = "Adrenaline Rush"
	desc = "The gambit worked! I can do anything! My heart races, the throb of my wounds wavers."
	icon_state = "adrrush"

/atom/movable/screen/alert/status_effect/buff/adrenaline_rush/psydon
	name = "Endure"
	desc = "I suffer in His light; my pain dulls and my bleeding slows."
	icon_state = "adrrush"

/datum/status_effect/buff/adrenaline_rush
	id = "adrrush"
	status_type = STATUS_EFFECT_REPLACE
	alert_type = /atom/movable/screen/alert/status_effect/buff/adrenaline_rush
	duration = 18 SECONDS
	examine_text = "SUBJECTPRONOUN is amped up!"
	effectedstats = list(STATKEY_WIL = 1)
	var/adrenaline_stam = TRUE
	var/blood_restore = 30
	var/calmer_rush = FALSE
	///Grants TRAIT_ADRENALINE_RUSH, which halts all bleeding and halves wound pain
	var/rushtrait = TRUE

/datum/status_effect/buff/adrenaline_rush/on_apply()
	. = ..()
	if(rushtrait)
		ADD_TRAIT(owner, TRAIT_ADRENALINE_RUSH, INNATE_TRAIT)
	var/mob/living/carbon/human/human = owner
	if(istype(human))
		if(!calmer_rush)
			human.playsound_local(get_turf(human), 'sound/misc/adrenaline_rush.ogg', 100, TRUE)
		human.blood_volume = min((human.blood_volume + blood_restore), BLOOD_VOLUME_NORMAL)
		if(adrenaline_stam)
			human.stamina -= max((human.stamina - (human.max_stamina / 2)), 0)
		human.pain_threshold += 50

/datum/status_effect/buff/adrenaline_rush/on_remove()
	. = ..()
	clear_adrenaline_rush()

/datum/status_effect/buff/adrenaline_rush/be_replaced()
	clear_adrenaline_rush()
	return ..()

/datum/status_effect/buff/adrenaline_rush/proc/clear_adrenaline_rush()
	REMOVE_TRAIT(owner, TRAIT_ADRENALINE_RUSH, INNATE_TRAIT)
	var/mob/living/carbon/human/human = owner
	if(istype(human))
		human.pain_threshold -= 50

/datum/status_effect/buff/adrenaline_rush/ranged
	effectedstats = list(STATKEY_SPD = 2)

/datum/status_effect/buff/adrenaline_rush/melee
	effectedstats = list(STATKEY_WIL = 1, STATKEY_CON = 1)

/datum/status_effect/buff/adrenaline_rush/graggar
	effectedstats = list(STATKEY_CON = 3)

/datum/status_effect/buff/adrenaline_rush/psydon
	alert_type = /atom/movable/screen/alert/status_effect/buff/adrenaline_rush/psydon
	examine_text = "SUBJECTPRONOUN is enduring!"
	duration = 15 SECONDS //This is on a 30 second cooldown miracle.
	blood_restore = 0
	adrenaline_stam = FALSE
	calmer_rush = TRUE // stops the badumpbadump sound effect, given ENDURE already has its own.
	rushtrait = FALSE
	effectedstats = list(STATKEY_WIL = 3) // on pair with graggar, but WIL

/datum/status_effect/buff/nocblessing
	id = "nocblessing"
	alert_type = /atom/movable/screen/alert/status_effect/buff/nocblessing
	effectedstats = list("intelligence" = 1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/nocblessing
	name = "Noc's blessing"
	desc = "Gazing Noc helps me think."
	icon_state = "buff"

// Middling massage is given by masseurs without TRAIT_GOOD_MASSEUR. Placebo effect basically.
/datum/status_effect/buff/middling_massage
	id = "middlingmassage"
	alert_type = /atom/movable/screen/alert/status_effect/buff/middling_massage
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/middling_massage
	name = "Decent Massage"
	desc = "That massage worked the tension out of my muscles!"
	icon_state = "buff"

/datum/status_effect/buff/massage
	id = "massage"
	alert_type = /atom/movable/screen/alert/status_effect/buff/massage
	effectedstats = list(STATKEY_CON = 1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/massage
	name = "Massage"
	desc = "My muscles feel relaxed!"
	icon_state = "buff"

/datum/status_effect/buff/goodmassage
	id = "goodmassage"
	alert_type = /atom/movable/screen/alert/status_effect/buff/goodmassage
	effectedstats = list(STATKEY_CON = 1, STATKEY_SPD = 1, STATKEY_STR = 1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/goodmassage
	name = "Good Massage"
	desc = "My muscles feel relaxed and better than before!"
	icon_state = "buff"

/datum/status_effect/buff/greatmassage
	id = "greatmassage"
	alert_type = /atom/movable/screen/alert/status_effect/buff/greatmassage
	effectedstats = list(STATKEY_CON = 2, STATKEY_SPD = 1, STATKEY_STR = 1, STATKEY_LCK =1)
	duration = 30 MINUTES

/atom/movable/screen/alert/status_effect/buff/greatmassage
	name = "Great Massage"
	desc = "My body feels better than ever!"
	icon_state = "buff"


/datum/status_effect/buff/refocus
	id = "refocus"
	alert_type = /atom/movable/screen/alert/status_effect/buff/refocus
	effectedstats = list(STATKEY_INT = 2, STATKEY_WIL = -1)
	duration = 15 MINUTES

/atom/movable/screen/alert/status_effect/buff/refocus
	name = "Refocus"
	desc = "I've sacrificed some of my learning to help me learn something new"
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/celerity
	name = "Celerity"
	desc = "Your body is under perfect control."
	icon_state = "buff"

/datum/status_effect/buff/celerity
	id = "celerity"
	alert_type = /atom/movable/screen/alert/status_effect/buff
	effectedstats = list(STATKEY_SPD = 1)
	status_type = STATUS_EFFECT_REPLACE

/datum/status_effect/buff/celerity/New(list/arguments)
	effectedstats[STATKEY_SPD] = arguments[2]
	. = ..()

/datum/status_effect/buff/potence
	id = "potence"
	alert_type = /atom/movable/screen/alert/status_effect/buff
	effectedstats = list(STATKEY_STR = 1)
	status_type = STATUS_EFFECT_REPLACE

/atom/movable/screen/alert/status_effect/buff/potence
	name = "Potence"
	desc = "I am a force of destruction."
	icon_state = "buff"

/datum/status_effect/buff/potence/New(list/arguments)
	effectedstats[STATKEY_STR] = arguments[2]
	. = ..()

/datum/status_effect/buff/auspex
	id = "auspex"
	alert_type = /atom/movable/screen/alert/status_effect/buff
	effectedstats = list(STATKEY_PER = 1)
	status_type = STATUS_EFFECT_REPLACE

/datum/status_effect/buff/auspex/New(list/arguments)
	effectedstats[STATKEY_PER] = arguments[2]
	. = ..()


/datum/status_effect/buff/fotv
	id = "fotv"
	alert_type = /atom/movable/screen/alert/status_effect/buff
	effectedstats = list(STATKEY_SPD = 3, STATKEY_WIL = 1, STATKEY_CON = 1)
	status_type = STATUS_EFFECT_REPLACE

/atom/movable/screen/alert/status_effect/buff/vampire_float
	name = "Float"
	desc = "My body is floating off the ground."
	icon_state = "vampire_float"

/datum/status_effect/buff/vampire_float
	id = "vampire_float"
	alert_type = /atom/movable/screen/alert/status_effect/buff/vampire_float
	duration = 2 MINUTES

/datum/status_effect/buff/vampire_float/on_apply()
	. = ..()
	to_chat(owner, span_warning("I am hovering off the ground."))
	owner.movement_type = FLYING



/datum/status_effect/buff/vampire_float/on_remove()
	. = ..()
	to_chat(owner, span_warning("I fall back to the ground."))
	owner.movement_type = GROUND

/datum/status_effect/buff/ravox_vow
	id = "ravox_vow"
	alert_type = /atom/movable/screen/alert/status_effect/buff/ravox_vow
	status_type = STATUS_EFFECT_UNIQUE
	duration = 20 MINUTES
	tick_interval = -1

/datum/status_effect/buff/ravox_vow/proc/on_life()
	SIGNAL_HANDLER

	owner.heal_wounds(0.2)

/datum/status_effect/buff/ravox_vow/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_HUMAN_MELEE_UNARMED_ATTACK, PROC_REF(on_unarmed_attack))
	RegisterSignal(owner, COMSIG_MOB_ITEM_AFTERATTACK, PROC_REF(on_item_attack))
	RegisterSignal(owner, COMSIG_LIVING_LIFE, PROC_REF(on_life))

/datum/status_effect/buff/ravox_vow/proc/on_unarmed_attack(mob/living/user, mob/living/carbon/human/target)
	SIGNAL_HANDLER

	if(!istype(target))
		return

	if(!HAS_TRAIT(target, TRAIT_OUTLAW) || (!(target.name in user.mind.known_people)))
		return

	var/armor_block = target.run_armor_check(user.zone_selected, "blunt")
	if(armor_block > 0)
		return

	apply_effects(target)

/datum/status_effect/buff/ravox_vow/proc/on_item_attack(mob/living/user, mob/living/carbon/human/target, obj/item/item)
	SIGNAL_HANDLER

	if(!istype(target))
		return

	if(!HAS_TRAIT(target, TRAIT_OUTLAW) || (!(target.name in user.mind.known_people)))
		return

	var/armor_block = target.run_armor_check(user.zone_selected, item.d_type, armor_penetration = PEN_NONE, damage = 1)
	if(armor_block > 0)
		return

	apply_effects(target)

/datum/status_effect/buff/ravox_vow/proc/apply_effects(mob/living/carbon/human/target)
	if(target.fire_stacks >= 3)
		return

	target.adjust_fire_stacks(1, /datum/status_effect/fire_handler/fire_stacks/divine)
	INVOKE_ASYNC(target, TYPE_PROC_REF(/mob/living, ignite_mob))

/datum/status_effect/buff/ravox_vow/on_remove()
	. = ..()
	UnregisterSignal(owner, list(COMSIG_MOB_ITEM_AFTERATTACK, COMSIG_HUMAN_MELEE_UNARMED_ATTACK, COMSIG_LIVING_LIFE))

/atom/movable/screen/alert/status_effect/buff/ravox_vow
	name = "Ravox vow"
	desc = "I vowed to Ravox. I shall bring justice to Psydonia."

#define JOYBRINGER_FILTER "joybringer"

/datum/status_effect/joybringer
	id = "joybringer"
	var/outline_colour = "#a529e8"
	duration = 20 MINUTES
	tick_interval = -1
	examine_text = span_love("SUBJECTPRONOUN is bathed in Baotha's blessings!")
	alert_type = null

/datum/status_effect/joybringer/on_apply()
	. = ..()

	owner.visible_message(span_userdanger("A tide of vibrant purple mist surges from [owner], carrying the heavy scent of sweet intoxication!"))

	var/filter = owner.get_filter(JOYBRINGER_FILTER)
	if(!filter)
		owner.add_filter(JOYBRINGER_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 2))

	var/mutable_appearance/effect = mutable_appearance('icons/effects/effects.dmi', "mist", -JOYBRINGER_LAYER, alpha = 128)
	effect.appearance_flags = RESET_COLOR
	effect.blend_mode = BLEND_ADD
	effect.color = "#a529e8"

	owner.overlays_standing[JOYBRINGER_LAYER] = effect
	owner.apply_overlay(JOYBRINGER_LAYER)

	RegisterSignal(owner, COMSIG_LIVING_LIFE, PROC_REF(on_life))

/datum/status_effect/joybringer/on_remove()
	. = ..()

	owner.remove_filter(JOYBRINGER_FILTER)
	owner.remove_overlay(JOYBRINGER_LAYER)

	UnregisterSignal(owner, COMSIG_LIVING_LIFE)

/datum/status_effect/joybringer/proc/on_life()
	SIGNAL_HANDLER

	for(var/mob/living/mob in get_hearers_in_view(2, owner))
		if(HAS_TRAIT(mob, TRAIT_CRACKHEAD) || HAS_TRAIT(mob, TRAIT_PSYDONITE))
			continue

		mob.apply_status_effect(/datum/status_effect/debuff/joybringer_druqks)

#undef JOYBRINGER_FILTER

#undef MIRACLE_BLOODHEAL_FILTER
#undef PSYDON_HEALING_FILTER
#undef PSYDON_REVIVED_FILTER

/atom/movable/screen/alert/status_effect/buff/dagger_dash
	name = "Dagger Dash"
	desc = "I'm slipping through!"
	icon_state = "daggerdash"

/atom/movable/screen/alert/status_effect/buff/dagger_boost
	name = "Dagger Boost"
	desc = "I'm rushing!"
	icon_state = "daggerboost"

/datum/status_effect/buff/dagger_dash
	id = "dagger_dash"
	alert_type = /atom/movable/screen/alert/status_effect/buff/dagger_dash
	effectedstats = list(STATKEY_SPD = 1)
	status_type = STATUS_EFFECT_UNIQUE
	duration = 3 SECONDS
	mob_effect_icon_state = "eff_daggerboost"
	mob_effect_layer = MOB_EFFECT_LAYER_DBOOST

/datum/status_effect/buff/dagger_dash/on_creation(mob/living/new_owner)
	if(!ishuman(new_owner))
		return
	var/spd_bonus = 1
	var/highest_ac
	var/mob/living/carbon/human/H = new_owner
	highest_ac = H.highest_ac_worn()
	switch(highest_ac)
		if(ARMOR_CLASS_NONE)
			duration = 5 SECONDS
			spd_bonus = 4
		if(ARMOR_CLASS_LIGHT)
			duration = 4 SECONDS
			spd_bonus = 3
		if(ARMOR_CLASS_MEDIUM)
			duration = 3 SECONDS
			spd_bonus = 2
		if(ARMOR_CLASS_HEAVY)
			duration = 2 SECONDS
			spd_bonus = 1
	new_owner.apply_status_effect(/datum/status_effect/buff/dagger_boost, spd_bonus)
	. = ..()

/datum/status_effect/buff/dagger_dash/on_apply()
	owner.pass_flags |= PASSMOB
	ADD_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_STATUS_EFFECT)
	. = ..()

/datum/status_effect/buff/dagger_dash/on_remove()
	owner.pass_flags &= ~PASSMOB
	REMOVE_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_STATUS_EFFECT)
	. = ..()

/atom/movable/screen/alert/status_effect/buff/trackless
	name = "Trackless"
	desc = "I will leave no tracks."
	icon = 'icons/mob/actions/gnollmiracles.dmi'
	icon_state = "stalk"

/datum/status_effect/buff/trackless
	id = "trackless"
	alert_type = /atom/movable/screen/alert/status_effect/buff/trackless
	duration = GNOLL_TRACKLESS_DURATION

/datum/status_effect/buff/trackless/on_apply()
	ADD_TRAIT(owner, TRAIT_TRACKLESS, TRAIT_STATUS_EFFECT)
	. = ..()

/datum/status_effect/buff/trackless/on_remove()
	REMOVE_TRAIT(owner, TRAIT_TRACKLESS, TRAIT_STATUS_EFFECT)
	to_chat(owner, span_notice("My footsteps can be tracked again."))
	. = ..()

/atom/movable/screen/alert/status_effect/buff/relentless
	name = "Relentless"
	desc = "I will not be slowed down by ordinary wounds."
	icon = 'icons/mob/actions/graggarmiracles.dmi'
	icon_state = "vicious_roar"

/datum/status_effect/buff/relentless
	id = "relentless"
	alert_type = /atom/movable/screen/alert/status_effect/buff/relentless
	duration = GNOLL_RELENTLESS_DURATION

/datum/status_effect/buff/relentless/on_apply()
	ADD_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_STATUS_EFFECT)
	owner.updatehealth()
	. = ..()

/datum/status_effect/buff/relentless/on_remove()
	REMOVE_TRAIT(owner, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_STATUS_EFFECT)
	owner.updatehealth()
	to_chat(owner, span_notice("Ordinary wounds slow me again."))
	. = ..()

/atom/movable/screen/alert/status_effect/buff/pack_tactics
	name = "Pack Tactics"
	desc = "Together in a pack, we stands stronger."
	icon = 'icons/mob/actions/graggarmiracles.dmi'
	icon_state = "vicious_roar"

/datum/status_effect/buff/pack_tactics
	id = "pack_tactics"
	alert_type = /atom/movable/screen/alert/status_effect/buff/pack_tactics
	effectedstats = list(STATKEY_STR = 1)
	duration = GNOLL_PACK_TACTICS_DURATION

/atom/movable/screen/alert/status_effect/buff/phase
	name = "Phase"
	desc = "I'm slipping between the realms!"
	icon_state = "daggerdash"

/datum/status_effect/buff/phase
	id = "phase"
	alert_type = /atom/movable/screen/alert/status_effect/buff/phase
	effectedstats = list(STATKEY_SPD = 4)
	status_type = STATUS_EFFECT_UNIQUE
	duration = 5 SECONDS
	var/original_alpha = 255

/datum/status_effect/buff/phase/on_creation(mob/living/new_owner, duration_mult = 1)
	if(ishuman(new_owner))
		var/mob/living/carbon/human/H = new_owner
		switch(H.highest_ac_worn())
			if(ARMOR_CLASS_NONE)
				duration = 5 SECONDS
				effectedstats[STATKEY_SPD] = 4
			if(ARMOR_CLASS_LIGHT)
				duration = 4 SECONDS
				effectedstats[STATKEY_SPD] = 3
			if(ARMOR_CLASS_MEDIUM)
				duration = 3 SECONDS
				effectedstats[STATKEY_SPD] = 2
			if(ARMOR_CLASS_HEAVY)
				duration = 2 SECONDS
				effectedstats[STATKEY_SPD] = 1
	duration *= duration_mult
	. = ..()

/datum/status_effect/buff/phase/on_apply()
	owner.pass_flags |= PASSMOB
	ADD_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_STATUS_EFFECT)
	original_alpha = owner.alpha
	animate(owner, alpha = 180, time = 2)
	. = ..()

/datum/status_effect/buff/phase/on_remove()
	owner.pass_flags &= ~PASSMOB
	REMOVE_TRAIT(owner, TRAIT_GRABIMMUNE, TRAIT_STATUS_EFFECT)
	animate(owner, alpha = original_alpha, time = 2)
	. = ..()

/datum/status_effect/buff/dagger_boost
	id = "dagger_boost"
	alert_type = /atom/movable/screen/alert/status_effect/buff/dagger_boost
	effectedstats = list(STATKEY_SPD = 1)
	status_type = STATUS_EFFECT_UNIQUE
	duration = 30 SECONDS
	var/obj/item/rogueweapon/held_dagger

/datum/status_effect/buff/dagger_boost/on_creation(mob/living/new_owner, spd_boost)
	if(spd_boost)
		effectedstats[STATKEY_SPD] = spd_boost
	held_dagger = new_owner.get_active_held_item()
	. = ..()

/datum/status_effect/buff/dagger_boost/process()
	. = ..()

	var/mob/living/M = owner
	if(!M || QDELETED(M))
		qdel(src)
		return

	if(!istype(M.get_active_held_item(), held_dagger))
		M.remove_status_effect(/datum/status_effect/buff/dagger_boost)

// escalating buffs applied on bleed out tied to TRAIT_JOURNEYS_END, currently only used by mistwalker
/atom/movable/screen/alert/status_effect/buff/journey_ending
	name = "An end in sight..."
	desc = "Is this to be my story?"
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/journey_end
	name = "The chapter's closing."
	desc = "Treading the fine line of lyfe and death."
	icon_state = "buff"

/atom/movable/screen/alert/status_effect/buff/journey_end_final
	name = "The final act!"
	desc = "A death worthy of song!"
	icon_state = "buff"

/datum/status_effect/buff/journey_ending
	id = "journey_ending"
	alert_type = /atom/movable/screen/alert/status_effect/buff/journey_ending
	effectedstats = list(STATKEY_SPD = 1, STATKEY_CON = 2)
	duration = -1

/datum/status_effect/buff/journey_end
	id = "journey_end"
	alert_type = /atom/movable/screen/alert/status_effect/buff/journey_end
	effectedstats = list(STATKEY_STR = 2, STATKEY_SPD = 3, STATKEY_CON = 2)
	duration = -1

/datum/status_effect/buff/journey_end_final //takes ages for them to die to bloodloss, but they *do* die to it
	id = "journey_end_final"
	alert_type = /atom/movable/screen/alert/status_effect/buff/journey_end_final
	effectedstats = list(STATKEY_STR = 5, STATKEY_SPD = 6, STATKEY_CON = 3)
	duration = -1

/datum/status_effect/buff/journey_ending/on_apply()
	. = ..()
	to_chat(owner, span_warning("Clarity in the flow of blood and steel, measured, tempered."))

/datum/status_effect/buff/journey_end/on_apply()
	. = ..()
	examine_text = "<font color='#5454FF'>SUBJECTPRONOUN [owner.p_have(FALSE)] steadied [owner.p_their(FALSE)] resolve, clinging to fading embers!</font>"
	to_chat(owner, span_warning("Each breath burns in your lungs, doubt clawing at your very self."))

/datum/status_effect/buff/journey_end_final/on_apply()
	. = ..()
	examine_text = "<font color='#5454FF'>SUBJECTPRONOUN [owner.p_are(FALSE)] drawing from [owner.p_their(FALSE)] final reserves, pushing the body to its limits!</font>"
	to_chat(owner, span_warning("Numb fingers, blurred vision and a sense of serenity. Have you finally found a purpose?"))

/datum/status_effect/buff/journey_end_final/on_remove()
	. = ..()
	to_chat(owner, span_warning("Not yet, not here... your search continues."))

/datum/status_effect/buff/stagehands_silence
	id = "Stagehand"
	alert_type = /atom/movable/screen/alert/status_effect/buff/stagehands_silence
	duration = 20 MINUTES
	// this was supposed to only apply if you had less than 12 speed but it broke whenever other spd mods applied.
	// i couldnt fix it, unfortunately.
	// IF people use it to game just fucking remove it we cant have shiut in thjis codebase anymore
	effectedstats = list(STATKEY_SPD = 1)


/atom/movable/screen/alert/status_effect/buff/stagehands_silence
	name = "Stagehand's Silence"
	desc = "The slow quicken. My footsteps are quiet and I can move faster while sneaking."

/datum/status_effect/buff/stagehands_silence/on_apply()
	. = ..()
	to_chat(owner, span_warning("My footsteps feel lighter and quieter. What is that droning sound in my head...?"))
	// inspired by matthiosmuffle
	ADD_TRAIT(owner, TRAIT_SILENT_FOOTSTEPS, "xylixboon")
	ADD_TRAIT(owner, TRAIT_LIGHT_STEP, "xylixboon")


/datum/status_effect/buff/stagehands_silence/on_remove()
	. = ..()
	to_chat(owner, span_warning("The droning quiets. My footsteps are noisy, again."))
	REMOVE_TRAIT(owner, TRAIT_SILENT_FOOTSTEPS, "xylixboon")
	REMOVE_TRAIT(owner, TRAIT_LIGHT_STEP, "xylixboon")

/datum/status_effect/buff/transparent_eyeball
	id = "transparent_eyeball"
	alert_type = /atom/movable/screen/alert/status_effect/buff/transparent_eyeball
	duration = 20 MINUTES
	// this should hook into the scrying code rather than anything here
	// it just gives them less chance to break shit. thats it.

// https://www.youtube.com/watch?v=v_UvrYT26o4
// https://en.wikipedia.org/wiki/Transparent_eyeball
/atom/movable/screen/alert/status_effect/buff/transparent_eyeball
	name = "Transparent Eyeball"
	desc = "Nepolx's red surface has blessed me... I shall find it easier to use scrying orbs." + span_blue("\n...I AM NOTHING, I SEE ALL.")

/datum/status_effect/buff/transparent_eyeball/on_apply()
	. = ..()
	to_chat(owner, span_gamedeadsay("I feel unbound to my mortal coil. Scrying orbs will be easier to use for a time!"))

/datum/status_effect/buff/transparent_eyeball/on_remove()
	. = ..()
	to_chat(owner, span_gamedeadsay("I become one with myself, again..."))

/datum/status_effect/buff/hermes_trismegistus
	id = "hermes_trismegistus"
	alert_type = /atom/movable/screen/alert/status_effect/buff/hermes_trismegistus
	duration = 20 MINUTES
	var/original_skill = null // we need scope for the whole thing so this gotta b here and null
	var/gave_buff = FALSE

/atom/movable/screen/alert/status_effect/buff/hermes_trismegistus
	name = "Hermetick Blessing" // yes, hermetick. with a k.
	desc = "Looking at HERMES has given me a blessing of the Stars... written words begin to make more sense." // dont ask how this works its magic biyatch

/datum/status_effect/buff/hermes_trismegistus/on_apply()
	. = ..()
	if(owner)
		original_skill = owner.get_skill_level(/datum/skill/misc/reading) // cache it
		if(original_skill < SKILL_LEVEL_JOURNEYMAN)
			owner.adjust_skillrank(/datum/skill/misc/reading, 1, TRUE) // +1 reading. this technically lets u read if ur illtierate, ithink. idk. its cool, ok.
			gave_buff = TRUE

/datum/status_effect/buff/hermes_trismegistus/on_remove()
	. = ..()
	if(gave_buff) // because we ensure that the buff was actually given out, and due to the 0-3 scale of it, we can just
		owner.adjust_skillrank(/datum/skill/misc/reading, -1, TRUE) // -1 skill once it wears off and it (should) be fine.
		to_chat(owner, span_warning("The blessing of HERMES begins to wear off. The written word loses its meaning in my skull."))

//Artificer armor buff
/datum/status_effect/buff/artificerint
	id = "artificer_arcyne"
	alert_type = /atom/movable/screen/alert/status_effect/buff/artificerint
	effectedstats = list(STATKEY_INT = 3)

/atom/movable/screen/alert/status_effect/buff/artificerint
	name = "Artificer Arcyne"
	desc = "This armor fills me with arcyne power and knowledge."
	icon_state = "buff"

/datum/status_effect/buff/artificerstr
	id = "artificer_athletic"
	alert_type = /atom/movable/screen/alert/status_effect/buff/artificerstr
	effectedstats = list(STATKEY_STR = 2, STATKEY_WIL = 2)

/atom/movable/screen/alert/status_effect/buff/artificerstr
	name = "Artificer Athletic"
	desc = "This armor fills me with athletic power and strength."
	icon_state = "buff"

//construct buffing
/datum/status_effect/buff/windup
	id = "windup"
	alert_type = /atom/movable/screen/alert/status_effect/buff/windup
	effectedstats = list(STATKEY_SPD = 1, STATKEY_WIL = 1)
	duration = 45 MINUTES

/atom/movable/screen/alert/status_effect/buff/windup
	name = "Drill Windup"
	desc = "Malum's own drill has wound me up. I am faster, now."
	icon_state = "buff"

/datum/status_effect/buff/tuneup
	id = "tuneup"
	alert_type = /atom/movable/screen/alert/status_effect/buff/tuneup
	effectedstats = list(STATKEY_CON = 1, STATKEY_PER = 1)
	duration = 45 MINUTES

/atom/movable/screen/alert/status_effect/buff/tuneup
	name = "Wrench Tuneup"
	desc = "Malum's own wrench powers me. I can withstand more damage, now."
	icon_state = "buff"

#define PLAGUEBRINGER_FILTER "plaguebringer"

/datum/status_effect/plaguebringer
	id = "plaguebringer"
	var/outline_colour = "#2C4628"
	duration = 20 MINUTES
	tick_interval = -1
	examine_text = span_good("SUBJECTPRONOUN is emanating Rot!")
	alert_type = null

/datum/status_effect/plaguebringer/on_apply()
	. = ..()

	owner.visible_message(span_userdanger("A putrid stench of rot from [owner] overwhelms your senses!"))

	var/filter = owner.get_filter(PLAGUEBRINGER_FILTER)
	if(!filter)
		owner.add_filter(PLAGUEBRINGER_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 2))

	var/mutable_appearance/effect = mutable_appearance('icons/effects/effects.dmi', "curse", -JOYBRINGER_LAYER, alpha = 128)
	effect.appearance_flags = RESET_COLOR
	effect.blend_mode = BLEND_ADD
	effect.color = "#2C4628"

	owner.overlays_standing[PLAGUEBRINGER_FILTER] = effect
	owner.apply_overlay(PLAGUEBRINGER_FILTER)
	ADD_TRAIT(owner, TRAIT_CRITICAL_WEAKNESS, TRAIT_RITUAL)

	RegisterSignal(owner, COMSIG_LIVING_LIFE, PROC_REF(on_life))

/datum/status_effect/plaguebringer/on_remove()
	. = ..()

	owner.remove_filter(PLAGUEBRINGER_FILTER)
	owner.remove_overlay(PLAGUEBRINGER_FILTER)

	REMOVE_TRAIT(owner, TRAIT_CRITICAL_WEAKNESS, TRAIT_RITUAL)

	UnregisterSignal(owner, COMSIG_LIVING_LIFE)

/datum/status_effect/plaguebringer/proc/on_life()
	SIGNAL_HANDLER

	for(var/mob/living/mob in get_hearers_in_view(2, owner))
		if(HAS_TRAIT(mob, TRAIT_PSYDONITE) || HAS_TRAIT(mob, TRAIT_UNFORGIVABLE) || HAS_TRAIT(mob, TRAIT_CABAL) || HAS_TRAIT(mob, TRAIT_HORDE) || HAS_TRAIT(mob, TRAIT_FREEMAN) || HAS_TRAIT(mob, TRAIT_CRACKHEAD))
			continue

		mob.apply_status_effect(/datum/status_effect/buff/fortify)

#undef PLAGUEBRINGER_FILTER


#define NECRACON_FILTER "necra_consecration"
#define NECRACON_TIER_NORMAL 2
#define NECRACON_TIER_EXPERT 3
#define NECRACON_TIER_MASTER 4


/datum/status_effect/buff/necran_consecration
	id = "necra_consecrate"
	alert_type = /atom/movable/screen/alert/status_effect/buff/necra_consecrate
	effectedstats = list(STATKEY_CON = 1)
	var/outline_colour ="#929186" // A dull grey.
	var/tier = 2
	duration = 3 SECONDS

/datum/status_effect/buff/necran_consecration/on_creation(mob/living/new_owner, newtier)
	if(newtier > NECRACON_TIER_NORMAL)
		tier = newtier
	. = ..()

/datum/status_effect/buff/necran_consecration/refresh()
	. = ..()
	var/bluerestore = 0
	if(HAS_TRAIT(owner, TRAIT_DNR))
		bluerestore += 5
	switch(tier)
		if(NECRACON_TIER_NORMAL)
			bluerestore += 5
		if(NECRACON_TIER_EXPERT)
			bluerestore += 8
		if(NECRACON_TIER_MASTER)
			bluerestore += 10
	owner.energy_add(bluerestore)

/datum/status_effect/buff/necran_consecration/on_apply()
	. = ..()

	var/bluerestore = 0
	if(HAS_TRAIT(owner, TRAIT_DNR))
		bluerestore += 5
	switch(tier)
		if(NECRACON_TIER_NORMAL)
			bluerestore += 5
		if(NECRACON_TIER_EXPERT)
			bluerestore += 8
		if(NECRACON_TIER_MASTER)
			bluerestore += 10
	owner.energy_add(bluerestore)

	var/filter = owner.get_filter(NECRACON_FILTER)
	if (!filter)
		owner.add_filter(NECRACON_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))
	ADD_TRAIT(owner, TRAIT_ADRENALINE_RUSH, TRAIT_NECRACON)
	if(tier > NECRACON_TIER_NORMAL)	//expert
		ADD_TRAIT(owner, TRAIT_FORTITUDE, TRAIT_NECRACON)
		if(HAS_TRAIT(owner, TRAIT_DNR))
			owner.change_stat(STATKEY_PER, 3)
	if(tier > NECRACON_TIER_EXPERT && HAS_TRAIT(owner, TRAIT_DNR))	//master+
		ADD_TRAIT(owner, TRAIT_NOPAIN, TRAIT_NECRACON)

/datum/status_effect/buff/necran_consecration/on_remove()
	. = ..()
	owner.remove_filter(NECRACON_FILTER)
	REMOVE_TRAIT(owner, TRAIT_ADRENALINE_RUSH, TRAIT_NECRACON)
	if(tier > NECRACON_TIER_NORMAL)
		REMOVE_TRAIT(owner, TRAIT_FORTITUDE, TRAIT_NECRACON)
		if(HAS_TRAIT(owner, TRAIT_DNR))
			owner.change_stat(STATKEY_PER, -3)
	if(tier > NECRACON_TIER_EXPERT)
		REMOVE_TRAIT(owner, TRAIT_NOPAIN, TRAIT_NECRACON)


/atom/movable/screen/alert/status_effect/buff/necra_consecrate
	name = "Necra's Blessed Consecration"
	desc = "Upon this ground, I hold firm. Upon this ground, Her will guides me true. Upon this ground, I will send them back to Her waiting grasp."
	icon_state = "buff"

#undef NECRACON_FILTER
#undef NECRACON_TIER_NORMAL
#undef NECRACON_TIER_EXPERT
#undef NECRACON_TIER_MASTER

#define EORANAURA_FILTER "eoranaura"

/datum/status_effect/eoranaura
	id = "eoranaura"
	var/outline_colour = "#EEBBBB"
	duration = 20 MINUTES
	tick_interval = -1
	examine_text = span_good("SUBJECTPRONOUN is bathed in Eora's Light!")
	alert_type = null

/datum/status_effect/eoranaura/on_apply()
	. = ..()

	owner.visible_message(span_userdanger("A tide of Eoran light surges from [owner], it fills you with peace and hope!"))

	var/filter = owner.get_filter(EORANAURA_FILTER)
	if(!filter)
		owner.add_filter(EORANAURA_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 2))

	var/mutable_appearance/effect = mutable_appearance('icons/effects/effects.dmi', "curse", -JOYBRINGER_LAYER, alpha = 128)
	effect.appearance_flags = RESET_COLOR
	effect.blend_mode = BLEND_ADD
	effect.color = "#EEBBBB"

	owner.overlays_standing[EORANAURA_FILTER] = effect
	owner.apply_overlay(EORANAURA_FILTER)
	ADD_TRAIT(owner, TRAIT_CRITICAL_WEAKNESS, TRAIT_RITUAL)

	RegisterSignal(owner, COMSIG_LIVING_LIFE, PROC_REF(on_life))

/datum/status_effect/eoranaura/on_remove()
	. = ..()

	owner.remove_filter(EORANAURA_FILTER)
	owner.remove_overlay(EORANAURA_FILTER)
	REMOVE_TRAIT(owner, TRAIT_CRITICAL_WEAKNESS, TRAIT_RITUAL)

	UnregisterSignal(owner, COMSIG_LIVING_LIFE)

/datum/status_effect/eoranaura/proc/on_life()
	SIGNAL_HANDLER

	for(var/mob/living/mob in get_hearers_in_view(2, owner))
		if(HAS_TRAIT(mob,	TRAIT_PSYDONITE) || HAS_TRAIT(mob,	TRAIT_UNFORGIVABLE))
			continue

		mob.apply_status_effect(/datum/status_effect/eora_blessing)

#undef EORANAURA_FILTER

#define INVIGORATION_FILTER "invigoration_filter"

/atom/movable/screen/alert/status_effect/buff/invigoration
	name = "Invigoration"
	desc = "My energy is being replenished."
	icon_state = "buff"

/datum/status_effect/buff/invigoration
	id = "invigoration"
	alert_type = /atom/movable/screen/alert/status_effect/buff/invigoration
	duration = 10 SECONDS
	var/outline_colour = "#3a86ff"
	var/energy_per_tick = 0
	var/total_to_restore = 0
	var/currently_restored = 0
	/// Missing energy percentage to restore
	var/restore_percent_missing = 34
	/// Minimum safety floor percentage to restore
	var/min_restore_percent = 20

/datum/status_effect/buff/invigoration/on_creation(mob/living/new_owner, set_duration, set_restore_missing, set_min_restore)
	// Respect custom overrides passed in, otherwise fall back to path variables
	if(set_duration)
		duration = set_duration
	if(set_restore_missing)
		restore_percent_missing = set_restore_missing
	if(set_min_restore)
		min_restore_percent = set_min_restore

	var/missing_energy = new_owner.max_energy - new_owner.energy
	var/percent_missing = (missing_energy / new_owner.max_energy) * 100
	var/percent_missing_percent = percent_missing * (restore_percent_missing / 100)

	// Either the calculated missing % or the minimum safety floor
	var/restore_target_percent = max(percent_missing_percent, min_restore_percent)

	// Total amount we want to restore over the whole duration
	total_to_restore = (restore_target_percent / 100) * new_owner.max_energy

	// Divide that total by the number of ticks
	var/tick_interval = 1 SECONDS
	var/num_ticks = max(round(duration / tick_interval), 1)
	energy_per_tick = total_to_restore / num_ticks

	return ..()

/datum/status_effect/buff/invigoration/on_apply()
	owner.add_filter(INVIGORATION_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 80, "size" = 1))
	to_chat(owner, span_notice("A surge of energy begins to circulate through my body!"))
	return TRUE

/datum/status_effect/buff/invigoration/tick()
	if(!owner || owner.stat == DEAD)
		return
	// Safety measure, this shouldn't ever result in 0 but you never know.
	var/to_add = min(energy_per_tick, total_to_restore - currently_restored)
	if(to_add <= 0)
		return
	var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
	H.color = outline_colour
	owner.energy_add(to_add)
	currently_restored += to_add

/datum/status_effect/buff/invigoration/on_remove()
	// Compensate for lag skipping ticks
	// Turns out about 20% of all ticks are skipped on status effects, help.
	// How are we even balancing stuff right :sob:
	var/remainder = total_to_restore - currently_restored
	if(remainder > 0 && owner && owner.stat != DEAD)
		owner.energy_add(remainder)
		var/obj/effect/temp_visual/heal/H = new /obj/effect/temp_visual/heal_rogue(get_turf(owner))
		H.color = outline_colour

	owner.remove_filter(INVIGORATION_FILTER)
	return ..()

#undef INVIGORATION_FILTER


//overclock buff for prosthetics
/atom/movable/screen/alert/status_effect/buff/overclock
	name = "Overclocked"
	desc = "You are pushing your prosthetics to their limits. But you may break something..."
	icon_state = "buff"

/datum/status_effect/buff/overclock
	id = "overclock"
	alert_type = /atom/movable/screen/alert/status_effect/buff/overclock
	duration = 2 MINUTES
	status_type = STATUS_EFFECT_REPLACE

/datum/status_effect/buff/overclock/on_creation(mob/living/new_owner, prosthetic_arms, prosthetic_legs)
	effectedstats = list()
	if(prosthetic_arms > 0)
		effectedstats[STATKEY_STR] = prosthetic_arms
	if(prosthetic_legs > 0)
		effectedstats[STATKEY_SPD] = prosthetic_legs
	return ..()

/datum/status_effect/buff/overclock/on_apply()
	. = ..()
	to_chat(owner, span_warning("The internals of my prosthetics wind up faster, vibrating as they work harder for a little while."))

/datum/status_effect/buff/overclock/on_remove()
	. = ..()
	to_chat(owner, span_notice("I feel the hum of my prosthetics slow down, they need time to recharge."))

//visual effects 4 skeles

#define SAPPERGLOW_FILTER "sapper_exploding_glow"
/atom/movable/screen/alert/status_effect/buff/sapper_exploding
	name = "Violently Overcharging"
	desc = "I am about to give my lyfe and vessel up for my Exarch to level the obstructions of Progress! ZIZO! ZIZO! ZIZO!"
	icon_state = "zizospite"

/datum/status_effect/buff/sapper_exploding // Hey did u follow us from ritualcircles? Cool, okay this stuff is pretty simple yeah? Most ritual circles use some sort of status effects to get their effects ez.
	id = "sapper_exploding"
	alert_type = /atom/movable/screen/alert/status_effect/buff/sapper_exploding
	duration = -1 //does it matter, we're gonna gib
	status_type = STATUS_EFFECT_REFRESH
	effectedstats = list(STATKEY_CON = -2) // Makes them, easier to decapitate and such, downside. THIS IS GOING TO FUCKING HURT IF THEY POP IT OFF!
	examine_text = "SUBJECTPRONOUN violently glows with POTENT magicka, they're going to explode!"
	var/list/mobs_affected
	var/obj/effect/dummy/lighting_obj/moblight/mob_light_obj
	var/outline_colour = "#ff0000" //evil fucking color, get awae!

/datum/status_effect/buff/sapper_exploding/on_apply()
	. = ..()
	if (!.)
		return
	var/filter = owner.get_filter(SAPPERGLOW_FILTER)
	if (!filter)
		owner.add_filter(SAPPERGLOW_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 60, "size" = 2))

	if(!mob_light_obj || QDELETED(mob_light_obj))
		mob_light_obj = owner.mob_light("#ff0000", 5, 2)
	else
		mob_light_obj.set_light(5, null, 2, l_color = "#ff0000")

	return TRUE

#undef SAPPERGLOW_FILTER
