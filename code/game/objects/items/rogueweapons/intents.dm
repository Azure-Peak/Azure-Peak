/datum/intent
	var/name = "intent"
	var/desc = ""
	var/icon = 'icons/mob/rogueintents.dmi'
	var/icon_state = "instrike"
	var/list/attack_verb = list("hits", "strikes")
	var/obj/item/masteritem
	var/mob/living/mastermob
	var/unarmed = FALSE
	var/intent_type
	var/animname = "strike"
	var/blade_class = BCLASS_BLUNT
	var/tool_behaviour
	/// Additive modifier to accuracy.
	var/accuracy_modifier = 0
	var/list/hitsound = list('sound/combat/hits/blunt/bluntsmall (1).ogg', 'sound/combat/hits/blunt/bluntsmall (2).ogg')
	var/canparry = TRUE
	var/candodge = TRUE
	/// If above 0, this attack must be charged to reach full damage.
	var/chargetime = 0
	/// Amount of fatigue removed per tick of full charge.
	var/chargedrain = 0
	var/hold_grace = 0
	var/hold_ramp = 0
	var/hold_ramp_window = RANGED_HOLD_RAMP_WINDOW
	/// Fatigue removed on release.
	var/releasedrain = 1
	/// Extra fatigue removed on missing the target, or if the enemy dodges.
	var/misscost = 1
	var/tranged = 0
	/// Sound played to the charger when a charge/draw reaches full. Null = no sound.
	var/ready_sound
	var/needs_loaded_launcher = FALSE
	/// Turns of auto-aim as well as the attack anim.
	var/noaa = FALSE
	/// Restores turf-click auto-aim on a noaa intent silently (so without the attack anim).
	var/force_autoaim = FALSE
	var/warnie = ""
	var/pointer = 'icons/effects/mousemice/human_attack.dmi'
	/// Invoked clickCD.
	var/clickcd = CLICK_CD_MELEE
	/// Amount of time required to stay stationary after attack. Moving during this period incurs off-balance.
	var/recovery = 0
	/// String list of chants during invoke.
	var/list/charge_invocation
	/// Allowing shooting during charge.
	var/no_early_release = FALSE
	/// Changing mob direction to cancel charge.
	var/movement_interrupt = FALSE
	/// Executes a ranged RMB proc of the same name, with no off-hand intent selected.
	var/rmb_ranged = FALSE
	var/tshield = FALSE
	var/datum/looping_sound/chargedloop = null
	var/keep_looping = TRUE
	/// Multiplied damage modifier.
	var/damfactor = 1
	/// Multiplied armour penetration modifier.
	var/penfactor = PEN_NONE
	var/wbalance = WBALANCE_NORMAL
	/// Whether the intent itself has integrity damage modifier. Used for rend.
	var/intent_intdamage_factor = 1
	/// Intent's demolition mod. Applied to structures / objects and shields.
	var/demolition_mod = 1
	/// Minimum damage from the intent.
	var/min_intent_damage = 0
	/// Maximum damage from the intent.
	var/max_intent_damage = 200
	/// Changes the item's attack type ("blunt" - area-pressure attack, "slash" - line-pressure attack, "stab" - point-pressure attack)
	var/item_d_type = "blunt"
	var/charging_slowdown = 0
	var/warnoffset = 0
	/// To make prewarning() respect clickcd!
	var/last_prewarning_sound = 0
	var/swingdelay = 0
	var/swingdelay_type = SWINGDELAY_NORMAL
	var/ai_reuse_cooldown = 0
	var/ai_next_use = 0
	/// Causes a return in /attack() but still allows to be used in attackby()
	var/no_attack = FALSE
	/// Range in tiles for melee attacks.
	var/reach = 1
	/// Unarmed miss string.
	var/miss_text
	/// Unarmed sound string.
	var/miss_sound
	/// Bool to toggle hether off-hand is required to be free or not.
	var/allow_offhand = TRUE
	/// How much glow this intent has. Used for spells
	var/glow_intensity = null
	/// The color of the glow. Used for spells
	var/glow_color = null
	/// Used to store and track mob lights.
	var/mob_light = null
	/// The effect to be added (on top) of the mob while it is charging.
	var/obj/effect/mob_charge_effect = null
	/// Custom icon for its swingdelay.
	var/custom_swingdelay = null
	/// Effective range for penfactor to apply fully.
	var/effective_range = null
	///	Effective range type. Can be Exact, Below or Above. Be sure to set this if you use effective_range!
	/// Only use this with reach is >1 because otherwise like... why.
	var/effective_range_type = EFF_RANGE_NONE
	/// Extra sharpness drain per successful & parried hit.
	var/sharpness_penalty = 0

	///Effect stuff.
	var/datum/status_effect/intent_effect	//Status effect this intent will apply on a successful hit (damage not needed)
	var/list/target_parts					//Targeted bodyparts which will apply the effect. Leave blank for anywhere on the body.

	/// Cleave pattern for hitting secondary targets on normal attacks. Null = no cleave.
	var/datum/cleave_pattern/cleave

	var/static/list/bonk_animation_types = list(
		BCLASS_BLUNT,
		BCLASS_SMASH,
		BCLASS_DRILL,
	)
	var/static/list/swipe_animation_types = list(
		BCLASS_CUT,
		BCLASS_CHOP,
	)
	var/static/list/thrust_animation_types = list(
		BCLASS_STAB,
		BCLASS_PICK,
	)


