#define STATE_SAFE			0
#define STATE_MARTYR		1
#define STATE_MARTYRULT		2

#define ULT_IDLE			0
#define ULT_INVOKING		1
#define ULT_ACTIVE			2
#define ULT_DYING			3

#define MARTYRWEAPON_TRAIT	"martyrweapon"

GLOBAL_LIST_INIT(martyr_weapons, list(
	"Sword" = /obj/item/rogueweapon/sword/long/martyr,
	"Axe" = /obj/item/rogueweapon/greataxe/steel/doublehead/martyr,
	"Mace" = /obj/item/rogueweapon/mace/goden/martyr,
	"Trident" = /obj/item/rogueweapon/spear/partizan/martyr,
))

/datum/component/martyrweapon
	var/safe_area = /area/rogue/indoors/town/church
	var/cooldown = 30 MINUTES
	var/next_activation = 0
	var/end_activation = 0
	/// How long invoking the ult takes.
	var/invoke_time = 5 SECONDS
	/// Where lightning lands around the wielder on each beat of the 2-min ult's windup.
	var/list/storm_dirs = list(list(EAST, WEST), list(NORTH, SOUTH), list(NORTHEAST, NORTHWEST, SOUTHEAST, SOUTHWEST))
	var/martyr_duration = 6 MINUTES
	var/safe_duration = 9 MINUTES
	var/ultimate_duration = 2 MINUTES
	/// Percent chance for a vowed strike to set the target ablaze.
	var/ignite_chance = 2
	var/stat_bonus_martyr = 3
	/// Traits granted by every ult
	var/list/traits_applied = list(TRAIT_NOPAIN, TRAIT_NOPAINSTUN, TRAIT_NOMOOD, TRAIT_NOHUNGER, TRAIT_NOBREATH, TRAIT_DEATHLESS, TRAIT_BLOODLOSS_IMMUNE, TRAIT_LONGSTRIDER, TRAIT_STRONGBITE, TRAIT_STRENGTH_UNCAPPED, TRAIT_GRABIMMUNE, TRAIT_TEMPO)
	/// Traits granted on top for the lethal ult
	var/list/vow_traits = list(TRAIT_ZJUMP, TRAIT_NOFALLDAMAGE2)
	/// Skills raised for the 2-min ult
	var/list/ult_skills = list(
		/datum/skill/misc/athletics,
		/datum/skill/combat/swords,
		/datum/skill/combat/axes,
		/datum/skill/combat/polearms,
		/datum/skill/combat/maces,
		/datum/skill/combat/unarmed,
	)
	var/mob/living/carbon/human/current_holder
	var/phase = ULT_IDLE
	var/current_state = STATE_SAFE
	var/last_mark

	var/list/active_intents
	var/list/active_intents_wielded
	var/list/inactive_intents
	var/list/inactive_intents_wielded

	var/active_safe_damage
	var/active_safe_damage_wielded

/datum/component/martyrweapon/Initialize(list/intents, list/intents_w, active_damage, active_damage_wielded)
	if(!isitem(parent))
		return COMPONENT_INCOMPATIBLE

	var/obj/item/I = parent
	active_intents = intents
	active_intents_wielded = intents_w
	inactive_intents = I.possible_item_intents
	inactive_intents_wielded = I.gripped_intents
	active_safe_damage = active_damage
	active_safe_damage_wielded = active_damage_wielded

	RegisterSignal(parent, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equip))
	RegisterSignal(parent, COMSIG_ITEM_DROPPED, PROC_REF(on_drop))
	RegisterSignal(parent, COMSIG_ITEM_AFTERATTACK, PROC_REF(item_afterattack))
	RegisterSignal(parent, COMSIG_PARENT_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent, COMSIG_ITEM_BROKEN, PROC_REF(on_item_broken))

	SSroguemachine.martyrweapon = parent

/datum/component/martyrweapon/Destroy(force, silent)
	STOP_PROCESSING(SSdcs, src)
	if(SSroguemachine.martyrweapon == parent)
		SSroguemachine.martyrweapon = null
	if(phase == ULT_DYING || (phase == ULT_ACTIVE && current_state != STATE_SAFE))
		killhost()
	current_holder = null
	return ..()

/datum/component/martyrweapon/process()
	if(QDELETED(current_holder))
		deactivate()
		current_holder = null
		return
	var/time_left = end_activation - world.time
	if(time_left <= 0)
		handle_end()
		return
	var/mark = CEILING(time_left / (1 MINUTES), 1) * 60
	if(time_left <= 10 SECONDS)
		mark = 10
	else if(time_left <= 30 SECONDS)
		mark = 30
	if(mark == last_mark)
		return
	last_mark = mark
	switch(mark)
		if(10)
			to_chat(current_holder, span_crit("This is it."))
		if(30)
			to_chat(current_holder, span_notice("I'm running out of tyme."))
		else
			to_chat(current_holder, span_notice("[mark / 60] minute[mark > 60 ? "s" : ""] left."))

/datum/component/martyrweapon/proc/handle_end()
	deactivate()
	if(current_state != STATE_SAFE)
		current_holder.freak_out()
		deathprocess()
		return
	var/sheltered = istype(get_area(current_holder), safe_area)
	if(!sheltered)
		for(var/turf/T in view(world.view, current_holder))	//One last mercy check to see if it fizzles out while the church is on-screen.
			if(istype(get_area(T), safe_area))
				sheltered = TRUE
				break
	if(sheltered)
		to_chat(current_holder, span_notice("The weapon fizzles out, its energies dissipating across the holy grounds."))
		return
	to_chat(current_holder, span_notice("The weapon begins to fizzle out, but the energy has nowhere to go!"))
	current_holder.freak_out()
	if(prob(35))
		deathprocess()
	else
		to_chat(current_holder, span_notice("You manage to endure it, this time."))

