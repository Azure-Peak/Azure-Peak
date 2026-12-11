//I am not copypasting it across every single miracle, sorry chud
/datum/action/cooldown/spell/undivided
	background_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon = 'icons/mob/actions/undividedmiracles.dmi'
	spell_color = PATRON_COLOR_UNDIVIDED

	ignore_armor_penalty = TRUE

	attunement_school = null

	primary_resource_type = SPELL_COST_DEVOTION

	secondary_resource_type = SPELL_COST_STAMINA

	has_visual_effects = FALSE
	spell_impact_intensity = SPELL_IMPACT_NONE

	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_tier = 0

	point_cost = 0

	required_items = list(/obj/item/clothing/neck/roguetown/psicross/undivided, /obj/item/clothing/neck/roguetown/psicross/silver/undivided)

/////////////////////////////////////////
// T0 - Enkindle - Undivided Ignition. //
/////////////////////////////////////////

/datum/action/cooldown/spell/miracle/ignition/undivided
	name = "Enkindle"
	background_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon_state = "enkindle"
	spell_color = PATRON_COLOR_UNDIVIDED

	primary_resource_cost = SPELLCOST_MIRACLE_MINOR + 5

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE + 5

	cooldown_time = 6 SECONDS

	required_items = list(/obj/item/clothing/neck/roguetown/psicross/undivided, /obj/item/clothing/neck/roguetown/psicross/silver/undivided)

//////////////////////////////////////////////////////////////////////////////////
// T0 - Recuperation - Restore ENERGY to a target and provide restoration buff. //
//////////////////////////////////////////////////////////////////////////////////
//Malum + Pestra

/datum/action/cooldown/spell/undivided/recuperation
	name = "Recuperation"
	desc = "Restores the targets Energy and provides brief regeneration to it. Twice as effective on target other than yourself."
	mechanics_desc = "Affects living targets within 7 tiles. Casting on yourself immediately restores 50 Energy per Holy-skill level. Casting on someone else restores 200 Energy per level and costs you 100 Energy per level; you need more than 100 Energy to do this. The target then continues to regain 5 Energy periodically for 10 seconds, or 20 seconds if you cast it on someone else. This regeneration lasts twice as long outside Combat Mode. Higher Holy skill continues to increase the immediate restoration."
	fluff_desc = "Behind every great work is a hard-working master, diligent and patient yet not immune from intricacies of lyfe. Even Malum has once fallen to such after losing His hammer, exhausted and weak he was nursed back to health by Pestra so that even he may continue on. Now Their shared gift fuels the forges of Psydonia for no great work shall go unfinished so long as They maintain vigil."
	button_icon_state = "calming_respite"
	sound = 'sound/magic/undivided_recuperation.ogg'
	glow_intensity = GLOW_INTENSITY_LOW

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR - 10

	secondary_resource_cost = SPELLCOST_CANTRIP

	//invocations = list("Setzt euer großartiges Werk fort.") //(Continue your great work/s)
	invocation_type = INVOCATION_NONE

	charge_required = TRUE
	charge_time = 1 SECONDS
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_sound = 'sound/magic/holycharging.ogg'
	cooldown_time = 2 MINUTES

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/undivided/recuperation/cast(atom/cast_on)
	. = ..()
	var/const/energytoregen = 100

	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if (!isliving(spelltarget))
		to_chat(owner, span_warning("You can only cast this on living beings."))
		return FALSE
	if (spelltarget == H)
		spelltarget.energy_add((energytoregen * (owner.get_skill_level(associated_skill))) / 2)//You only get half
		spelltarget.apply_status_effect(/datum/status_effect/buff/recuperation)
		show_visible_message(owner, "<font color='cyan'>As [owner] intones the incantation, vibrant flames swirl around them.", "<font color='cyan'>As you intone the incantation, vibrant flames swirl around you. You feel refreshed.")
	else if (H.energy > (energytoregen))
		owner.energy_add(-(energytoregen * (owner.get_skill_level(associated_skill))))
		spelltarget.energy_add((energytoregen * (owner.get_skill_level(associated_skill))) * 2)
		spelltarget.apply_status_effect(/datum/status_effect/buff/recuperation/other)
		show_visible_message(spelltarget, "<font color='cyan'>As [owner] intones the incantation, vibrant flames swirl around them, a dance of energy flowing towards [spelltarget].", "<font color='cyan'>As [owner] intones the incantation, vibrant flames swirl around them, a dance of energy flowing towards you. You feel refreshed.")