/datum/intent/Destroy()
	if(istype(chargedloop))
		chargedloop.stop()
		QDEL_NULL(chargedloop)
	chargedloop = null
	if(mob_light)
		QDEL_NULL(mob_light)
	if(mob_charge_effect)
		if(!QDELETED(mastermob))
			mastermob.vis_contents -= mob_charge_effect
		mob_charge_effect = null
	if(mastermob?.curplaying == src)
		mastermob.curplaying = null
	mastermob = null
	masteritem = null
	QDEL_NULL(cleave)
	return ..()

/datum/intent/proc/examine(mob/user)
	var/list/inspec = list("----------------------")
	inspec += "<br><span class='notice'><b>[name]</b> intent</span>"
	if(desc)
		inspec += "\n[desc]"
	var/damage_type = get_damage_type()
	if(damage_type)
		inspec += "\n<b>Damage Type:</b> [capitalize(damage_type)]"
	if(reach != 1)
		inspec += "\n<b>Reach:</b> [reach] paces"
	if(effective_range)
		var/suffix
		switch(effective_range_type)
			if(EFF_RANGE_EXACT)
				suffix = "exactly"
			if(EFF_RANGE_ABOVE)
				suffix = "at and beyond"
			if(EFF_RANGE_BELOW)
				suffix = "at and within"
			if(EFF_RANGE_NONE)
				suffix = "not usable"
			else
				CRASH("effective_range found without a valid effective_range_type on [src] intent by [user]")
		inspec += "\n<b>Effective Range:</b> [suffix] [effective_range] paces"
	if(damfactor != 1)
		inspec += "\n<b>Damage:</b> [damfactor]"
	if(penfactor > PEN_NONE)
		inspec += "\n<b>Armor Penetration:</b> [colorgrade_rating(capitalize(item_d_type), penfactor)]"
		if(masteritem)
			inspec += " <span class='info'><a href='?src=[REF(masteritem)];explainpenfactor=1'>{?}</a></span>"
	if(get_chargetime())
		inspec += "\n<b>Charge Time</b>"
	if(movement_interrupt)
		inspec += "\n<b>Interrupted by Movement</b>"
	if(no_early_release)
		inspec += "\n<b>No Early Release</b>"
	if(chargedrain)
		inspec += "\n<b>Drain While Charged:</b> [chargedrain]"
		if(hold_grace)
			inspec += "\n<b>Free Hold:</b> [DisplayTimeText(get_hold_grace())]"
	if(releasedrain && releasedrain != 1)
		inspec += "\n<b>Drain On Release:</b> [releasedrain]"
	if(misscost && misscost != 1)
		inspec += "\n<b>Drain On Miss:</b> [misscost]"
	var/speed_text
	if(clickcd <= CLICK_CD_FAST)
		speed_text = "<font color='#4af'>Very Quick</font>"
	else if(clickcd <= CLICK_CD_QUICK)
		speed_text = "<font color='#8f8'>Quick</font>"
	else if(clickcd <= CLICK_CD_MELEE)
		speed_text = null
	else if(clickcd <= CLICK_CD_CHARGED)
		speed_text = "<font color='#fa4'>Sluggish</font>"
	else if(clickcd <= CLICK_CD_HEAVY)
		speed_text = "<font color='#f44'>Very Sluggish</font>"
	else if(clickcd <= CLICK_CD_MASSIVE)
		speed_text = "<font color='#f22'>Extremely Sluggish</font>"
	else
		speed_text = "<font color='#d11'>Glacial</font>"
	if(speed_text)
		inspec += "\n<b>Attack Speed:</b> [speed_text]"
	if(!allow_offhand)
		inspec += "\nThis intent requires a free off-hand."
	if(blade_class == BCLASS_EFFECT)
		var/datum/intent/effect/int = src
		inspec += "\nThis intent will apply a status effect on a successful hit. Damage dealt is not required."
		if(length(int.target_parts))
			inspec += "\nWorks on these bodyparts: "
			var/str
			for(var/part in int.target_parts)
				str +="|[bodyzone2readablezone(part)]|"
			inspec += str
	if(intent_intdamage_factor != 1)
		inspec += "\n<b>Integrity[intent_intdamage_factor < 1 ? " / Part" : ""] Damage:</b> [intent_intdamage_factor * 100]%"
		if(masteritem)
			inspec += " <span class='info'><a href='?src=[REF(masteritem)];explaindemolitionmod=1'>{?}</a></span>"
	if(demolition_mod != 1)
		inspec += "\n<b>Demolition Modifier:</b> [demolition_mod * 100]%"
		if(masteritem)
			inspec += " <span class='info'><a href='?src=[REF(masteritem)];explaindemolitionmod=1'>{?}</a></span>"
	if(sharpness_penalty)
		inspec += "\nThis intent will cost some sharpness for every attack made."
	if(unarmed)
		inspec += "\n<b>Swift:</b> Harder to parry or dodge when faster than your opponent."
		inspec += "\n<b>Short Reach:</b> More accurate at striking specific body parts."
	if(swingdelay > 0)
		inspec += "\n<b>Attack Delay:</b> "
		if(swingdelay <= 4)
			inspec += "<font color='#fa4'>Moderate</font>"
		else if(swingdelay <= 8)
			inspec += "<font color='#f44'>Significant</font>"
		else
			inspec += "<font color='#f22'>Heavy</font>"
	if(swingdelay_type && swingdelay_type != SWINGDELAY_NORMAL)
		inspec += swingdelay > 0 ? " | Type: " : "\n<b>Type:</b> "
		switch(swingdelay_type)
			if(SWINGDELAY_PENALTY)
				inspec += SPAN_TOOLTIP("The attack significantly reduces my ability to dodge or parry while performing it.", "<font color='#dab141'><u>Difficult</u></font>")
			if(SWINGDELAY_CANCEL, SWINGDELAY_CANCELSLOW)
				inspec += SPAN_TOOLTIP("The attack prevents me from dodging or parrying, and is interrupted if I am struck while performing it. However, it cannot be parried nor dodged.", "<font color='#a70d0d'><u>Rigid</u></font>")

	if(cleave)
		inspec += "\n<b>Cleave:</b> [cleave.desc]"
		inspec += "\n	Max additional targets: [cleave.max_targets ? cleave.max_targets : "Unlimited"]"
		if(cleave.diagonal_desc)
			inspec += "\n	[cleave.diagonal_desc]"
		inspec += "\n<tt>[cleave.get_pattern_display()]</tt>"
	inspec += "<br>----------------------"

	to_chat(user, "[inspec.Join()]")