/datum/component/martyrweapon/proc/deathprocess()
	phase = ULT_DYING
	current_holder.Stun(16000, 1, 1)	//Even if you glitch out to survive you're still permastunned, you are not meant to come back from this
	current_holder.Knockdown(16000, 1, 1)
	current_holder.set_cmode(FALSE)
	lightning_strike_heretics(current_holder)
	for(var/stage in 1 to 3)
		addtimer(CALLBACK(src, PROC_REF(death_stage), stage), stage * 7 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(killhost)), 45 SECONDS)

/datum/component/martyrweapon/proc/death_stage(stage)
	if(QDELETED(current_holder))
		return
	var/mob/living/carbon/human/H = current_holder
	switch(stage)
		if(1)
			H.visible_message(span_warning("[H] twitches and writhes from godly energies!"), span_warning("You can feel the weapon tap into your very being, pulling apart your body!"))
			H.playsound_local(H, 'sound/health/fastbeat.ogg', 100)
		if(2)
			H.visible_message(span_warning("[H]'s body contorts, bones splitting apart, tearing through flesh and fabric!"), span_warning("Your bones break and crack, splintering from your flesh as the power of [H.patron.name] overwhelms you."))
			H.emote_scream()
			playsound(H, pick('sound/combat/fracture/headcrush (1).ogg', 'sound/combat/fracture/fracturewet (1).ogg'), 100)
		if(3)
			H.visible_message(span_warning("[H] ceases to move, and lets out one final gasp. It sounds content, despite the state of their body."), span_warning("Your body is nearly gone. Yet a sense of bliss and fulfillment washes over you. [H.patron.name] blessed you with this opportunity. Your Oath is fulfilled."))
			H.playsound_local(H, 'sound/magic/ahh1.ogg', 100)

/datum/component/martyrweapon/proc/killhost()
	var/mob/living/carbon/human/H = current_holder
	phase = ULT_IDLE
	current_holder = null
	if(QDELETED(H))
		return
	H.visible_message(span_info("[H] fades away."), span_info("Your life led up to this moment. In the face of the decay of the world, you endured. Now you rest. You feel your soul shed from its mortal coils, and the embrace of [H.patron.name]"))
	H.dust(drop_items = TRUE)

/datum/component/martyrweapon/proc/item_afterattack(obj/item/source, atom/target, mob/user, proximity_flag, click_parameters)
	if(phase != ULT_ACTIVE || !proximity_flag)
		return
	if(isobj(target))
		target.spark_act()
		target.fire_act()
	else if(isliving(target) && current_state != STATE_SAFE && prob(ignite_chance))
		var/mob/living/M = target
		M.adjust_fire_stacks(5)
		M.ignite_mob()

/datum/component/martyrweapon/proc/on_equip(datum/source, mob/user, slot)
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	if(phase != ULT_IDLE)
		if(H != current_holder)
			to_chat(H, span_warn("It slips from my grasp. It is sworn to another."))
			H.dropItemToGround(parent, TRUE)
		return
	if(HAS_TRAIT(H, TRAIT_ROTMAN) || HAS_TRAIT(H, TRAIT_DEATHLESS))	//Can't be a Martyr if you're undead already.
		to_chat(H, span_warn("It burns and sizzles! It does not tolerate my pallid flesh!"))
		H.dropItemToGround(parent)
		return
	switch(H.mind?.assigned_role)
		if("Martyr")
			to_chat(H, span_warning("The weapon binds to you."))
		if("Bishop")
			to_chat(H, span_warning("You feel the shocking sensation as the weapon attempts to bind to you. You know it will kill you. You can still drop it, and leave it for the Oathed."))
		else
			to_chat(H, span_warn("It slips from my grasp. I can't get a hold."))
			H.dropItemToGround(parent)
			return
	RegisterSignal(H, COMSIG_CLICK_ALT, PROC_REF(altclick), override = TRUE)
	current_holder = H

//IF it gets dropped, somehow (likely delimbing), turn it off immediately.
/datum/component/martyrweapon/proc/on_drop(datum/source, mob/user)
	if(user != current_holder)
		return
	if(phase == ULT_ACTIVE && current_state == STATE_SAFE)
		deactivate()
	if(phase == ULT_IDLE)
		UnregisterSignal(user, COMSIG_CLICK_ALT)
		current_holder = null

/datum/component/martyrweapon/proc/altclick(mob/living/source)
	SIGNAL_HANDLER
	if(can_invoke(source))
		INVOKE_ASYNC(src, PROC_REF(offer_ult), source)

/datum/component/martyrweapon/proc/can_invoke(mob/living/user)
	var/obj/item/I = parent
	if(user != current_holder || phase != ULT_IDLE || I.obj_broken || world.time <= next_activation || user.incapacitated())
		return FALSE
	if(user.get_active_held_item() != parent)
		to_chat(user, span_info("You must be holding the weapon in your active hand!"))
		return FALSE
	return TRUE

/datum/component/martyrweapon/proc/offer_ult(mob/living/user)
	var/state = STATE_SAFE
	if(istype(get_area(user), safe_area))	//The SAFE option
		if(alert(user, "You are within holy grounds. Do you wish to call your god to aid in its defense? (You will live if the duration ends within the Church.)", "Your Oath", "Yes", "No") != "Yes")
			return
	else	//The NOT SAFE option
		if(alert(user, "Your purpose calls to you, as you call upon the Deca. Do you wish to fulfill your Oath of Vengeance? You will not survive.", "Your Oath", "Yes", "No") != "Yes")
			return
		switch(alert(user, "This is it for you. For how long will your fire last? Remember, the brightest flame burns briefest.","Your Oath", "Six Minutes", "Two Minutes", "Nevermind"))
			if("Six Minutes")
				state = STATE_MARTYR
			if("Two Minutes")
				state = STATE_MARTYRULT
			else
				to_chat(user, "You reconsider. It is not the right moment.")
				return
	if(!QDELETED(src) && can_invoke(user))
		invoke_ult(state)