/atom/movable/screen/alert/status_effect/buff/recuperation
	name = "Recuperation"
	desc = "A brief respite for my ailments."
	icon_state = "recuperation"

#define RECUPERATION_BASE_FILTER "recuperation"

/datum/status_effect/buff/recuperation
	id = "recuperation"
	alert_type = /atom/movable/screen/alert/status_effect/buff/recuperation
	duration = 10 SECONDS
	var/healing_on_tick = 5
	var/outline_colour = "#2e8d8d"

/datum/status_effect/buff/recuperation/other
	duration = 20 SECONDS

/datum/status_effect/buff/recuperation/on_apply()
	var/filter = owner.get_filter(RECUPERATION_BASE_FILTER)
	if (!filter)
		owner.add_filter(RECUPERATION_BASE_FILTER, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 90, "size" = 1))
	return TRUE

/datum/status_effect/buff/recuperation/tick()
	if(HAS_TRAIT(owner, TRAIT_IRONMAN))
		return
	var/stamheal = healing_on_tick
	if(!owner.cmode)
		stamheal *= 2
	owner.energy_add(stamheal)

/datum/status_effect/buff/recuperation/on_remove()
	owner.remove_filter(RECUPERATION_BASE_FILTER)

#undef RECUPERATION_BASE_FILTER
////////////////////////////////////////////////////////////////////////////////////////////////////////////
// T1 - Twinned Gaze - Removes vision cone for duration as well grants night vision on high enough level. //
////////////////////////////////////////////////////////////////////////////////////////////////////////////
//Astrata + Noc

/datum/action/cooldown/spell/undivided/twinned_gaze
	name = "Twinned Gaze"
	desc = "Removes the limit on your vision, letting you see behind you for a time, as well varying degrees of night vision. Duration & Darksight scales off holy skill and time of dae."
	mechanics_desc = "Removes the limit of your forward vision so you can see around you. It lasts 20 seconds per Holy-skill level and lasts twice as long during daytime or at night. Apprentice Holy skill grants Darkvision, letting you see in the dark; above Expert, you gain the stronger Nightvision. No other effect improves with skill."
	fluff_desc = "Astrata's gift altered by Noc's meddling piercing through dae and nite with ease, rival siblings sharing Their powers to lowly mortals in hopes that they succeed in their duty."
	button_icon_state = "twinned_gaze"
	sound = 'sound/magic/undivided_bless.ogg'
	glow_intensity = 0

	click_to_activate = FALSE

	primary_resource_cost = SPELLCOST_MIRACLE + 5 //Undivided miracles ALWAYS cost more

	secondary_resource_cost = SPELLCOST_UTILITY_BUFF

	invocations = list("Grant your sight unto me.") //list("Zwillingslichter, leitet meinen Blick.")//(Twin lights, guide my gaze)
	invocation_type = INVOCATION_WHISPER

	charge_required = FALSE
	cooldown_time = 3 MINUTES

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/undivided/twinned_gaze/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	var/skill_level = H.get_skill_level(associated_skill)
	H.apply_status_effect(/datum/status_effect/buff/twinned_gaze, skill_level)
	return TRUE

/atom/movable/screen/alert/status_effect/buff/twinned_gaze
	name = "Twinned Gaze"
	desc = "They grant me clarity, allowing me to see evil clearly."
	icon_state = "twinned_gaze"