/datum/intent/proc/get_damage_type()
	if(no_attack)
		return null
	if(tranged)
		var/obj/item/gun/launcher = masteritem
		if(!istype(launcher))
			return null
		var/obj/item/ammo_casing/loaded = launcher.chambered
		return loaded?.BB?.flag
	return item_d_type

/datum/intent/proc/get_part_damage_factor()
	return min(1, intent_intdamage_factor)

/datum/intent/proc/out_of_effective_range(atom/target, mob/user)
	if(!effective_range || !target || !user)
		return FALSE
	if(isliving(target))
		var/mob/living/L = target
		if(!(L.mobility_flags & MOBILITY_STAND))
			return FALSE
	var/dist = get_dist(target, user)
	switch(effective_range_type)
		if(EFF_RANGE_EXACT)
			return dist != effective_range
		if(EFF_RANGE_ABOVE)
			return dist < effective_range
		if(EFF_RANGE_BELOW)
			return dist > effective_range
	CRASH("effective_range found without a valid effective_range_type on [type] used by [user]")

/datum/intent/proc/get_chargetime()
	if(chargetime)
		return chargetime
	else
		return 0

/datum/intent/proc/get_hold_grace()
	if(!hold_grace)
		return 0
	. = hold_grace
	if(mastermob)
		. += (mastermob.STAPER - RANGED_HOLD_GRACE_PER_BASELINE) * RANGED_HOLD_GRACE_PER_BONUS
	return max(0, .)

/datum/intent/proc/get_hold_instability(held_for)
	if(!hold_ramp || hold_ramp_window <= 0)
		return 0
	return clamp((held_for - get_hold_grace()) / hold_ramp_window, 0, 1)

/datum/intent/proc/get_chargedrain(held_for = 0)
	if(!chargedrain)
		return 0
	return chargedrain * (1 + (get_hold_instability(held_for) * hold_ramp))

/datum/intent/proc/get_releasedrain()
	if(releasedrain)
		return releasedrain
	else
		return 0

/datum/intent/proc/launcher_is_loaded()
	var/obj/item/gun/launcher = masteritem
	if(!istype(launcher))
		return TRUE
	return launcher.can_shoot()

/datum/intent/proc/get_ready_sound()
	if(needs_loaded_launcher && !launcher_is_loaded())
		return null
	return ready_sound

/datum/intent/proc/parrytime()
	return 0

/datum/intent/proc/prewarning()
	return

/datum/intent/proc/rmb_ranged(atom/target, mob/user)
	return

/datum/intent/proc/can_charge(atom/clicked_object)
	return TRUE

/datum/intent/proc/afterchange()
	if(masteritem)
		masteritem.d_type = item_d_type
		var/list/benis = hitsound
		if(benis)
			masteritem.hitsound = benis
	return