//This is called once all the checks are passed and the options are made by the player to commit.
/datum/component/martyrweapon/proc/invoke_ult(state)
	var/obj/item/I = parent
	var/mob/living/carbon/human/H = current_holder
	phase = ULT_INVOKING
	ADD_TRAIT(I, TRAIT_NODROP, MARTYRWEAPON_TRAIT)	//You're committed, now.
	I.resistance_flags |= INDESTRUCTIBLE
	H.visible_message(span_notice("[H] begins invoking their Oath!"), span_notice("You begin to invoke your oath. Loosen your grip or holster [I] to relent."))
	var/sigil_type = /obj/effect/temp_visual/martyr_sigil
	var/glow = PATRON_COLOR_UNDIVIDED
	var/list/chant = list("FOR THE HUMEN!", "FOR THE DECA!", "FOR PSYDONIA!")
	switch(state)
		if(STATE_MARTYR)
			sigil_type = /obj/effect/temp_visual/martyr_sigil/sun
			glow = PATRON_COLOR_ASTRATA
			chant = list("O' ASTRATA", "LIGHT MY PYRE", "SET THE NITE ON FYRE!")
			H.playsound_local(H, 'sound/magic/charging_fire.ogg', 100, FALSE)
		if(STATE_MARTYRULT)
			sigil_type = /obj/effect/temp_visual/martyr_sigil/storm
			chant = null
			H.balloon_alert_to_viewers("<font color='[COLOR_YELLOW]'>WE WILL SEE HER LIGHT TOGETHER</font>", linger = invoke_time)
			H.playsound_local(H, 'sound/misc/martyrultcharge.ogg', 100, FALSE)
	var/obj/effect/temp_visual/martyr_sigil/sigil = new sigil_type(null, invoke_time)
	H.vis_contents += sigil
	var/obj/effect/dummy/lighting_obj/moblight/halo = H.mob_light(glow, 4, 2, invoke_time + 1 SECONDS)
	H.add_movespeed_modifier(MARTYRWEAPON_TRAIT, override = TRUE, multiplicative_slowdown = CHARGING_SLOWDOWN_MEDIUM)

	var/datum/progressbar/progbar = new(H, invoke_time, H)
	var/start_time = world.time
	var/beat = 0
	var/gripped = FALSE
	while(world.time < start_time + invoke_time && !QDELETED(src) && !QDELETED(H) && H.is_holding(I))
		if(gripped && !I.wielded && !I.altgripped)
			break
		gripped = I.wielded || I.altgripped
		if(beat < 3 && world.time >= start_time + beat * invoke_time / 3)
			beat++
			if(chant)
				H.balloon_alert_to_viewers("<font color='[PATRON_COLOR_UNDIVIDED]'>[chant[beat]]</font>")
			switch(state)
				if(STATE_SAFE)
					for(var/i in 1 to beat + 1)
						new /obj/effect/temp_visual/heal_rogue(get_turf(H), PATRON_COLOR_UNDIVIDED)
				if(STATE_MARTYR)
					H.vis_contents += new /obj/effect/temp_visual/scorch_flash
					playsound(H, 'sound/magic/whiteflame.ogg', 25 * beat, FALSE)
				if(STATE_MARTYRULT)
					for(var/dir in storm_dirs[beat])
						new /obj/effect/temp_visual/thunderstrike_actual(get_step(H, dir))
					playsound(H, 'sound/magic/lightning.ogg', 25 * beat, FALSE)
		stoplag(1)
		progbar.update(world.time - start_time)
	qdel(progbar)
	H.remove_movespeed_modifier(MARTYRWEAPON_TRAIT)
	if(QDELETED(src))
		return

	if(world.time < start_time + invoke_time || QDELETED(H) || H.stat == DEAD || !H.is_holding(I))
		phase = ULT_IDLE
		REMOVE_TRAIT(I, TRAIT_NODROP, MARTYRWEAPON_TRAIT)
		I.resistance_flags = initial(I.resistance_flags)
		qdel(sigil)
		qdel(halo)
		SEND_SOUND(H, sound(null))
		H.visible_message(span_notice("[H]'s Oath goes unspoken."), span_notice("My Oath goes unspoken."))
		if(QDELETED(H) || !H.is_holding(I))
			on_drop(I, H)
		return

	phase = ULT_ACTIVE
	current_state = state
	last_mark = null

	if(I.altgripped)
		I.ungrip(H, FALSE)
	I.damtype = BURN	//Changes weapon damage type to fire
	I.possible_item_intents = active_intents
	I.gripped_intents = active_intents_wielded
	I.slot_flags = null	//Can't sheathe a burning sword
	I.obj_integrity = I.max_integrity

	H.energy = H.max_energy
	H.stamina = 0
	for(var/trait in traits_applied)
		ADD_TRAIT(H, trait, MARTYRWEAPON_TRAIT)
	if(state != STATE_SAFE)
		I.max_blade_int = 9999
		for(var/trait in vow_traits)
			ADD_TRAIT(H, trait, MARTYRWEAPON_TRAIT)
		H.adjust_skillrank_down_to(/datum/skill/combat/wrestling, SKILL_LEVEL_NONE, TRUE)
		SEND_SOUND(H, sound(null))
		for(var/mob/living/carbon/M in viewers(world.view, H))
			M.lightning_flashing = TRUE
			M.update_sight()
			addtimer(CALLBACK(M, TYPE_PROC_REF(/mob/living/carbon, reset_lightning)), 2)
	I.blade_int = I.max_blade_int

	switch(state)
		if(STATE_SAFE)	//Lowered damage due to BURN damage type and SAFE activation
			end_activation = world.time + safe_duration
			I.force = active_safe_damage
			I.force_wielded = active_safe_damage_wielded
			I.update_force_dynamic()
			H.finish_spell_visual_effects(PATRON_COLOR_UNDIVIDED)
			playsound(H, 'sound/magic/undivided_bless.ogg', 100, FALSE)
		if(STATE_MARTYR)
			end_activation = world.time + martyr_duration
			new /obj/effect/temp_visual/sunstrike(get_turf(H))
			playsound(H, 'sound/magic/astrata_choir.ogg', 100, FALSE)
			H.STASTR += stat_bonus_martyr
			H.STACON += stat_bonus_martyr
			H.STAWIL += stat_bonus_martyr
			H.STAINT += stat_bonus_martyr
			H.STAPER += stat_bonus_martyr
			H.STALUC += stat_bonus_martyr
			H.cmode_music = 'sound/music/combat_martyr.ogg'
			to_chat(H, span_warning("I can feel my muscles nearly burst from power! I can jump great heights!"))
		if(STATE_MARTYRULT)
			end_activation = world.time + ultimate_duration
			for(var/dir in GLOB.alldirs)
				new /obj/effect/temp_visual/thunderstrike_actual(get_step(H, dir))
			playsound(H, 'sound/magic/lightning.ogg', 100, FALSE)
			H.STASTR = 20
			H.STASPD = 20
			H.STACON = 20
			H.STAWIL = 20
			H.STAINT = 20
			H.STAPER = 20
			H.STALUC = 20
			for(var/skill in ult_skills)
				H.adjust_skillrank_up_to(skill, SKILL_LEVEL_LEGENDARY, FALSE)
			ADD_TRAIT(H, TRAIT_INFINITE_STAMINA, MARTYRWEAPON_TRAIT)
			H.cmode_music = 'sound/music/combat_martyrult.ogg'
			to_chat(H, span_warning("I can jump great heights!"))

	I.override_state = "[initial(I.icon_state)][state == STATE_SAFE ? "_on" : "_ulton"]"
	update_sprites()
	H.update_a_intents()
	if(H.cmode)
		H.play_cmode_music()
	else
		H.set_cmode(TRUE)
	START_PROCESSING(SSdcs, src)