/datum/status_effect/buff/twinned_gaze
	id = "twinnedgaze"
	alert_type = /atom/movable/screen/alert/status_effect/buff/twinned_gaze
	duration = 40 SECONDS
	var/skill_level = 0
	status_type = STATUS_EFFECT_REPLACE

/datum/status_effect/buff/twinned_gaze/on_creation(mob/living/new_owner, slevel)
	// Only store skill level here
	skill_level = slevel
	.=..()

/datum/status_effect/buff/twinned_gaze/on_apply()
	// Reset base values because the miracle can
	// now actually be recast at high enough skill and during day time
	// This is a safeguard because buff code makes my head hurt
	duration = 20 SECONDS


	if(skill_level > SKILL_LEVEL_EXPERT)
		ADD_TRAIT(owner, TRAIT_NITEVISION, TRAIT_GAZE)
	else if(skill_level >= SKILL_LEVEL_APPRENTICE)
		ADD_TRAIT(owner, TRAIT_DARKVISION, TRAIT_GAZE)

	if(GLOB.tod == "day" || GLOB.tod == "night")
		duration *= 2

	duration *= skill_level

	if(ishuman(owner))
		var/mob/living/carbon/human/H = owner
		H.viewcone_override = TRUE
		H.hide_cone()
		H.update_cone_show()

	return ..()

/datum/status_effect/buff/twinned_gaze/on_remove()
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/H = owner
		H.viewcone_override = FALSE
		H.hide_cone()
		H.update_cone_show()
	if(HAS_TRAIT(owner, TRAIT_NITEVISION))
		REMOVE_TRAIT(owner, TRAIT_NITEVISION, TRAIT_GAZE)
	else
		REMOVE_TRAIT(owner, TRAIT_DARKVISION, TRAIT_GAZE)

////////////////////////////////////////////////////////////
// T2 - Divine Inspiration - Select your pack of miracles.//
////////////////////////////////////////////////////////////

/datum/action/cooldown/spell/undivided/undivided_spellpack
	name = "Divine Inspiration"
	desc = "Allows you to pick out 2 miracles from three different sets - Generalist, Acolyte, Templar."
	mechanics_desc = "Choose one bundle of Miracles: Generalists choose from 3 options, while Acolytes and Templars choose from 2. Miracles you already know are not offered. Holy skill does not change the choices."
	fluff_desc = "They protect against the encroaching darkness, when He abandoned us we wept a thousand tears in His name. They liberated us from the sorrow, gave us a path to absolution denied to us - for this we will be grateful and obedient to Their machinations."
	button_icon_state = "inspiration"
	sound = 'sound/magic/undivided_bless.ogg'
	glow_intensity = 0

	click_to_activate = FALSE
	primary_resource_cost = SPELLCOST_MIRACLE
	secondary_resource_cost = SPELLCOST_UTILITY_BUFF
	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 5 SECONDS
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	/// var we use to flag we are currently choosing a bundle.
	var/choosing_bundle = FALSE
	var/chosen_bundle
	var/list/miracle_generalist_bundle = list(
		/datum/action/cooldown/spell/darkvision/undivided::name		=/datum/action/cooldown/spell/darkvision/undivided,
		/datum/action/cooldown/spell/noc/invisibility::name			=/datum/action/cooldown/spell/noc/invisibility,
		/datum/action/cooldown/spell/noc/enlightenment::name		=/datum/action/cooldown/spell/noc/enlightenment,
		/obj/effect/proc_holder/spell/invoked/diagnose::name		=/obj/effect/proc_holder/spell/invoked/diagnose,
		/obj/effect/proc_holder/spell/invoked/bless_food::name		=/obj/effect/proc_holder/spell/invoked/bless_food,
		/datum/action/cooldown/spell/arcyne_forge/miracle::name		=/datum/action/cooldown/spell/arcyne_forge/miracle,
	)
	var/list/miracle_acolyte_bundle = list(
		/datum/action/cooldown/spell/miracle/fortify::name			=/datum/action/cooldown/spell/miracle/fortify,
		/obj/effect/proc_holder/spell/invoked/abyssheal::name		=/obj/effect/proc_holder/spell/invoked/abyssheal,
		/obj/effect/proc_holder/spell/invoked/eora_blessing::name	=/obj/effect/proc_holder/spell/invoked/eora_blessing,
		/obj/effect/proc_holder/spell/targeted/blesscrop::name		=/obj/effect/proc_holder/spell/targeted/blesscrop,
	)
	var/list/miracle_templar_bundle = list(
		/datum/action/cooldown/spell/projectile/sacred_flame::name	=/datum/action/cooldown/spell/projectile/sacred_flame,
		/datum/action/cooldown/spell/ravox/withstand::name			=/datum/action/cooldown/spell/ravox/withstand,
		/obj/effect/proc_holder/spell/invoked/vendetta::name		=/obj/effect/proc_holder/spell/invoked/vendetta,
		/datum/action/cooldown/spell/malum/hammerfall::name			=/datum/action/cooldown/spell/malum/hammerfall,
	)