/datum/intent/proc/height2limb(height as num)
	var/list/returned
	switch(height)
		if(2)
			returned += list(BODY_ZONE_HEAD)
		if(1)
			returned += list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_CHEST)
		if(0)
			returned += list(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
	return returned


/// returns the attack animation type this intent uses
/datum/intent/proc/get_attack_animation_type()
	if(blade_class in bonk_animation_types)
		return ATTACK_ANIMATION_BONK
	if(blade_class in swipe_animation_types)
		return ATTACK_ANIMATION_SWIPE
	if(blade_class in thrust_animation_types)
		return ATTACK_ANIMATION_THRUST
	return null

/datum/intent/New(Mastermob, Masteritem)
	..()
	if(Mastermob)
		if(isliving(Mastermob))
			mastermob = Mastermob
			if(chargedloop)
				update_chargeloop()
	if(Masteritem)
		masteritem = Masteritem
	if(ispath(cleave))
		cleave = new cleave()

/datum/intent/proc/update_chargeloop() //what the fuck is going on here lol
	if(mastermob)
		if(chargedloop)
			if(!istype(chargedloop))
				chargedloop = new chargedloop(mastermob)

/datum/intent/proc/on_charge_start() //what the fuck is going on here lol
	if(mastermob.curplaying && mastermob.curplaying != src)
		mastermob.curplaying.on_mouse_up()
	mastermob.curplaying = null
	if(mob_light)
		QDEL_NULL(mob_light)
	if(chargedloop)
		if(!istype(chargedloop, /datum/looping_sound))
			chargedloop = new chargedloop(mastermob)
		else
			chargedloop.stop()
		chargedloop.start(chargedloop.parent)
		mastermob.curplaying = src
	if(glow_color && glow_intensity)
		mob_light = mastermob.mob_light(glow_color, glow_intensity, FLASH_LIGHT_SPELLGLOW)
	if(mob_charge_effect)
		mastermob.vis_contents += mob_charge_effect

/datum/intent/proc/on_charge_cancel()
	if(!tranged || !mastermob?.client)
		return
	if(!mastermob.client.charging)
		return
	if(mastermob.stamina >= mastermob.max_stamina)
		return
	var/obj/item/gun/ballistic/revolver/grenadelauncher/launcher = masteritem
	if(istype(launcher))
		INVOKE_ASYNC(launcher, TYPE_PROC_REF(/obj/item/gun/ballistic/revolver/grenadelauncher, pay_letdown_drain), mastermob, mastermob.client.chargedprog / 100)

/datum/intent/proc/on_mouse_up()
	if(chargedloop)
		chargedloop.stop()
	if(mastermob?.curplaying == src)
		mastermob?.curplaying = null
	if(mob_light)
		QDEL_NULL(mob_light)
	if(mob_charge_effect)
		mastermob?.vis_contents -= mob_charge_effect

/datum/intent/proc/on_mmb(atom/target, mob/living/user, params)
	return

/datum/intent/proc/on_afterattack(atom/target, mob/living/user, proximity_flag, params)
	return

// Do something special when this intent is applied to a living target, H being the receiver and user being the attacker
/datum/intent/proc/spec_on_apply_effect(mob/living/H, mob/living/user, params)
	return

/datum/intent/use
	name = "use"
	icon_state = "inuse"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	canparry = FALSE
	misscost = 0
	no_attack = TRUE
	releasedrain = 0
	blade_class = BCLASS_PUNCH

/datum/intent/give
	name = "give"
	candodge = FALSE
	canparry = FALSE
	chargedrain = 0
	chargetime = 0
	noaa = TRUE
	pointer = 'icons/effects/mousemice/human_give.dmi'

/datum/intent/give/get_damage_type()
	return null

/datum/looping_sound/invokegen
	mid_sounds = list('sound/magic/charging.ogg')
	mid_length = 130
	volume = 100
	extra_range = 3

/datum/looping_sound/invokefire
	mid_sounds = list('sound/magic/charging_fire.ogg')
	mid_length = 130
	volume = 100
	extra_range = 3

/datum/looping_sound/invokelightning
	mid_sounds = list('sound/magic/charging_lightning.ogg')
	mid_length = 130
	volume = 100
	extra_range = 3

/datum/looping_sound/invokeholy
	mid_sounds = list('sound/magic/holycharging.ogg')
	mid_length = 320
	volume = 100
	extra_range = 3

/datum/looping_sound/invokeascendant
	mid_sounds = list('sound/magic/chargingold.ogg')
	mid_length = 320
	volume = 100
	extra_range = 5

/datum/looping_sound/invokeevil // extra ancient sound loop we have
	mid_sounds = list('sound/magic/chargingold2.ogg')
	mid_length = 320
	volume = 100
	extra_range = 5

/datum/looping_sound/flailswing
	mid_sounds = list('sound/combat/wooshes/flail_swing.ogg')
	mid_length = 7
	volume = 100


/datum/intent/hit
	name = "hit"
	icon_state = "instrike"
	attack_verb = list("hit", "strike")
	item_d_type = "blunt"
	chargetime = 0
	swingdelay = 0

/datum/intent/stab
	name = "stab"
	icon_state = "instab"
	attack_verb = list("stab")
	hitsound = list('sound/combat/hits/bladed/genstab (1).ogg', 'sound/combat/hits/bladed/genstab (2).ogg', 'sound/combat/hits/bladed/genstab (3).ogg')
	animname = "stab"
	item_d_type = "stab"
	blade_class = BCLASS_STAB
	chargetime = 0
	swingdelay = 0

/datum/intent/stab/militia
	name = "militia stab"
	penfactor = PEN_MEDIUM

/datum/intent/pick //now like icepick intent, we really went in a circle huh
	name = "pick"
	icon_state = "inpick"
	attack_verb = list("picks","impales")
	hitsound = list('sound/combat/hits/pick/genpick (1).ogg', 'sound/combat/hits/pick/genpick (2).ogg')
	penfactor = PEN_BSTEEL
	animname = "strike"
	item_d_type = "stab"
	blade_class = BCLASS_PICK
	chargetime = 0
	clickcd = 14 // Just like knife pick!
	swingdelay = 12
	max_intent_damage = 9999

/datum/intent/pick/heavy //Slightly faster swing delay AKA easier to use.
	name = "heavy pick"
	icon_state = "inpick"
	swingdelay = 8

/datum/intent/drill
	name = "drill"
	icon_state = "inpick"
	attack_verb = list("drills","augers")
	hitsound = list('sound/combat/hits/pick/genpick (1).ogg', 'sound/combat/hits/pick/genpick (2).ogg')
	penfactor = PEN_BSTEEL
	animname = "strike"
	item_d_type = "stab"
	blade_class = BCLASS_DRILL
	chargetime = 0.3
	clickcd = 4 // Just like knife pick!
	swingdelay = 1
	releasedrain = 0 //no stamina loss, as charges are lost as it drills

/datum/intent/pick/bad	//One-handed intents
	name = "sluggish pick"
	icon_state = "inpick"
	attack_verb = list("picks","impales")
	hitsound = list('sound/combat/hits/pick/genpick (1).ogg', 'sound/combat/hits/pick/genpick (2).ogg')
	penfactor = PEN_BSTEEL
	animname = "strike"
	item_d_type = "stab"
	blade_class = BCLASS_PICK
	chargetime = 0
	clickcd = 16 // Just like knife pick!
	swingdelay = 16
	max_intent_damage = 9999

/datum/intent/pick/good //Blacksteel-exclusive. Mine a little better, a little faster, and a little harder.
	name = "mastered pick"
	desc = "This intent strikes faster than its standard variant, without any loss to performance."
	icon_state = "inpick"
	attack_verb = list("masterfully picks","deftly impales")
	hitsound = list('sound/combat/hits/pick/genpick (1).ogg', 'sound/combat/hits/pick/genpick (2).ogg')
	penfactor = PEN_BSTEEL
	animname = "strike"
	item_d_type = "stab"
	blade_class = BCLASS_PICK
	chargetime = 0
	clickcd = 12 // Just like knife pick.. but not!
	swingdelay = 10
	max_intent_damage = 9999

/datum/intent/pick/ranged
	name = "ranged pick"
	icon_state = "inpick"
	attack_verb = list("stabs", "impales")
	hitsound = list('sound/combat/hits/bladed/genstab (1).ogg', 'sound/combat/hits/bladed/genstab (2).ogg', 'sound/combat/hits/bladed/genstab (3).ogg')
	penfactor = PEN_BSTEEL
	damfactor = 1.1
	clickcd = CLICK_CD_CHARGED
	releasedrain = 4
	reach = 2
	no_early_release = TRUE
	blade_class = BCLASS_PICK
	max_intent_damage = 9999

/datum/intent/shoot //shooting crossbows or other guns, no parrydrain
	name = "shoot"
	icon_state = "inshoot"
	tranged = 1
	warnie = "aimwarn"
	item_d_type = "stab"
	chargetime = 0.1
	no_early_release = FALSE
	noaa = TRUE
	charging_slowdown = 3
	warnoffset = 20
	hold_grace = RANGED_HOLD_GRACE
	hold_ramp = RANGED_HOLD_RAMP
	needs_loaded_launcher = TRUE

/datum/intent/shoot/prewarning()
	if(masteritem && mastermob)
		mastermob.visible_message(span_warning("[mastermob] aims [masteritem]!"))

/datum/intent/arc
	name = "arc"
	desc = "Fires the shot in an arc that allows it to passes through mob in the way. Will also tracks the target IF you have your cursor over them. This also allows you to aims at a target above or below."
	icon_state = "inarc"
	tranged = 1
	warnie = "aimwarn"
	item_d_type = "blunt"
	chargetime = 0
	no_early_release = FALSE
	noaa = TRUE
	charging_slowdown = 3
	warnoffset = 20
	hold_grace = RANGED_HOLD_GRACE
	hold_ramp = RANGED_HOLD_RAMP
	needs_loaded_launcher = TRUE

/datum/intent/proc/arc_check()
	return FALSE

/datum/intent/arc/arc_check()
	return TRUE

/datum/intent/arc/prewarning()
	if(masteritem && mastermob)
		mastermob.visible_message(span_warning("[mastermob] aims [masteritem]!"))

/datum/intent/swing //swinging a sling, no parrydrain
	name = "swing"
	icon_state = "inshoot"
	tranged = 1
	warnie = "aimwarn"
	ready_sound = 'sound/foley/slingload.ogg'
	item_d_type = "stab"
	chargetime = 0.1
	no_early_release = FALSE
	noaa = TRUE
	charging_slowdown = 3
	warnoffset = 20
	hold_grace = RANGED_HOLD_GRACE
	hold_ramp = RANGED_HOLD_RAMP

/datum/intent/swing/prewarning()
	if(masteritem && mastermob)
		mastermob.visible_message(span_warning("[mastermob] swings [masteritem]!"))

/datum/intent/unarmed
	unarmed = TRUE

/datum/intent/unarmed/punch
	name = "punch"
	icon_state = "inpunch"
	attack_verb = list("punches", "jabs", "clocks", "strikes")
	chargetime = 0
	noaa = FALSE
	animname = "bite"
	hitsound = list('sound/combat/hits/punch/punch_hard (1).ogg', 'sound/combat/hits/punch/punch_hard (2).ogg', 'sound/combat/hits/punch/punch_hard (3).ogg')
	misscost = 1
	releasedrain = 1
	swingdelay = 0
	clickcd = CLICK_CD_FAST // Same speed as katar — fists are the free unarmed weapon
	rmb_ranged = TRUE
	candodge = TRUE
	canparry = TRUE
	blade_class = BCLASS_PUNCH
	miss_text = "swing a fist at the air"
	miss_sound = "punchwoosh"
	item_d_type = "blunt"

/datum/intent/unarmed/punch/rmb_ranged(atom/target, mob/user)
	if(user.stat >= UNCONSCIOUS)
		return
	if(ismob(target))
		var/mob/M = target
		var/list/targetl = list(target)
		var/mob/living/L = user
		var/taunticon = "taunt"
		var/custom_offset = 21
		var/taunt_message = "[user] taunts [M]!"
		var/is_pacifist = istype(L.patron, /datum/patron/divine/eora) || HAS_TRAIT(L, TRAIT_PACIFISM)

		if(M.mind)
			if(is_pacifist)
				taunticon = "thumbsdown"
				custom_offset = 24
				taunt_message = "[user] berates [M] disapprovingly!"
			else
				var/datum/charflaw/averse/AV = L.get_flaw(/datum/charflaw/averse)
				if(AV && AV.check_aversion(L, M))
					taunticon = "midfinger"
					custom_offset = 23
					taunt_message = "[user] flips [M] off with extreme prejudice!"

				else if(istype(L.patron, /datum/patron/divine/necra) && (HAS_TRAIT(M, TRAIT_DEATHLESS) && !HAS_TRAIT(M, TRAIT_VAMP_DREAMS)))
					taunticon = "midfinger"
					custom_offset = 23
					taunt_message = "[user] flips [M] off with extreme prejudice!"

				else if(istype(L.patron, /datum/patron/vheslyn))
					taunticon = "midfinger"
					custom_offset = 23
					taunt_message = "[user] flips [M] off with extreme prejudice!"

				else if(istype(L.patron, /datum/patron/inhumen/graggar))
					taunticon = "midfinger"
					custom_offset = 23
					taunt_message = "[user] rudely flips [M] off!"

				else if(L.get_stress_amount() > 10 || L.get_flaw(/datum/charflaw/addiction/factionalist))
					taunticon = "midfinger"
					custom_offset = 23
					taunt_message = "[user] flips [M] off!"

			L.play_overhead_private_rclickemote(targetl, taunticon, custom_offset)
			to_chat(M, span_taunt(taunt_message))
			user.visible_message(span_taunt(taunt_message), span_taunt(taunt_message), ignored_mobs = targetl)
			user.emote("taunt")
			user.changeNext_move(CLICK_CD_FAST) // Mostly to prevent spamming the animation too heavily.
		else
			if(is_pacifist)
				taunticon = "thumbsdown"
				custom_offset = 24
				taunt_message = "[user] berates [M] disapprovingly!"

			user.visible_message(span_taunt(taunt_message), span_taunt(taunt_message), ignored_mobs = targetl)
			user.emote("taunt")

			M.taunted(user)
			if(M.ai_controller)
				M.ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, user)
				M.ai_controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, user)
			var/datum/component/ai_aggro_system/aggro = M.GetComponent(/datum/component/ai_aggro_system)
			if(aggro)
				aggro.add_threat_to_mob(user, 300)
	return