//This is called regardless of the activated state (safe or not)
/datum/component/martyrweapon/proc/deactivate()
	var/obj/item/I = parent
	STOP_PROCESSING(SSdcs, src)
	phase = ULT_IDLE
	next_activation = world.time + cooldown
	REMOVE_TRAIT(I, TRAIT_NODROP, MARTYRWEAPON_TRAIT)	//The weapon can be moved by the Priest again (or used, I suppose)
	if(I.altgripped)
		I.ungrip(current_holder, FALSE)
	I.damtype = initial(I.damtype)
	I.possible_item_intents = inactive_intents
	I.gripped_intents = inactive_intents_wielded
	I.force = initial(I.force)
	I.force_wielded = initial(I.force_wielded)
	I.update_force_dynamic()
	I.resistance_flags = initial(I.resistance_flags)
	I.slot_flags = initial(I.slot_flags)	//Returns its ability to be sheathed
	I.obj_integrity = I.max_integrity
	I.max_blade_int = initial(I.max_blade_int)
	I.blade_int = I.max_blade_int
	I.override_state = null
	update_sprites()
	if(QDELETED(current_holder))
		return
	for(var/trait in traits_applied + vow_traits + TRAIT_INFINITE_STAMINA)
		REMOVE_TRAIT(current_holder, trait, MARTYRWEAPON_TRAIT)
	current_holder.update_a_intents()

/datum/component/martyrweapon/proc/update_sprites()
	var/obj/item/I = parent
	I.icon_state = "[I.override_state || initial(I.icon_state)][I.wielded ? "1" : ""]"
	I.item_state = I.override_state ? I.icon_state : initial(I.item_state)
	current_holder?.update_inv_hands()

/datum/component/martyrweapon/proc/on_item_broken(datum/source)
	SIGNAL_HANDLER
	var/obj/item/I = parent
	I.visible_message(span_danger("[I] begins to glimmer and whine. It's changing..!"))
	addtimer(CALLBACK(src, PROC_REF(reforge), GLOB.martyr_weapons[pick(GLOB.martyr_weapons)]), 5 SECONDS)

/datum/component/martyrweapon/proc/reforge(weapontype, atom/location)
	var/obj/item/I = parent
	var/condition = I.obj_broken ? 1 : I.obj_integrity / I.max_integrity
	SSroguemachine.martyrweapon = null
	var/obj/item/rogueweapon/newweapon = new weapontype(location || get_turf(I))
	newweapon.obj_integrity = round(newweapon.max_integrity * condition)
	var/datum/component/martyrweapon/heir = newweapon.GetComponent(/datum/component/martyrweapon)
	heir.next_activation = next_activation
	newweapon.visible_message(span_danger("[I] dissolves into mere dust, and [newweapon] hardens in its stead."))
	qdel(I)
	return newweapon

/datum/component/martyrweapon/proc/on_examine(datum/source, mob/user, list/examine_list)
	if(user == current_holder)
		examine_list += span_notice("It looks to be bound to you. Alt + right click to activate it.")
	if(phase == ULT_ACTIVE)
		examine_list += span_warningbig("It is lit afire by godly energies!")
		if(user == current_holder)
			examine_list += span_warningbig("<i>SLAY THE HERETICS! TAKE THEM WITH YOU!</i>")
	else if(world.time < next_activation)
		examine_list += span_notice("The time remaining until it is prepared: [CEILING((next_activation - world.time) / (1 MINUTES), 1)] minutes.")
	else
		examine_list += span_notice("It looks ready to be used again.")

/datum/component/martyrweapon/proc/lightning_strike_heretics(mob/user)
	for(var/mob/living/carbon/human/M in viewers(world.view, user))
		M.lightning_flashing = TRUE
		M.update_sight()
		addtimer(CALLBACK(M, TYPE_PROC_REF(/mob/living/carbon, reset_lightning)), 2)
		if(istype(M.patron, /datum/patron/inhumen))
			var/turf/T = get_step(get_step(M, NORTH), NORTH)
			T?.Beam(M, icon_state="lightning[rand(1,12)]", time = 5)
			M.visible_message(span_warning("[M] gets struck down by the Ten!"), span_warning("The Ten curse you! You stood too close to one of their devout!"))
			M.electrocution_animation(20)
			M.adjust_fire_stacks(5)
			M.ignite_mob()
			playsound(M, 'sound/magic/lightning.ogg', 100, FALSE)

