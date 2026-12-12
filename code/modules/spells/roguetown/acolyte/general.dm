#define BASE_HEALING_PER_TICK 3
#define MAX_BONUS_HEAL 0.5

/datum/action/cooldown/spell/miracle
	background_icon = 'icons/mob/actions/genericmiracles.dmi'
	button_icon = 'icons/mob/actions/genericmiracles.dmi'
//Spell color doesn't matter, these don't come with any visual effects
	glow_intensity = 0

	attunement_school = null

	primary_resource_type = SPELL_COST_DEVOTION

	secondary_resource_type = SPELL_COST_STAMINA

	ignore_armor_penalty = TRUE

	has_visual_effects = FALSE
	spell_impact_intensity = SPELL_IMPACT_NONE
	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	spell_tier = 0

	point_cost = 0

	//required_items = list(/obj/item/clothing/neck/roguetown/psicross)//Any cross will do it's generic

////////////////////
// MIRACLE - HEAL //
////////////////////

/datum/action/cooldown/spell/miracle/heal
	name = "Miracle"
	desc = "Blesses the target with minor health regeneration. Fortify makes the healing stronger, and some patron-specific conditions can strengthen it further. See the full description for details. Most healing Miracles cannot affect devoted Psydonites."
	fluff_desc = "The lyfeline of any devotee, channeling restorative energies of their worshipped deity within mortal realm."
	mechanics_desc = "The healing aura lasts 10 seconds and heals once per second. Each tick restores up to 3 blood volume and up to 3 points of wound, brute, burn, oxygen, toxin, brain, and clone damage, subject to normal healing limits. Fortify increases supported healing by 30%. Holy skill does not improve this Miracle.\
	<br><br><b>Patron conditions:</b> Each patron's condition can add up to 0.5 healing per tick (up to 16.67% above the normal amount). The added healing is capped at 0.5 per tick.\
	<ul>\
	<li><b>Abyssor:</b> The target is standing in water.</li>\
	<li><b>Astrata:</b> It is daytime, or the target is Noble. These bonuses do not stack.</li>\
	<li><b>Dendor:</b> Natural objects such as grass, trees, mushrooms, or soil are nearby. More objects can increase the bonus.</li>\
	<li><b>Eora:</b> The target or the caster is a pacifist. These bonuses do not stack.</li>\
	<li><b>Malum:</b> Nearby fires, such as torches, campfires, hearths, candles, or forges, increase the bonus.</li>\
	<li><b>Necra:</b> The target is below one-quarter health, or the caster has Necran Mists active. These bonuses do not stack.</li>\
	<li><b>Noc:</b> It is nighttime.</li>\
	<li><b>Pestra:</b> The target is lying down and not buckled. The healing also restores blood and reduces toxin damage.</li>\
	<li><b>Ravox:</b> The target is using a strong attack stance, or the caster is holding a weapon. These bonuses do not stack. A self-cast at low blood also grants a blood infusion, once every 30 seconds.</li>\
	<li><b>Xylix:</b> There is a 50% chance of receiving the bonus.</li>\
	<li><b>Undivided:</b> The bonus always applies.</li>\
	<li><b>Baotha:</b> The target is drunk or drugged, in withdrawal, or suffering wound pain and bleeding. These bonuses do not stack.</li>\
	<li><b>Graggar:</b> Nearby blood decals increase the bonus.</li>\
	<li><b>Matthios:</b> The target has the Freeman trait.</li>\
	<li><b>Zizo:</b> Nearby bones and bone bundles increase the bonus.</li>\
	</ul>Heartbeast research can change the healing amount: without healing upgrades, it is 15% weaker; <i>Awaken Divine Regeneration</i> restores it to normal strength, and <i>Enhance Divine Regeneration</i> raises it to 125%. Followers of Inhumen patrons receive half of the penalty or bonus."
	button_icon_state = "heal"
	sound = 'sound/magic/heal.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_AURA
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MINOR

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_NONE

	charge_required = FALSE
	cooldown_time = 15 SECONDS

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/miracle/heal/get_display_desc(mob/user)
	. = ..()
	if(!isliving(user))
		return .
	var/mob/living/caster = user
	if(GLOB.church_devotion?.has_fragmented_upgrade(caster.patron, "miracles"))
		. += "<br>" + span_honeyyellow("<b>Miracles I:</b> [caster.patron.name]'s conditional healing bonus listed above is doubled, up to 33.33%.")