/// A punch with claw visual only. All damage, armor, wound, timing, stamina, and parry behavior remains inherited from punch.
/datum/intent/unarmed/punch/cosmetic_claw
	name = "cosmetic claw (punch)"
	desc = "A punch delivered with natural claws. Its presentation changes, but it behaves exactly like PUNCH."
	animname = ATTACK_EFFECT_CLAW
	hitsound = "bluntwooshmed"
	miss_text = "throw a clawed punch at the air"
	miss_sound = "bluntwooshmed"

/datum/intent/unarmed/punch/cosmetic_claw/retractable
	attack_verb = list("swipes", "rakes", "grazes")
	miss_text = "swipe retractable claws through the air"

/datum/intent/unarmed/punch/cosmetic_claw/hooked
	attack_verb = list("gouges", "hooks", "rakes")
	miss_text = "swipe hooked claws through the air"

/datum/intent/unarmed/punch/cosmetic_claw/heavy
	attack_verb = list("swipes", "buffets", "rakes")
	miss_text = "swing heavy claws through the air"

/datum/intent/unarmed/punch/cosmetic_claw/talons
	attack_verb = list("gouges", "rakes", "scores")
	miss_text = "lash sharp talons through the air"

/datum/intent/unarmed/punch/cosmetic_claw/chitinous
	attack_verb = list("scrapes", "scythes", "rakes")
	miss_text = "scrape chitinous claws through the air"