/obj/effect/temp_visual/martyr_sigil
	icon = 'icons/effects/96x96.dmi'
	icon_state = "imbuement2"
	layer = SIGIL_LAYER
	appearance_flags = RESET_COLOR|RESET_ALPHA|RESET_TRANSFORM
	pixel_x = -32
	pixel_y = -32
	randomdir = FALSE
	fade_time = 5

/obj/effect/temp_visual/martyr_sigil/Initialize(mapload, set_dur)
	duration = set_dur
	. = ..()
	transform = matrix() * 0.2
	alpha = 0
	animate(src, transform = matrix(), alpha = 255, time = duration)

/obj/effect/temp_visual/martyr_sigil/sun
	icon = 'icons/effects/160x160.dmi'
	icon_state = "sun"
	pixel_x = -64
	pixel_y = -64

/obj/effect/temp_visual/martyr_sigil/storm
	icon = 'icons/effects/160x160.dmi'
	icon_state = "warded"
	pixel_x = -64
	pixel_y = -64

/obj/effect/temp_visual/sunstrike
	icon = 'icons/effects/32x96.dmi'
	icon_state = "sunstrike"
	layer = MASSIVE_OBJ_LAYER
	light_outer_range = 4
	light_color = PATRON_COLOR_ASTRATA
	duration = 12

/obj/item/proc/holysee_rejects(mob/user)
	if(!ishuman(user))
		return TRUE
	var/mob/living/carbon/human/H = user
	if(H.job in GLOB.church_positions)
		return FALSE
	if(!istype(H.patron, /datum/patron/inhumen))
		to_chat(H, span_warning("A painful jolt across your entire body sends you to the ground. You cannot touch [src]."))
		H.emote("groan", forced = TRUE)
		H.Stun(10)
		return TRUE
	to_chat(H, span_warning("YOU FOOL! IT IS ANATHEMA TO YOU! GET AWAY!"))
	H.Stun(40)
	H.Knockdown(40)
	var/datum/component/martyrweapon/marty = GetComponent(/datum/component/martyrweapon)
	if(marty?.phase == ULT_ACTIVE) //Inhumens are touching this while it's active, very fucking stupid of them
		visible_message(span_warning("[H] lets out a painful shriek as [src] lashes out at them!"))
		H.emote("agony")
		H.adjust_fire_stacks(5)
		H.ignite_mob()
	return TRUE

/datum/job/roguetown/martyr
	title = "Martyr"
	flag = MARTYR
	department_flag = CHURCHMEN
	faction = "Station"
	tutorial = "Martyrs are hand-picked among the most devout of the Holy See. They are given one of the See's cherished relics to protect the Church, and to inspire hope and lead by example of grace, kindness and vicious intolerance to any who do not share the belief of the Ten. They have sworn an Oath in the sight of the gods, and will fulfill it to the bitter end."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	allowed_patrons = list(/datum/patron/divine/undivided)
	outfit = /datum/outfit/job/roguetown/martyr
	min_pq = 10 //Cus it's a Martyr of the Ten. Get it.
	max_pq = null
	round_contrib_points = 4
	quest_claim_barred = TRUE
	total_positions = 1
	spawn_positions = 1
	display_order = JDO_MARTYR

	give_bank_account = TRUE

	cmode_music = 'sound/music/combat_martyrsafe.ogg'
	job_traits = list(TRAIT_HEAVYARMOR, TRAIT_STEELHEARTED, TRAIT_SILVER_BLESSED, TRAIT_EMPATH, TRAIT_MEDICINE_EXPERT, TRAIT_DUALWIELDER, TRAIT_CLERGY, TRAIT_TEMPO)

	//No undeath-adjacent virtues for a role that can sacrifice itself. The Ten like their sacrifices 'pure'. (I actually didn't want to code returning those virtue traits post-sword use)
	//They get those traits during sword activation, anyway.
	//Dual wielder is there to stand-in for ambidextrous in case they activate their sword in their off-hand.
	virtue_restrictions = list(/datum/virtue/utility/noble, /datum/virtue/combat/second_chance, /datum/virtue/utility/hollow, /datum/virtue/combat/dualwielder, /datum/virtue/utility/zchurch_keyholder)
	quirk_restrictions = list(/datum/quirk/noble)
	vice_restrictions = list(/datum/charflaw/silverweakness, /datum/charflaw/wanted)

	advclass_cat_rolls = list(CTAG_MARTYR = 2)
	job_subclasses = list(
		/datum/advclass/martyr
	)
	has_subprefs = FALSE // only one subclass

/datum/advclass/martyr
	name = "Martyr"
	tutorial = "Martyrs are hand-picked among the most devout of the Holy See. They are given one of the See's cherished relics to protect the Church, and to inspire hope and lead by example of grace, kindness and vicious intolerance to any who do not share the belief of the Ten. They have sworn an Oath in the sight of the gods, and will fulfill it to the bitter end."
	outfit = /datum/outfit/job/roguetown/martyr/basic
	subclass_languages = list(/datum/language/grenzelhoftian)
	category_tags = list(CTAG_MARTYR)
	subclass_stats = list(
		STATKEY_CON = 3,
		STATKEY_WIL = 3,
		STATKEY_STR = 2,
		STATKEY_PER = 1,
		STATKEY_INT = 1
	)
	subclass_skills = list(
	//No, they don't get any miracles. Their miracle is being able to use their weapon at all.
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/cooking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_NOVICE,
	)
	subclass_stashed_items = list(
		"The Verses and Acts of the Ten" = /obj/item/book/rogue/bibble,
	)