/datum/action/cooldown/spell/undivided/undivided_spellpack/cast(atom/cast_on)
	. = ..()

	if(choosing_bundle)
		return FALSE
	var/choice = chosen_bundle
	if(!chosen_bundle)
		choosing_bundle = TRUE
		choice = alert(owner, "What type of miracles did the Divines bless you with?", "CHOOSE PATH", "Generalist", "Acolyte", "Templar")
		chosen_bundle = choice
		choosing_bundle = FALSE
	switch(choice)
		if("Generalist")
			add_spells(owner, miracle_generalist_bundle, choice_count = 3)
			owner.mind?.RemoveSpell(src.type)
			return TRUE
		if("Acolyte")
			add_spells(owner, miracle_acolyte_bundle, choice_count = 2)
			owner.mind?.RemoveSpell(src.type)
			return TRUE
		if("Templar")
			add_spells(owner, miracle_templar_bundle, choice_count = 2)
			owner.mind?.RemoveSpell(src.type)
			return TRUE
	return FALSE

/datum/action/cooldown/spell/undivided/undivided_spellpack/proc/add_spells(mob/owner, list/spells, choice_count = 1, grant_all = FALSE)
	for(var/spell_type in spells)
		if(owner?.mind.has_spell(spells[spell_type]))
			spells.Remove(spell_type)
	if(!grant_all)
		var/choice_count_visual = choice_count
		for(var/i in 1 to choice_count)
			var/choice = tgui_input_list(owner, "Choose a spell! Choices remaining: [choice_count_visual]", "make your choice", spells)
			if(!isnull(choice))
				var/picked_spell = spells[choice]
				var/obj/effect/proc_holder/spell/new_spell = new picked_spell
				owner?.mind.AddSpell(new_spell)
				choice_count_visual--
				spells.Remove(choice)
	else
		for(var/spell_type in spells)
			var/obj/effect/proc_holder/spell/new_spell = new spell_type
			owner?.mind.AddSpell(new_spell)
	if(!length(spells))
		owner.mind?.RemoveSpell(src.type)

////////////////////////////////////////////////////////////
// T3 - Perseverance- Seal wounds and calm down a person. //
////////////////////////////////////////////////////////////
//Ravox + Eora