/datum/intent/unarmed/claw
	name = "claw"
	//icon_state
	attack_verb = list("mauls", "scratches", "claws")
	chargetime = 0
	animname = "cut"
	hitsound = list('sound/combat/hits/punch/punch (1).ogg', 'sound/combat/hits/punch/punch (2).ogg', 'sound/combat/hits/punch/punch (3).ogg')
	misscost = 1
	releasedrain = 1	//More than punch cus pen factor.
	swingdelay = 0
	penfactor = PEN_NONE
	rmb_ranged = TRUE //for taunt sovl
	candodge = TRUE
	canparry = TRUE
	blade_class = BCLASS_CUT
	miss_text = "claws at the air"
	miss_sound = "punchwoosh"
	item_d_type = "slash"

/datum/intent/unarmed/claw/rmb_ranged(atom/target, mob/user)
	if(user.stat >= UNCONSCIOUS)
		return
	if(ismob(target))
		var/mob/M = target
		var/list/targetl = list(target)
		var/mob/living/L = user
		var/taunticon = "taunt"
		var/custom_offset = 21
		var/taunt_message = "[user] taunts [M]!"
		var/is_pacifist = istype(L.patron, /datum/patron/divine/eora) || HAS_TRAIT(L, TRAIT_PACIFISM) //keeping it because its funny, yes even for deadite Eorans to just thumbs you down while the rest give the finger

		if(M.mind)
			if(is_pacifist)
				taunticon = "thumbsdown"
				custom_offset = 24
				taunt_message = "[user] berates [M] disapprovingly!"

			else if(!HAS_TRAIT(M, TRAIT_DEATHLESS) && HAS_TRAIT(L, TRAIT_DEATHLESS)) //RAGE AGAINST THE LYVING
				taunticon = "midfinger"
				custom_offset = 23
				taunt_message = "[user] flips [M] off with extreme prejudice!"

			L.play_overhead_private_rclickemote(targetl, taunticon, custom_offset)
			to_chat(M, span_taunt(taunt_message))
			user.visible_message(span_taunt(taunt_message), span_taunt(taunt_message), ignored_mobs = targetl)
			user.emote("taunt")
			user.changeNext_move(CLICK_CD_FAST) // Mostly to prevent spamming the animation too heavily.
		else
			if(is_pacifist)
				taunticon = "thumbsdown"
				custom_offset = 24
				taunt_message = "[user] berates [M] disapprovingly!"

			user.visible_message(span_taunt(taunt_message), span_taunt(taunt_message), ignored_mobs = targetl)
			user.emote("taunt")

			M.taunted(user)
			if(M.ai_controller)
				M.ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, user)
				M.ai_controller.set_blackboard_key(BB_HIGHEST_THREAT_MOB, user)
			var/datum/component/ai_aggro_system/aggro = M.GetComponent(/datum/component/ai_aggro_system)
			if(aggro)
				aggro.add_threat_to_mob(user, 300)
	return