/datum/outfit/job/roguetown/martyr
	job_bitflag = BITFLAG_HOLY_WARRIOR

/datum/outfit/job/roguetown/martyr/basic/pre_equip(mob/living/carbon/human/H)
	..()
	H.adjust_blindness(-3)
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/holysee
	belt = /obj/item/storage/belt/rogue/leather/plaquegold
	beltr = /obj/item/storage/keyring/church
	beltl = /obj/item/storage/belt/rogue/pouch/coins/rich
	backr = /obj/item/storage/backpack/rogue/satchel
	backl = /obj/item/rogueweapon/shield/tower/holysee
	l_hand = /obj/item/rogueweapon/scabbard/gwstrap
	gloves = /obj/item/clothing/gloves/roguetown/plate/holysee
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/holysee
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	pants = /obj/item/clothing/under/roguetown/platelegs/holysee
	cloak = /obj/item/clothing/cloak/holysee
	id = /obj/item/clothing/neck/roguetown/psicross/silver/undivided
	backpack_contents = list(
		/obj/item/rope/chain = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/silver = 1,
		/obj/item/rogueweapon/scabbard/sheath = 1,
		/obj/item/mini_flagpole/church,
		)
	H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/knight]
	H.AddComponent(/datum/component/wise_tree_alert)
	if(H.mind)
		var/helmets = list("Holy Silver Bascinet","Holy Silver Armet")
		var/helmets_choice = tgui_input_list(H, "Choose your helmet.", "TAKE UP ARMS", helmets)
		H.set_blindness(0)
		switch(helmets_choice)
			if("Holy Silver Bascinet")
				head = /obj/item/clothing/head/roguetown/helmet/heavy/holysee
			if("Holy Silver Armet")
				head = /obj/item/clothing/head/roguetown/helmet/heavy/holysee/alt
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_UPPER_CLASS, H)

/obj/item/rogueweapon/sword/long/martyr
	force = 30
	force_wielded = 36
	icon_state = "martyrsword"
	item_state = "martyrsword"
	lefthand_file = 'icons/mob/inhands/weapons/roguemartyr_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/roguemartyr_righthand.dmi'
	name = "divine longsword"
	desc = "A relic from the Holy See's own vaults; a blessed silver longsword, marked with the ten-pointed sigil of Astrata's undivided might. </br>It simmers with godly energies, and will only yield to the hands of those who have taken the Oath."
	parrysound = "bladedmedium"
	dropshrink = 1
	smeltresult = null
	is_silver = TRUE
	is_important = TRUE
	special = /datum/special_intent/martyr_blazing_sweep_sword
	master_item_intents = null

/obj/item/rogueweapon/sword/long/martyr/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE\
	)

/datum/intent/sword/cut/martyr
	item_d_type = "fire"

/datum/intent/sword/thrust/martyr
	item_d_type = "fire"
	blade_class = BCLASS_PICK // so our armor-piercing attacks in ult mode can do crits(against most armors, not having crit)

/datum/intent/sword/strike/martyr
	item_d_type = "fire"
	blade_class = BCLASS_SMASH

/datum/intent/sword/cut/long/martyr
	item_d_type = "fire"

/datum/intent/sword/chop/long/martyr
	item_d_type = "fire"

/obj/item/rogueweapon/sword/long/martyr/Initialize(mapload)
	. = ..()
	if(SSroguemachine.martyrweapon)
		return INITIALIZE_HINT_QDEL
	AddComponent(\
		/datum/component/martyrweapon,\
		list(/datum/intent/sword/cut/martyr, /datum/intent/sword/thrust/martyr, /datum/intent/sword/strike/martyr),\
		list(/datum/intent/sword/cut/long/martyr, /datum/intent/sword/thrust/martyr, /datum/intent/sword/strike/martyr, /datum/intent/sword/chop/long/martyr),\
		20,\
		25\
	)

/obj/item/rogueweapon/sword/long/martyr/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/rogueweapon/sword/long/martyr/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen") return list("shrink" = 0.5, "sx" = -14, "sy" = -8, "nx" = 15, "ny" = -7, "wx" = -10, "wy" = -5, "ex" = 7, "ey" = -6, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0, "nturn" = -13, "sturn" = 110, "wturn" = -60, "eturn" = -30, "nflip" = 1, "sflip" = 1, "wflip" = 8, "eflip" = 1)
			if("wielded") return list("shrink" = 0.5,"sx" = 9,"sy" = -2,"nx" = -7,"ny" = 0,"wx" = -9,"wy" = -0.2,"ex" = 9,"ey" = -0.2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 5,"sturn" = -190,"wturn" = -170,"eturn" = -10,"nflip" = 8,"sflip" = 8,"wflip" = 1,"eflip" = 0)
			if("onback") return list("shrink" = 0.5, "sx" = -1, "sy" = 2, "nx" = 0, "ny" = 2, "wx" = 2, "wy" = 1, "ex" = 0, "ey" = 1, "nturn" = 0, "sturn" = 0, "wturn" = 70, "eturn" = 15, "nflip" = 1, "sflip" = 1, "wflip" = 1, "eflip" = 1, "northabove" = 1, "southabove" = 0, "eastabove" = 0, "westabove" = 0)
			if("onbelt") return list("shrink" = 0.4, "sx" = -4, "sy" = -6, "nx" = 5, "ny" = -6, "wx" = 0, "wy" = -6, "ex" = -1, "ey" = -6, "nturn" = 100, "sturn" = 156, "wturn" = 90, "eturn" = 180, "nflip" = 0, "sflip" = 0, "wflip" = 0, "eflip" = 0, "northabove" = 0, "southabove" = 1, "eastabove" = 1, "westabove" = 0)
			if("altgrip") return list("shrink" = 0.5,"sx" = 4,"sy" = 0,"nx" = -7,"ny" = 1,"wx" = -8,"wy" = 0,"ex" = 8,"ey" = -1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -135,"sturn" = -35,"wturn" = 45,"eturn" = 145,"nflip" = 8,"sflip" = 8,"wflip" = 1,"eflip" = 0)