/datum/action/cooldown/spell/undivided/perseverance
	name = "Perseverance"
	desc = "Slow down the bleed rate, increase clotting speed and decrease pain of wounds on a targeted limb, as well giving slight stress reduction to living beings."
	mechanics_desc = "Targets a living being within 5 tiles and treats the selected limb. It reduces pain from each wound according to the caster's Holy skill, but never below the pain that remains after the wound is sewn. Bleeding is reduced to the wound's clotting threshold. A target with a mind also loses 4 stress for 2 minutes. Higher Holy skill continues to affect the pain reduction."
	fluff_desc = "Born of an union between compassion of Eora and persistence of Ravox, the couple heeds pleas of dying warriors as well the innocents lost to ravages of war offering them but a mote of respite and chance at lyfe."
	button_icon_state = "perseverance"
	sound = 'sound/magic/undivided_perserverance.ogg'
	glow_intensity = GLOW_INTENSITY_MEDIUM

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND - 2
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR + 10

	secondary_resource_cost = SPELLCOST_STAT_BUFF - 5

	invocations = list("Falter not before evyl!") //list("Die Götter fordern dich auf weiterzukämpfen!") //("The gods demand you to fight on!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	charge_time = 1 SECONDS
	hold_drain = 0
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_sound = 'sound/magic/holycharging.ogg'
	cooldown_time = 2 MINUTES

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/undivided/perseverance/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/mob/living/spelltarget = cast_on

	var/woundpain_modifier = (0.15 + (0.1 * (owner.get_skill_level(associated_skill))))

	if (!isliving(spelltarget))
		to_chat(owner, span_warning("You can only cast this on living beings."))
		return FALSE
	else
		spelltarget.visible_message(span_undivided("Warmth radiates from [spelltarget] as their wounds seal over!"), span_undivided("The pain from my wounds fade as warmth radiates from my soul!"))
		if(iscarbon(spelltarget))
			var/mob/living/carbon/C = spelltarget
			var/obj/item/bodypart/affecting = C.get_bodypart(check_zone(owner.zone_selected))
			if(spelltarget.mind)
				spelltarget.add_stress(/datum/stressevent/perseverance)
			if(affecting)
				for(var/datum/wound/bleeder in affecting.wounds)
					bleeder.woundpain = max(bleeder.sewn_woundpain, bleeder.woundpain * woundpain_modifier)
					if(!isnull(bleeder.clotting_threshold) && bleeder.bleed_rate > bleeder.clotting_threshold)
						var/difference = bleeder.bleed_rate - bleeder.clotting_threshold
						bleeder.set_bleed_rate(max(bleeder.clotting_threshold, bleeder.bleed_rate - difference))
				return TRUE
		else if(HAS_TRAIT(spelltarget, TRAIT_SIMPLE_WOUNDS))
			for(var/datum/wound/bleeder in spelltarget.simple_wounds)
				bleeder.woundpain = max(bleeder.sewn_woundpain, bleeder.woundpain * woundpain_modifier)
				if(!isnull(bleeder.clotting_threshold) && bleeder.bleed_rate > bleeder.clotting_threshold)
					var/difference = bleeder.bleed_rate - bleeder.clotting_threshold
					bleeder.set_bleed_rate(max(bleeder.clotting_threshold, bleeder.bleed_rate - difference))
				return TRUE

/datum/stressevent/perseverance
	timer = 2 MINUTES
	stressadd = -4 //Should be enough to offset the bleed
	desc = span_undivided("A mere respite from the horrors.")

/////////////////////////////////////////////////////////////////////////////////////////////////////
// T3 - Gallows Humor - Moodnuke a target with any negative stress being double for quite a while. //
/////////////////////////////////////////////////////////////////////////////////////////////////////
//Necra + Xylix