/datum/intent/unarmed/shove
	name = "shove"
	icon_state = "inshove"
	attack_verb = list("shoves", "pushes")
	chargetime = 0
	noaa = TRUE
	force_autoaim = TRUE
	rmb_ranged = TRUE
	misscost = 5
	item_d_type = "blunt"

/datum/intent/unarmed/shove/get_damage_type()
	return null

/datum/intent/unarmed/shove/rmb_ranged(atom/target, mob/user)
	if(user.stat >= UNCONSCIOUS)
		return
	if(ismob(target))
		var/mob/M = target
		var/list/targetl = list(target)
		user.visible_message(span_blue("[user] shoos [M] away."), span_blue("I shoo [M] away."), ignored_mobs = targetl)
		if(M.mind)
			var/mob/living/L = user
			L.play_overhead_private_rclickemote(targetl, "dismiss")
			user.changeNext_move(CLICK_CD_FAST)	// Mostly to prevent spamming the animation too heavily.
			to_chat(M, span_blue("[user] shoos [M] away."))
		else
			M.shood(user)
	return

/datum/intent/unarmed/grab
	name = "grab"
	icon_state = "ingrab"
	attack_verb = list("grabs")
	chargetime = 0
	noaa = TRUE
	force_autoaim = TRUE
	rmb_ranged = TRUE
	releasedrain = 2
	misscost = 8
	candodge = TRUE
	canparry = TRUE
	item_d_type = "blunt"

/datum/intent/unarmed/grab/get_damage_type()
	return null

/datum/intent/unarmed/grab/rmb_ranged(atom/target, mob/user)
	if(user.stat >= UNCONSCIOUS)
		return
	if(ismob(target))
		var/mob/M = target
		var/list/targetl = list(target)
		user.visible_message(span_yellow("[user] beckons [M] to come closer."), span_yellow("I beckon [M] to come closer."), ignored_mobs = targetl)
		if(M.mind)
			var/mob/living/L = user
			L.play_overhead_private_rclickemote(targetl, "beckon")
			user.changeNext_move(CLICK_CD_FAST)	// Mostly to prevent spamming the animation too heavily.
			to_chat(M, span_yellow("[user] beckons [M] to come closer."))
		else
			M.beckoned(user)
	return

/datum/intent/unarmed/help
	name = "touch"
	icon_state = "intouch"
	chargetime = 0
	noaa = TRUE
	candodge = FALSE
	misscost = 0
	releasedrain = 0
	rmb_ranged = TRUE

/datum/intent/unarmed/help/get_damage_type()
	return null