/obj/item/rogueweapon/greataxe/steel/doublehead/martyr
	force = 20
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, /datum/intent/axe/chop/heavy, /datum/intent/axe/sweep)
	icon_state = "martyraxe"
	item_state = "martyraxe"
	name = "divine axe"
	desc = "A relic from the Holy See's own vaults; a blessed silver axe, marked with the ten-pointed sigil of Astrata's undivided might. </br>It simmers with godly energies, and will only yield to the hands of those who have taken the Oath."
	minstr = 11
	max_blade_int = 300
	wdefense = 4
	wdefense_wbonus = 4
	smeltresult = null
	is_silver = TRUE
	is_important = TRUE
	special = /datum/special_intent/martyr_blazing_sweep

/obj/item/rogueweapon/greataxe/steel/doublehead/martyr/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE\
	)

/datum/intent/axe/cut/long/martyr
	item_d_type = "fire"

/datum/intent/axe/cut/martyr
	item_d_type = "fire"

/datum/intent/axe/chop/long/martyr
	item_d_type = "fire"

/datum/intent/axe/chop/martyr
	item_d_type = "fire"
	swingdelay = 5

/datum/intent/axe/chop/heavy/martyr
	item_d_type = "fire"

/datum/intent/axe/sweep/martyr
	item_d_type = "fire"

/datum/intent/axe/bash/martyr
	item_d_type = "fire"
	blade_class = BCLASS_SMASH

/obj/item/rogueweapon/greataxe/steel/doublehead/martyr/Initialize(mapload)
	. = ..()
	if(SSroguemachine.martyrweapon)
		return INITIALIZE_HINT_QDEL
	AddComponent(\
		/datum/component/martyrweapon,\
		list(/datum/intent/axe/cut/martyr, /datum/intent/axe/chop/martyr, /datum/intent/axe/bash/martyr),\
		list(/datum/intent/axe/cut/long/martyr, /datum/intent/axe/chop/long/martyr, /datum/intent/axe/chop/heavy/martyr, /datum/intent/axe/sweep/martyr),\
		15,\
		30\
	)

/obj/item/rogueweapon/greataxe/steel/doublehead/martyr/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/rogueweapon/mace/goden/martyr
	force = 20
	force_wielded = 35
	wdefense = 6
	possible_item_intents = list(/datum/intent/mace/strike)
	gripped_intents = list(/datum/intent/mace/strike/grand, /datum/intent/mace/smash/grand, /datum/intent/effect/daze, /datum/intent/effect/hobble)
	icon_state = "martyrmace"
	item_state = "martyrmace"
	name = "divine mace"
	desc = "A relic from the Holy See's own vaults; a blessed silver mace, marked with the ten-pointed sigil of Astrata's undivided might. </br>It simmers with godly energies, and will only yield to the hands of those who have taken the Oath."
	smeltresult = null
	is_silver = TRUE
	is_important = TRUE
	special = /datum/special_intent/martyr_volcano_slam

/obj/item/rogueweapon/mace/goden/martyr/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE\
	)

/datum/intent/mace/strike/martyr
	item_d_type = "fire"

/datum/intent/mace/strike/grand/martyr
	item_d_type = "fire"

/datum/intent/mace/smash/grand/martyr
	item_d_type = "fire"

/datum/intent/effect/daze/martyr
	item_d_type = "fire"
	swingdelay = 2

/datum/intent/effect/hobble/martyr
	item_d_type = "fire"
	swingdelay = 2

/obj/item/rogueweapon/mace/goden/martyr/Initialize(mapload)
	. = ..()
	if(SSroguemachine.martyrweapon)
		return INITIALIZE_HINT_QDEL
	AddComponent(\
		/datum/component/martyrweapon,\
		list(/datum/intent/mace/strike/martyr),\
		list(/datum/intent/mace/strike/grand/martyr, /datum/intent/mace/smash/grand/martyr, /datum/intent/effect/daze/martyr, /datum/intent/effect/hobble/martyr),\
		20,\
		30\
	)

/obj/item/rogueweapon/mace/goden/martyr/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/rogueweapon/spear/partizan/martyr
	force = 25
	force_wielded = 35
	max_blade_int = 250
	possible_item_intents = list(SPEAR_THRUST_1H, /datum/intent/spear/bash)
	gripped_intents = list(/datum/intent/spear/thrust, /datum/intent/spear/cut, /datum/intent/rend/reach/partizan, /datum/intent/spear/bash)
	icon_state = "martyrtrident"
	item_state = "martyrtrident"
	name = "divine trident"
	desc = "A relic from the Holy See's own vaults; a blessed silver spear, marked with the ten-pointed sigil of Astrata's undivided might. </br>It simmers with godly energies, and will only yield to the hands of those who have taken the Oath."
	smeltresult = null
	is_silver = TRUE
	is_important = TRUE
	throwforce = 40
	special = /datum/special_intent/martyr_blazing_trident

/obj/item/rogueweapon/spear/partizan/martyr/ComponentInitialize()
	AddComponent(\
		/datum/component/silverbless,\
		pre_blessed = BLESSING_TENNITE,\
		silver_type = SILVER_TENNITE\
	)

/datum/intent/spear/thrust/martyr
	item_d_type = "fire"
	blade_class = BCLASS_PICK

/datum/intent/spear/thrust/oneh/martyr
	item_d_type = "fire"
	blade_class = BCLASS_PICK

/datum/intent/spear/bash/martyr
	item_d_type = "fire"

/datum/intent/rend/reach/partizan/martyr
	item_d_type = "fire"

/datum/intent/spear/cut/martyr
	item_d_type = "fire"