/datum/action/cooldown/spell/miracle/heal/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if(!isliving(spelltarget))
		return FALSE

	if(HAS_TRAIT(spelltarget, TRAIT_PSYDONITE))
		spelltarget.visible_message(span_info("[spelltarget] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		playsound(spelltarget, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return TRUE

	if(HAS_TRAIT(spelltarget, TRAIT_UNFORGIVABLE))
		spelltarget.visible_message(span_info("[spelltarget] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth passes through your hollow husk of a body, only to fade as quickly as it arrived."))
		playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return TRUE

	if(HAS_TRAIT(spelltarget, TRAIT_IRONMAN))
		spelltarget.visible_message(span_info("[spelltarget] doesn't seem to be organic, the miracle dissipates."), span_blue("A dull warmth never meets your non-existent heart, it fades as quickly as it arrives."))
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		playsound(spelltarget, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return TRUE

	if(spelltarget.has_status_effect(/datum/status_effect/buff/healing))
		to_chat(owner, span_warning("They are already under the effects of a healing aura!"))
		return FALSE

	owner.Beam(spelltarget,icon_state="lichbeam",time=1 SECONDS)

	// Vampires has no benefits from miracles
	if(spelltarget.mind?.has_antag_datum(/datum/antagonist/vampire))
		spelltarget.visible_message(span_info("Healing energies envelop [spelltarget]!"), span_notice("I am bathed in healing choral hymns!"))
		return TRUE

	if(H.patron?.undead_hater && (spelltarget.mob_biotypes & MOB_UNDEAD))
		// We simply do nothing to avoid healing being used to vamp/skelly check!
		var/message_out_undead = span_info("Healing energies envelop [spelltarget]!")
		var/message_self_undead = span_notice("I am bathed in healing choral hymns!")
		spelltarget.visible_message(message_out_undead, message_self_undead)
		return TRUE

	var/conditional_buff = FALSE
	var/situational_bonus = 1
	var/is_inhumen = FALSE

	// Edit - This is overwritten near the end of the proc to prevent metagaming.
	var/message_out = span_info("A choral sound comes from above and [target] is healed!")
	var/message_self = span_notice("I am bathed in healing choral hymns!")

	H.patron.on_lesser_heal(owner, spelltarget, &message_out, &message_self, &conditional_buff, &situational_bonus, &is_inhumen)

	var/healing = BASE_HEALING_PER_TICK

	if(conditional_buff)
		to_chat(owner, "Channeling my patron's power is easier in these conditions!")
		var/bonus = min(MAX_BONUS_HEAL, situational_bonus)
		if(GLOB.church_devotion?.has_fragmented_upgrade(H.patron, "miracles"))
			bonus *= 2
		healing += bonus

	if(!ishuman(spelltarget))
		spelltarget.apply_status_effect(/datum/status_effect/buff/healing, healing, is_inhumen)
		return TRUE

	var/no_embeds = TRUE
	var/list/embeds = spelltarget.get_embedded_objects()

	for(var/object in embeds)
		if(istype(object, /obj/item/natural/worms/leech)) // Leeches and surgical cheeles are made an exception.
			continue

		no_embeds = FALSE
		break

	if(!no_embeds)
		spelltarget.visible_message("The wounds tear and rip around the embedded objects!", "Agonising pain shoots through your body as magycks try to sew around the embedded objects!")
		spelltarget.adjustBruteLoss(20)
		playsound(spelltarget, 'sound/combat/dismemberment/dismem (2).ogg', 100)
		spelltarget.emote("agony")
		return

	spelltarget.apply_status_effect(/datum/status_effect/buff/healing, healing) //Shouln't this also apply the is_inhumen flag??? otherwise it does not work?? Am I crazy?

	// Edit - Overwriting the outgoing message here to prevent metagaming faith via message.
	// Not getting rid of the messages in the code, we might want them for something else later.
	message_out = span_info("Healing energies envelop [spelltarget]!")
	if(HAS_TRAIT(owner, TRAIT_DECEIVING_MEEKNESS))
		message_self = "Healing energies envelop me!"
	spelltarget.visible_message(message_out, message_self)
	return TRUE

///////////////////////
// MIRACLE - FORTIFY //
///////////////////////

/datum/action/cooldown/spell/miracle/fortify
	name = "Fortify"
	desc = "Increases most incoming healing by 30% for the chosen target. If the target already has Fortify, it instead heals them immediately. Undead take burn damage and catch fire. Does not work on devoted Psydonites or constructs."
	fluff_desc = "The lyfeline of any devotee, channeling restorative energies of their worshipped deity within the mortal realm."
	mechanics_desc = "Fortify lasts 60 seconds and increases most incoming healing by 30%. Holy skill does not improve it. Casting Fortify on someone who already has it instead immediately heals 25 brute, 25 burn, and 15 oxygen damage; this instant heal also works on other creatures. If your patron is hostile to the undead, an undead target instead takes 25 fire damage and catches fire. Psydonites and constructs cannot receive Fortify's normal benefit."
	button_icon_state = "fortify"
	sound = 'sound/magic/heal.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_AURA
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_NONE

	charge_required = FALSE
	cooldown_time = 45 SECONDS

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/miracle/fortify/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if(!isliving(spelltarget))
		return FALSE

	if(HAS_TRAIT(spelltarget, TRAIT_PSYDONITE))
		spelltarget.visible_message(span_info("[spelltarget] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		playsound(spelltarget, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return TRUE

	if(HAS_TRAIT(spelltarget, TRAIT_IRONMAN))
		spelltarget.visible_message(span_info("[spelltarget] doesn't seem to be organic, the miracle dissipates."), span_blue("A dull warmth never meets your non-existent heart, it fades as quickly as it arrives."))
		owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		playsound(spelltarget, 'sound/magic/PSY.ogg', 100, FALSE, -1)
		return FALSE

	owner.Beam(spelltarget,icon_state="lichbeam",time=1 SECONDS)

	if(H.patron?.undead_hater && (spelltarget.mob_biotypes & MOB_UNDEAD)) //positive energy harms the undead
		spelltarget.visible_message(span_danger("[spelltarget] is seared by divine light!"), span_userdanger("I'm lit ablaze by divine light!"))
		spelltarget.adjustFireLoss(25)
		spelltarget.fire_act(1,10)
		return TRUE

	if(iscarbon(spelltarget) && !spelltarget.has_status_effect(/datum/status_effect/buff/fortify))
		spelltarget.visible_message(span_info("A gentle glow surrounds [spelltarget]!"), span_notice("I'm emboldened by divine favour!"))
		spelltarget.apply_status_effect(/datum/status_effect/buff/fortify)
	else
		spelltarget.visible_message(span_info("A ray of divine light encompasses [spelltarget]!"), span_notice("I'm restored by divine light!"))
		spelltarget.adjustBruteLoss(-25)
		spelltarget.adjustFireLoss(-25)
		spelltarget.adjustOxyLoss(-15)

	return TRUE

////////////////////////////
// MIRACLE - INTERVENTION //
////////////////////////////

/datum/action/cooldown/spell/miracle/intervention
	name = "Intervention"
	desc = "Blesses the chosen target's limb, healing all damage and wounds present on it. This can fix ruptured arteries, broken bones, and \
	anything short of complete dismemberment. </br>Most healing Miracles cannot affect devoted Psydonians."
	fluff_desc = "The most devout of Priests are taught in the old ways, able to reverse mortal wounds in blink of an eye where others would fail."
	mechanics_desc = "After a 4.5-second channel, heals the selected limb. Each Holy-skill level shortens the channel by half a second. Leeches and surgical cheeles are allowed, but other embedded objects prevent the spell from working. It fully heals wounds that Miracles can treat, including eligible broken bones and ruptured arteries; it cannot restore a completely severed limb or heal wounds that resist Miracles. A repaired limb becomes organic again and its ability to function is recalculated. Devoted Psydonites are unaffected. The spell has a 2-minute cooldown."
	button_icon_state = "woundheal"
	sound = 'sound/magic/woundheal.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_LEGENDARY

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_NONE

	charge_required = TRUE
	charge_time = 1 SECONDS
	hold_drain = 0
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	charge_swingdelay_type = SWINGDELAY_CANCEL
	cooldown_time = 2 MINUTES

	spell_flags = SPELL_PSYDON
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

	var/delay = 4.5 SECONDS	//Reduced to 1.5 seconds with Legendary

/datum/action/cooldown/spell/miracle/intervention/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/HU = owner
	if(!istype(HU))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if(ishuman(spelltarget))

		var/mob/living/carbon/human/target = spelltarget
		var/def_zone = check_zone(owner.zone_selected)
		var/obj/item/bodypart/affecting = target.get_bodypart(def_zone)

		if(HAS_TRAIT(target, TRAIT_PSYDONITE))
			target.visible_message(span_info("[target] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
			owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return TRUE

		if(!affecting)
			return FALSE
		if(length(affecting.embedded_objects))
			var/no_embeds = TRUE
			for(var/object in affecting.embedded_objects)
				if(!istype(object, /obj/item/natural/worms/leech))	//Leeches and surgical cheeles are made an exception.
					no_embeds = FALSE
			if(!no_embeds)
				to_chat(owner, span_warning("We cannot seal wounds with objects inside this limb!"))
				return FALSE
		if(!do_after(owner, (delay - (0.5 SECONDS * HU.get_skill_level(associated_skill)))))
			to_chat(owner, span_warning("We were interrupted!"))
			return FALSE
		var/foundwound = FALSE
		if(length(affecting.wounds))
			for(var/datum/wound/wound in affecting.wounds)
				if(!isnull(wound) && wound.healable_by_miracles)
					wound.heal_wound(wound.whp)
					foundwound = TRUE
					owner.visible_message(("<font color = '#488f33'>[capitalize(wound.name)] oozes a clear fluid and closes shut, forming into a sore bruise!</font>"))
					affecting.add_wound(/datum/wound/bruise/woundheal)
			if(foundwound)
				playsound(target, 'sound/magic/woundheal_crunch.ogg', 100, TRUE)
			affecting.change_bodypart_status(BODYPART_ORGANIC, heal_limb = TRUE)
			affecting.update_disabled()
			return TRUE
		else
			to_chat(owner, span_warning("The limb is free of wounds."))
			return FALSE
	return FALSE

//////////////////////////////////
// MIRACLE - LYFEBLOOD TRANSFER //
//////////////////////////////////

/datum/action/cooldown/spell/miracle/bloodmiracle
	name = "Lyfeblood Transfer"
	desc = "Transfers blood from the caster to the chosen target at a steady rate, staving off the lethal effects of blood loss. The amount of \
	blood transfered with each heartbeat scales with the caster's Holy skill. </br>Most healing Miracles cannot affect devoted Psydonians."
	fluff_desc = "Manipulation of lyfeblood is often seen as heretical and taboo thanks to its association with Lyckers & Liches. Due to its usefulness however this technique is one of the few sanctioned to be taught across Psydonia."
	mechanics_desc = "The spell transfers blood in pulses every half-second, up to the target's normal blood capacity. At Novice Holy skill, each pulse gives the target 7 blood volume; each higher skill rank adds 1 more. The caster loses 5 blood volume per pulse at Novice, with the cost falling to 3.75 at Apprentice, 2.5 at Journeyman, 2 at Expert, 1.625 at Master, and 1.25 at Legendary. The channel ends if interrupted or if the caster falls below half of the blood needed to survive. The caster must have blood to give, and devoted Psydonites cannot receive it."
	button_icon_state = "bloodheal"
	sound = 'sound/magic/bloodheal.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_GROUND - 2
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	secondary_resource_cost = SPELLCOST_UTILITY_BUFF

	invocation_type = INVOCATION_NONE

	charge_required = FALSE
	charge_swingdelay_type = SWINGDELAY_CANCEL
	cooldown_time = 1 MINUTES

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_MOVE

	var/blood_price = 5
	var/vol_per_skill = 1	//54 with legendary
	var/delay = 0.5 SECONDS

/datum/action/cooldown/spell/miracle/bloodmiracle/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/UH = owner
	if(!istype(UH))
		return FALSE

	var/mob/living/spelltarget = cast_on
	var/mob/living/carbon/human/target = spelltarget//This is awful but it's what you get

	if(ishuman(spelltarget))
		if(NOBLOOD in UH.dna?.species?.species_traits)
			to_chat(UH, span_warning("I have no blood to provide."))
			return FALSE

		if(target.blood_volume >= BLOOD_VOLUME_NORMAL)
			to_chat(UH, span_warning("Their lyfeblood is at capacity. There is no need."))
			return FALSE

		if(HAS_TRAIT(target, TRAIT_PSYDONITE))
			target.visible_message(span_info("[target] stirs for a moment, the miracle dissipates."), span_blue("A dull warmth swells in your heart, only to fade as quickly as it arrived."))
			owner.playsound_local(owner, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			playsound(target, 'sound/magic/PSY.ogg', 100, FALSE, -1)
			return TRUE

		UH.visible_message(span_warning("Tiny strands of red link between [UH] and [target], blood being transferred!"))
		playsound(UH, 'sound/magic/bloodheal_start.ogg', 100, TRUE)
		var/user_skill = UH.get_skill_level(associated_skill)
		var/user_informed = FALSE
		var/blood_vol_restore = 7
		switch(user_skill)	//Bleeding happens every life(), which is every 2 seconds. Multiply these numbers by 4 to get the "bleedrate" equivalent values.
			if(SKILL_LEVEL_APPRENTICE)
				blood_price = 3.75 // We pay 15 to restore 9
			if(SKILL_LEVEL_JOURNEYMAN)
				blood_price = 2.5 //10:10
			if(SKILL_LEVEL_EXPERT)
				blood_price = 2 //8:11
			if(SKILL_LEVEL_MASTER)
				blood_price = 1.625 //6.5:12
			if(SKILL_LEVEL_LEGENDARY)
				blood_price = 1.25 //5:13
		if(user_skill > SKILL_LEVEL_NOVICE)
			blood_vol_restore += vol_per_skill * user_skill
		var/max_loops = round(UH.blood_volume / blood_price, 1) * 2	// x2 just in case the user is trying to fill themselves up while using it.
		var/datum/beam/bloodbeam = owner.Beam(target,icon_state="blood",time=(max_loops * 5))
		for(var/i in 1 to max_loops)
			if(UH.blood_volume > (BLOOD_VOLUME_SURVIVE / 2))
				if(do_after(UH, delay))
					target.blood_volume = min((target.blood_volume + blood_vol_restore), BLOOD_VOLUME_NORMAL)
					UH.blood_volume = max((UH.blood_volume - blood_price), 0)
					if(target.blood_volume >= BLOOD_VOLUME_NORMAL && !user_informed)
						to_chat(UH, span_info("They're at a healthy blood level, but I can keep going."))
						user_informed = TRUE
				else
					UH.visible_message(span_warning("Severs the bloodlink from [target]!"))
					qdel(bloodbeam)
					return TRUE
			else
				UH.visible_message(span_warning("Severs the bloodlink from [target]!"))
				qdel(bloodbeam)
				return TRUE
		qdel(bloodbeam)
		return TRUE
	return FALSE

#undef BASE_HEALING_PER_TICK
#undef MAX_BONUS_HEAL

////////////////////////
// MIRACLE - IGNITION //
////////////////////////

/datum/action/cooldown/spell/miracle/ignition
	name = "Ignition"
	desc = "Ignite an object."
	fluff_desc = "The first gift to men, a sliver of Her radiance at fingertips of those devoted to Her wae of lyfe. Some sae it was Matthios who forced Astrata's hand in relinquishing such force to lowly mortals."
	mechanics_desc = "Ignites a non-living object within 4 tiles; it cannot be used to set living targets on fire. Holy skill does not improve it. Astrata's and Malum's versions have a 2-second cooldown; Undivided's Enkindle has a 6-second cooldown."
	button_icon_state = "ignite"
	sound = 'sound/items/firelight.ogg'
	glow_intensity = GLOW_INTENSITY_LOW
	sparks_amt = 1

	click_to_activate = TRUE
	cast_range = 4

	primary_resource_cost = SPELLCOST_MIRACLE_MINOR

	secondary_resource_cost = SPELLCOST_MINOR_PROJECTILE

	invocation_type = INVOCATION_NONE //It has seperate message ON USE

	charge_required = FALSE
	cooldown_time = 2 SECONDS

	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/miracle/ignition/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/mob/living/spelltarget = cast_on

	if(!isliving(spelltarget))
		if(spelltarget.fire_act())
			owner.visible_message("<font color='yellow'>[owner] engulfs [spelltarget] in sacred flame!</font>")
			spelltarget.fire_act()
			return TRUE
		else
			to_chat(owner, span_warning("You attempt to ignite [spelltarget], but it fails to catch fire."))
			return FALSE
	else
		return FALSE

/////////////////////////////////
// MIRACLE - SACRED ASCENDANCE //
/////////////////////////////////

/datum/action/cooldown/spell/miracle/bishop_pack
	name = "Sacred Ascendance"
	desc = "Allows you to select miracles out of packs Focus (1 T4) or Diversity (2 T3) from static list."
	fluff_desc = "They protect against the encroaching darkness, when He abandoned us we wept a thousand tears in His name. They liberated us from the sorrow, gave us a path to absolution denied to us - for this we will be grateful and obedient to Their machinations."
	mechanics_desc = "This is a one-time choice of Miracles, not a combat spell. Focus lets you choose one available Tier 4 Miracle; Diversity lets you choose two available Tier 3 Miracles. They are added to your known spells, and Sacred Ascendance is then removed. Holy skill does not change the choices."
	button_icon_state = "spellpack"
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
	var/list/miracle_bishop_t4 = list(
		/obj/effect/proc_holder/spell/invoked/abyssal_infusion::name		= /obj/effect/proc_holder/spell/invoked/abyssal_infusion,
		/obj/effect/proc_holder/spell/invoked/immolation::name				= /obj/effect/proc_holder/spell/invoked/immolation,
		/obj/effect/proc_holder/spell/self/howl/call_of_the_moon::name		= /obj/effect/proc_holder/spell/self/howl/call_of_the_moon,
		/obj/effect/proc_holder/spell/invoked/pomegranate::name				= /obj/effect/proc_holder/spell/invoked/pomegranate,
		/datum/action/cooldown/spell/malum/fortress::name					= /datum/action/cooldown/spell/malum/fortress,
		/obj/effect/proc_holder/spell/invoked/deaths_door::name				= /obj/effect/proc_holder/spell/invoked/deaths_door,
		/datum/action/cooldown/spell/noc/moonlight::name					= /datum/action/cooldown/spell/noc/moonlight,
		//Pestra has actually nothing, son 😢
		/datum/action/cooldown/spell/ravox/challenge::name					= /datum/action/cooldown/spell/ravox/challenge,
		/datum/action/cooldown/spell/undivided/undivided_battlecry::name	= /datum/action/cooldown/spell/undivided/undivided_battlecry,
		/obj/effect/proc_holder/spell/invoked/abscond::name					= /obj/effect/proc_holder/spell/invoked/abscond
	)
	var/list/miracle_bishop_t3 = list(
		/obj/effect/proc_holder/spell/invoked/call_dreamfiend::name			= /obj/effect/proc_holder/spell/invoked/call_dreamfiend,
		/datum/action/cooldown/spell/astrata/firecloak::name				= /datum/action/cooldown/spell/astrata/firecloak,
		/obj/effect/proc_holder/spell/invoked/eoracurse::name				= /obj/effect/proc_holder/spell/invoked/eoracurse,
		/datum/action/cooldown/spell/malum_blessing::name					= /datum/action/cooldown/spell/malum_blessing,
		/obj/effect/proc_holder/spell/invoked/bless_cross::name				= /obj/effect/proc_holder/spell/invoked/bless_cross,
		//Noc is fine as is
		//Pestra has actually nothing, son 😢
		/datum/action/cooldown/spell/ravox/battlecry::name					= /datum/action/cooldown/spell/ravox/battlecry,
		/obj/effect/proc_holder/spell/targeted/touch/parlor_trick::name		= /obj/effect/proc_holder/spell/targeted/touch/parlor_trick
	)

/datum/action/cooldown/spell/miracle/bishop_pack/cast(atom/cast_on)
	. = ..()

	if(choosing_bundle)
		return FALSE
	var/choice = chosen_bundle
	if(!chosen_bundle)
		choosing_bundle = TRUE
		choice = alert(owner, "Which path did your studies lead you down?", "CHOOSE PATH", "Focus - T4", "Diversity - T3")
		chosen_bundle = choice
		choosing_bundle = FALSE
	switch(choice)
		if("Focus - T4")
			add_spells(owner, miracle_bishop_t4, choice_count = 1)
			owner.mind?.RemoveSpell(src.type)
			return TRUE
		if("Diversity - T3")
			add_spells(owner, miracle_bishop_t3, choice_count = 2)
			owner.mind?.RemoveSpell(src.type)
			return TRUE
	return FALSE

/datum/action/cooldown/spell/miracle/bishop_pack/proc/add_spells(mob/owner, list/spells, choice_count = 1, grant_all = FALSE)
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

/////////////////////////////////
// MIRACLE - SACRED ASCENDANCE //
/////////////////////////////////

/datum/action/cooldown/spell/miracle/anastasis
	name = "Anastasis"
	desc = "Resurrect a person that is free of rot and decay, deadites (such as lyckers / skeletons) instead explode when it is attempted. Target must be adjacent to a STATIONARY CROSS."
	fluff_desc = "The greatest feat any priest can manage is reversion of death, a true rebirth unlike the perversion Necromancers aspire to."
	mechanics_desc = "Anastasis takes 5 seconds and requires the caster to remain still with a cross within 5 tiles. It clears the target's oxygen loss and brings them back without fully healing them. The revived target is weakened for a time, with all attributes reduced by 1. Undead can be permanently destroyed if the caster confirms a purge. Holy skill does not improve the spell. Astrata's version has a 5-minute cooldown; Undivided's Lesser Anastasis has a 15-minute cooldown."
	button_icon_state = "revive"
	sound = 'sound/magic/revive.ogg'
	glow_intensity = GLOW_INTENSITY_VERY_HIGH

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	self_cast_possible = FALSE

	primary_resource_cost = SPELLCOST_MIRACLE_LEGENDARY

	secondary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	invocation_type = INVOCATION_NONE

	charge_required = TRUE
	charge_time = 5 SECONDS
	charge_swingdelay_type = SWINGDELAY_CANCEL
	cooldown_time = 5 MINUTES

	spell_flags = SPELL_PSYDON
	spell_requirements = SPELL_REQUIRES_MIND | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z | SPELL_REQUIRES_NO_MOVE

	/// Amount of PQ gained for reviving people
	var/revive_pq = PQ_GAIN_REVIVE
/*
/obj/effect/proc_holder/spell/invoked/revive/start_recharge()
	var/old_recharge = recharge_time
	// Because the cooldown for anastasis is so incredibly low, not having tech impacts them more heavily than other faiths
	var/tech_resurrection_modifier = SSchimeric_tech.get_resurrection_multiplier()
	if(tech_resurrection_modifier > 1)
		recharge_time = initial(recharge_time) * (tech_resurrection_modifier * 1.25)
	else
		recharge_time = initial(recharge_time)
	if(charge_counter >= old_recharge && old_recharge > 0)
		charge_counter = recharge_time
	. = ..()
*/
/datum/action/cooldown/spell/miracle/anastasis/cast(atom/cast_on)
	. = ..()

	if(!isliving(cast_on))
		return FALSE

	var/mob/living/target = cast_on
	if(!target.check_revive(owner))
		return FALSE
	var/mob/living/caster = owner
	var/is_sunblessed = istype(src, /datum/action/cooldown/spell/miracle/anastasis/astrata) && caster.patron?.type == /datum/patron/divine/astrata
	var/no_flash = is_sunblessed && GLOB.church_devotion.has_fragmented_upgrade(caster.patron, "revival")
	var/found = null
	for(var/obj/structure/fluff/psycross/S in oview(5, owner))
		found = S
		if(GLOB.tod == "night" && !no_flash)
			to_chat(owner, span_warning("Let there be light."))
			S.AOE_flash(owner, range = 5)
	if(!found)
		to_chat(owner, span_warning("I need a holy cross."))
		return FALSE
	if(target.mob_biotypes & MOB_UNDEAD) //positive energy harms the undead
		if(alert(owner, "[target]'s body rattles and seizes under the divine force. This will likely unmake them permanently. Continue?", "Divine Revival", "PURGE THE UNCLEAN!", "Stop") != "PURGE THE UNCLEAN!")
			to_chat(owner, span_notice("You halt the rite before the divine force can fully take hold."))
			return FALSE
		target.visible_message(span_danger("[target] is unmade by divine magic!"), span_userdanger("Holy power tears my undead form apart!"))
		playsound(target.loc, 'sound/magic/churn.ogg', 100, TRUE)
		target.dust()
		return TRUE

	var/mob/dead/observer/underworld_spirit = target.get_spirit()
	if(alert(underworld_spirit || target, "They are calling for you. Are you ready?", "Revival", "I need to wake up", "Don't let me go") != "I need to wake up")
		target.visible_message(span_astrata("Nothing happens. They are not being let go."))
		return FALSE
	target.adjustOxyLoss(-target.getOxyLoss()) //Ye Olde CPR
	if(!target.revive(full_heal = FALSE))
		to_chat(owner, span_warning("Nothing happens."))
		return FALSE

	if(istype(src, /datum/action/cooldown/spell/miracle/anastasis/astrata) && !target.mind.church_sunblessed_favor_given)
		target.mind.church_sunblessed_favor_given = TRUE
		GLOB.church_favor.earn(25, "ASTRATA - SUNBLESSED REVIVAL")

	//GET OVER HERE!
	target.grab_ghost(force = TRUE) // even suicides
	target.emote("breathgasp")
	target.Jitter(100)
	record_round_statistic(STATS_ASTRATA_REVIVALS)
	target.update_body()
	target.visible_message(span_astrata("[target] is revived by holy light!"), span_green("I awake from the void."))
	if(revive_pq && !HAS_TRAIT(target, TRAIT_IWASREVIVED) && owner?.ckey)
		adjust_playerquality(revive_pq, owner.ckey)
		ADD_TRAIT(target, TRAIT_IWASREVIVED, "[type]")
	target.mind.remove_antag_datum(/datum/antagonist/zombie)
	target.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)	//Removes the rotted-zombie debuff if they have it - Failsafe for it.
	target.apply_status_effect(/datum/status_effect/debuff/revived)	//Temp debuff on revive, your stats get hit temporarily. Doubly so if having rotted.
	if(HAS_TRAIT(target, TRAIT_IRONMAN))
		target.apply_status_effect(/datum/status_effect/debuff/integrity_rig, 11 MINUTES)
		target.visible_message(span_danger("[target] is looking on the verge of exploding again! Their core may need an extra whack from a hammer."))

	return TRUE