/datum/action/cooldown/spell/projectile/gallows_humor
	name = "Gallows Humor"
	desc = "Share a terrible secret of lyfe with your target stressing them out. Mindless creechers get immobilized for 5 seconds."
	mechanics_desc = "Fires a projectile at a target up to 7 tiles away. A living target with a mind gains 6 stress for 5 minutes and a bad mood for 2 minutes; that target cannot be affected again until the bad mood ends. A mindless living target is immobilized for 5 seconds instead. Anti-magic blocks the spell, and Holy skill does not improve it."
	fluff_desc = "Psydonia is a place of many joys but underneath the facade lies true terror, lying in wait for another to stumble upon it. During his antics in the underworld Xylix stumbled upon one such horror, deep within realm of Necra laid great archive from times of Psydon filled to the brim with knowledge not meant for the eyes of mortals. Ignoring warnings given by Noc he bestowed such a gift towards his followers in hopes they use it well, for one only underestimates the poet once."
	background_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon_state = "gallows"
	spell_color = PATRON_COLOR_UNDIVIDED
	glow_intensity = GLOW_INTENSITY_LOW

	projectile_type = /obj/projectile/magic/gallows
	cast_range = SPELL_RANGE_GROUND

	primary_resource_type = SPELL_COST_DEVOTION
	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	secondary_resource_type = SPELL_COST_STAMINA
	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_SHOUT
	invocations = list("Terror reigns!")

	charge_required = TRUE
	weapon_cast_penalized = FALSE
	charge_time = CHARGETIME_POKE
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	cooldown_time = 1 MINUTES

	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_flags = SPELL_PSYDON
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	ignore_armor_penalty = TRUE
	attunement_school = null

	spell_tier = 0
	point_cost = 0

	required_items = list(/obj/item/clothing/neck/roguetown/psicross/undivided, /obj/item/clothing/neck/roguetown/psicross/silver/undivided)

/datum/action/cooldown/spell/projectile/gallows_humor/cast(atom/cast_on)
	var/mob/living/carbon/human/H = owner
	if(!ishuman(H))
		return
	. = ..()

// ---- Projectile ----

/obj/projectile/magic/gallows
	name = "terror note"
	icon = 'icons/obj/magic_projectiles.dmi'
	icon_state = "gallows"
	damage = 0
	nodamage = TRUE
	range = 8
	hitsound = 'sound/magic/undivided_gallows.ogg'
	guard_deflectable = TRUE
	expose_caster_on_deflect = TRUE

/obj/projectile/magic/gallows/on_hit(target, blocked = FALSE)
	if(ismob(target))
		var/mob/living/M = target
		if(M.anti_magic_check(TRUE, TRUE))
			visible_message(span_warning("[src] fizzles on contact with [target]!"))
			playsound(get_turf(target), 'sound/magic/magic_nulled.ogg', 100)
			qdel(src)
			return BULLET_ACT_BLOCK
		if(!M.mind)
			M.Immobilize(5 SECONDS)
			M.emote("cry", forced = TRUE)
			qdel(src)
			return TRUE
		if(M.has_status_effect(/datum/status_effect/debuff/gallowshumor))
			visible_message(span_warning("They already heard this one!"))
			qdel(src)
			return BULLET_ACT_BLOCK
		M.apply_status_effect(/datum/status_effect/debuff/gallowshumor)
		M.add_stress(/datum/stressevent/gallowshumor)
		playsound(get_turf(target), hitsound, 60, TRUE)
	return ..()

/datum/status_effect/debuff/gallowshumor
	id = "gallowshumor"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/gallowshumor
	duration = 2 MINUTES

/atom/movable/screen/alert/status_effect/debuff/gallowshumor
	name = "Gallows Humor"
	desc = "<span class='warning'>THAT CHILLED ME TO MY CORE!</span>\n"
	icon_state = "gallows"

/datum/stressevent/gallowshumor
	timer = 5 MINUTES
	stressadd = 6 //Hop Tuah
	desc = span_undivided("NO NO NO!")

/datum/status_effect/debuff/gallowshumor/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_BAD_MOOD, TRAIT_MIRACLE)
	owner.update_stress()

/datum/status_effect/debuff/gallowshumor/on_remove()
	REMOVE_TRAIT(owner, TRAIT_BAD_MOOD, TRAIT_MIRACLE)
	owner.update_stress()
	return ..()

//////////////////////
// T4 - Ten United  //
//////////////////////