/datum/intent/unarmed/help/rmb_ranged(atom/target, mob/user)
	if(user.stat >= UNCONSCIOUS)
		return
	if(ismob(target))
		var/mob/M = target
		var/list/targetl = list(target)
		user.visible_message(span_green("[user] waves friendly at [M]."), span_green("I wave friendly at [M]."), ignored_mobs = targetl)
		if(M.mind)	// Waving at an NPC doesn't need to show this.
			var/mob/living/L = user
			L.play_overhead_private_rclickemote(targetl, "wavefriendly")
			user.changeNext_move(CLICK_CD_FAST)	// Mostly to prevent spamming the animation too heavily.
			to_chat(M, span_green("[user] waves friendly at [M]."))
	return

/datum/intent/proc/natural_wbalance()
	if(masteritem)
		return WBALANCE_NORMAL
	return wbalance

/datum/intent/proc/is_red_swing()
	return swingdelay_type == SWINGDELAY_CANCEL || swingdelay_type == SWINGDELAY_CANCELSLOW

/datum/intent/proc/ai_ready()
	return world.time >= ai_next_use

/datum/intent/proc/mark_ai_used()
	if(ai_reuse_cooldown > 0)
		ai_next_use = world.time + ai_reuse_cooldown

/datum/intent/simple
	miss_text = "swings at nothing"
	miss_sound = "punchwoosh"

/datum/intent/simple/headbutt
	name = "headbutt"
	icon_state = "instrike"
	attack_verb = list("headbutts", "rams")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	hitsound = "punch_hard"
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 0
	candodge = TRUE
	canparry = TRUE
	miss_text = "rams nothing"
	miss_sound = "bluntwooshmed"
	item_d_type = "blunt"

/datum/intent/simple/claw
	name = "claw"
	icon_state = "instrike"
	attack_verb = list("claws", "pecks")
	animname = "cut"
	blade_class = BCLASS_CUT
	hitsound = "smallslash"
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	miss_text = "claws at nothing"
	miss_sound = "bladewooshsmall"
	item_d_type = "slash"

/datum/intent/simple/claw/simplewwnpc
	penfactor = PEN_MEDIUM
	clickcd = WOLF_ATTACK_SPEED

/datum/intent/simple/bite
	name = "bite"
	icon_state = "instrike"
	attack_verb = list("bites")
	animname = "bite"
	blade_class = BCLASS_CUT
	hitsound = "smallslash"
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	miss_text = "snaps at nothing"
	miss_sound = "bladewooshsmall"
	item_d_type = "stab"


/datum/intent/simple/axe
	name = "hack"
	icon_state = "instrike"
	attack_verb = list("hacks at", "chops at", "bashes")
	animname = "chop"
	blade_class = BCLASS_CUT
	hitsound = list("genchop", "genslash")
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	miss_text = "hacks at nothing"
	miss_sound = "bladewooshlarge"
	item_d_type = "slash"

/datum/intent/simple/spear
	name = "spear"
	icon_state = "instrike"
	attack_verb = list("stabs", "skewers")
	animname = "stab"
	blade_class = BCLASS_CUT
	hitsound = list("genthrust", "genstab")
	chargetime = 0
	penfactor = PEN_NONE
	swingdelay = 3
	candodge = TRUE
	canparry = TRUE
	miss_text = "thrusts at nothing"
	miss_sound = "bladewooshmed"
	item_d_type = "stab"

/datum/intent/bless
	name = "bless"
	icon_state = "inbless"
	no_attack = TRUE
	candodge = TRUE
	canparry = TRUE

/datum/intent/weep
	name = "weep"
	icon_state = "inweep"
	no_attack = TRUE
	candodge = FALSE
	canparry = FALSE

// Hand intents (i.e. prestidigitation)
/datum/intent/hand
	name = "hand"
	icon_state = "inuse"
	no_attack = TRUE
	candodge = FALSE
	canparry = FALSE
	noaa = TRUE

/datum/intent/hand/clean
	name = "clean"
	icon_state = "inclean"

/datum/intent/hand/voice
	name = "voice"
	icon_state = "invoice"

/datum/intent/hand/sense
	name = "sense"
	icon_state = "insense"

/datum/intent/hand/draw
	name = "draw"
	icon_state = "indraw"

/datum/intent/hand/spark
	name = "spark"
	icon_state = "inspark"

/datum/intent/hand/light
	name = "light"
	icon_state = "inlight"

/datum/intent/hand/convert
	name = "convert"
	icon_state = "inbless"

/datum/intent/effect
	blade_class = BCLASS_EFFECT

/datum/intent/effect/daze
	name = "dazing strike"
	desc = "A heavy strike aimed at the head to daze them."
	icon_state = "indaze"
	attack_verb = list("dazes")
	animname = "strike"
	hitsound = list('sound/combat/hits/blunt/daze_hit.ogg')
	penfactor = PEN_NONE
	swingdelay = 1 SECONDS
	damfactor = 1
	item_d_type = "blunt"
	intent_effect = /datum/status_effect/debuff/dazed
	target_parts = list(BODY_ZONE_HEAD)
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	candodge = FALSE
	canparry = FALSE
	swingdelay_type = SWINGDELAY_CANCEL