/obj/item/rogueweapon/spear/partizan/martyr/Initialize(mapload)
	. = ..()
	if(SSroguemachine.martyrweapon)
		return INITIALIZE_HINT_QDEL
	AddComponent(\
		/datum/component/martyrweapon,\
		list(/datum/intent/spear/thrust/oneh/martyr, /datum/intent/spear/bash/martyr),\
		list(/datum/intent/spear/thrust/martyr, /datum/intent/spear/cut/martyr, /datum/intent/rend/reach/partizan/martyr, /datum/intent/spear/bash/martyr),\
		20,\
		25\
	)

/obj/item/rogueweapon/spear/partizan/martyr/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/cloak/martyr
	name = "martyr cloak"
	desc = "An elegant cloak in the colors of Astrata. Looks like it can only fit Humen-sized people."
	color = null
	icon_state = "martyrcloak"
	item_state = "martyrcloak"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	body_parts_covered = CHEST|GROIN
	boobed = FALSE
	sellprice = 300
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB

/obj/item/clothing/suit/roguetown/armor/plate/full/holysee
	name = "holy silver plate"
	desc = "Silver-clad plate for the guardians and the warriors, for the spears and shields of the Ten."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	icon_state = "silverarmor"
	item_state = "silverarmor"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_armor.dmi'
	sleevetype = "silverarmor"
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	armor = ARMOR_PLATE
	smeltresult = null
	sellprice = 999

/obj/item/clothing/suit/roguetown/armor/plate/full/holysee/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	. = ..()
	if(. && ishuman(M) && M.mind && M.mind.assigned_role != "Martyr")
		return FALSE

/obj/item/clothing/suit/roguetown/armor/plate/full/holysee/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/gloves/roguetown/plate/holysee
	name = "holy silver plate gauntlets"
	desc = "Silver-clad plate for the guardians and the warriors, for the spears and shields of the Ten."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	icon_state = "silvergloves"
	item_state = "silvergloves"
	sleeved = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	sleevetype = "silvergloves"
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	armor = ARMOR_PLATE
	smeltresult = null

/obj/item/clothing/gloves/roguetown/plate/holysee/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	. = ..()
	if(. && ishuman(M) && M.mind && M.mind.assigned_role != "Martyr")
		return FALSE

/obj/item/clothing/gloves/roguetown/plate/holysee/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/shoes/roguetown/boots/armor/holysee
	name = "holy silver plated boots"
	desc = "Silver-clad plate for the guardians and the warriors, for the spears and shields of the Ten."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	icon_state = "silverboots"
	item_state = "silverboots"
	sleeved = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	sleevetype = "silverboots"
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	armor = ARMOR_PLATE
	smeltresult = null

/obj/item/clothing/shoes/roguetown/boots/armor/holysee/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	. = ..()
	if(. && ishuman(M) && M.mind && M.mind.assigned_role != "Martyr")
		return FALSE

/obj/item/clothing/shoes/roguetown/boots/armor/holysee/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/under/roguetown/platelegs/holysee
	name = "holy silver chausses"
	desc = "Plate leggings of silver forged for the Holy See's forces. A sea of silver to descend upon evil."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_pants.dmi'
	sleevetype = "silverlegs"
	icon_state = "silverlegs"
	item_state = "silverlegs"
	armor = ARMOR_PLATE
	smeltresult = null

/obj/item/clothing/under/roguetown/platelegs/holysee/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	. = ..()
	if(. && ishuman(M) && M.mind && M.mind.assigned_role != "Martyr")
		return FALSE

/obj/item/clothing/under/roguetown/platelegs/holysee/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/head/roguetown/helmet/heavy/holysee
	name = "holy silver bascinet"
	desc = "Branded by the Holy See, these helms are worn by its chosen warriors. A bastion of hope in the dark nite."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyrhelmets.dmi'
	bloody_icon = 'icons/effects/blood64.dmi'
	adjustable = CAN_CADJUST
	emote_environment = 3
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES | HEADCOVERSMOUTH
	worn_x_dimension = 64
	worn_y_dimension = 64
	icon_state = "silverbascinet"
	item_state = "silverbascinet"
	smeltresult = null

/obj/item/clothing/head/roguetown/helmet/heavy/holysee/mob_can_equip(mob/living/M, mob/living/equipper, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	. = ..()
	if(. && ishuman(M) && M.mind && M.mind.assigned_role != "Martyr")
		return FALSE

/obj/item/clothing/head/roguetown/helmet/heavy/holysee/attack_hand(mob/user)
	if(holysee_rejects(user))
		return FALSE
	return ..()

/obj/item/clothing/head/roguetown/helmet/heavy/holysee/ComponentInitialize()
	AddComponent(/datum/component/adjustable_clothing, (HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/items/visor.ogg', null, UPD_HEAD)	//Standard helmet

/obj/item/clothing/head/roguetown/helmet/heavy/holysee/alt
	name = "holy silver armet"
	icon_state = "silverarmet"
	item_state = "silverarmet"

/obj/item/clothing/cloak/holysee
	name = "holy silver vestments"
	desc = "A set of vestments worn by the Holy See's forces, silver embroidery and seals of light ordain it as a bastion against evil."
	icon = 'icons/roguetown/clothing/special/martyr.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/martyr.dmi'
	icon_state = "silvertabard"
	item_state = "silvertabard"
	sleeved = 'icons/roguetown/clothing/onmob/helpers/sleeves_cloaks.dmi'
	sleevetype = "silvertabard"
	alternate_worn_layer = TABARD_LAYER
	body_parts_covered = CHEST|GROIN
	boobed = TRUE
	slot_flags = ITEM_SLOT_ARMOR|ITEM_SLOT_CLOAK
	flags_inv = HIDECROTCH|HIDEBOOB
	sellprice = 300

#undef STATE_SAFE
#undef STATE_MARTYR
#undef STATE_MARTYRULT
#undef ULT_IDLE
#undef ULT_INVOKING
#undef ULT_ACTIVE
#undef ULT_DYING
#undef MARTYRWEAPON_TRAIT