/datum/action/cooldown/spell/undivided/undivided_battlecry
	name = "Ten United"
	desc = "Rally the faithful to fight by your side, providing a buff (CONSTITUTION 2, WILLPOWER 2, FORTUNE 4) to Divine worshippers and prevents Panic/Heart attacks."
	mechanics_desc = "For 3 minutes, Divine-patron followers within 4 tiles gain 2 Constitution, 2 Willpower, and 4 Luck. They also become Rallied, which prevents panic and heart attacks. You gain Guiding Light for 3 minutes, adding 1 Luck. Holy skill does not improve the effect."
	fluff_desc = "From one whole they were created, molded by each other into the beings they are now, alone they would wither away and die by encroaching darkness."
	button_icon_state = "united"
	sound = 'sound/magic/battle_cry_undivided.ogg'
	glow_intensity = GLOW_INTENSITY_VERY_HIGH

	click_to_activate = FALSE
	cast_range = SPELL_RANGE_AURA

	primary_resource_type = SPELL_COST_DEVOTION
	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR + 40

	secondary_resource_type = SPELL_COST_STAMINA
	secondary_resource_cost = SPELLCOST_STAT_BUFF + 20

	invocations = list("United we stand, together we fall!")
	invocation_type = INVOCATION_SHOUT

	charge_required = TRUE
	charge_time = 1 SECONDS
	charge_slowdown = 1
	charge_swingdelay_type = SWINGDELAY_PENALTY
	cooldown_time = 10 MINUTES

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/undivided/undivided_battlecry/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	H.apply_status_effect(/datum/status_effect/buff/guidinglight/undivided)
	for(var/mob/living/carbon/target in view(cast_range, get_turf(owner)))
		if(istype(target.patron, /datum/patron/divine))
			target.apply_status_effect(/datum/status_effect/buff/ten_united)
			continue
		else
			continue
	return TRUE

/datum/status_effect/buff/ten_united
	id = "ten_united"
	alert_type = /atom/movable/screen/alert/status_effect/buff/ten_united
	duration = 3 MINUTES// T4 and carries no debuff with it
	effectedstats = list(STATKEY_CON = 2, STATKEY_WIL = 2, STATKEY_LCK = 4)

/atom/movable/screen/alert/status_effect/buff/ten_united
	name = "Undivided Camaraderie"
	desc = span_undivided("WE STAND TOGETHER!")
	icon_state = "ten_united"

/datum/status_effect/buff/ten_united/on_apply()
	. = ..()
	to_chat(owner, span_undivided("My heart basks in Their light..!"))
	ADD_TRAIT(owner, TRAIT_RALLIED, TRAIT_MIRACLE)

/datum/status_effect/buff/ten_united/on_remove()
	. = ..()
	to_chat(owner, span_undivided("My heart is no longer protected by Their light..!"))
	REMOVE_TRAIT(owner, TRAIT_RALLIED, TRAIT_MIRACLE)

///////////////////////////
// T? - Lesser Anastasis //
///////////////////////////

/datum/action/cooldown/spell/miracle/anastasis/undivided
	name = "Lesser Anastasis"
	desc = "Resurrect a person that is free of rot and decay, deadites (such as lyckers / skeletons) instead explode when it is attempted."
	fluff_desc = "The greatest feat any priest can manage is reversion of death, a true rebirth unlike the perversion Necromancers aspire to."
	mechanics_desc = "Takes 5 seconds and requires the caster to remain still with a cross within 5 tiles. It clears the target's oxygen loss and brings them back without fully healing them. The revived target is weakened for a time, with all attributes reduced by 1. Undead can be permanently destroyed if the caster confirms a purge. Holy skill does not improve it. This version has a 15-minute cooldown."
	background_icon = 'icons/mob/actions/undividedmiracles.dmi'
	button_icon = 'icons/mob/actions/undividedmiracles.dmi'
	spell_color = PATRON_COLOR_UNDIVIDED
	cooldown_time = 15 MINUTES
