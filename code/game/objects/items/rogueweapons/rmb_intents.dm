/datum/rmb_intent
	var/name = "intent"
	var/desc = ""
	var/icon_state = ""
	/// Whether this intent requires user to be adjacent to their target or not
	var/adjacency = TRUE
	/// Determines whether this intent can be used during click cd
	var/bypasses_click_cd = FALSE
	/// Whether the rclick will try to get turfs as target.
	var/prioritize_turfs = FALSE

/mob/living/carbon/human/on_cmode()
	if(!cmode)	//We just toggled it off.
		addtimer(CALLBACK(src, PROC_REF(purge_bait)), 30 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
		addtimer(CALLBACK(src, PROC_REF(clear_tempo_all)), 30 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
		addtimer(CALLBACK(src, PROC_REF(reset_dodgetime)), 20 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
	if(!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		filtered_balloon_alert(TRAIT_COMBAT_AWARE, (cmode ? ("<i><font color = '#831414'>Tense</font></i>") : ("<i><font color = '#c7c6c6'>Relaxed</font></i>")), y_offset = 32)

/datum/rmb_intent/proc/special_attack(mob/living/user, atom/target)
	return

/datum/rmb_intent/aimed
	name = "aimed"
	desc = "Your attacks are more precise but have a longer recovery time. Higher critrate with precise attacks.\n(RMB WHILE COMBAT MODE IS ACTIVE) Bait out your targeted limb to the enemy. If it matches where they're aiming, they will be thrown off balance."
	icon_state = "rmbaimed"

/datum/rmb_intent/aimed/special_attack(mob/living/user, atom/target)
	if(!user)
		return
	if(user.incapacitated())
		return
	if(!ishuman(user) && !isanimal(user))
		return
	if(!ishuman(target))
		return
	if(user == target)
		return
	if(HAS_TRAIT(user, TRAIT_DEADITE)) //Deadites get extremely funny messages trying to do this.
		to_chat(user, span_warning(pick("I stare uselessly at their weapon..", "I drool as I stare at their weapon..", "I stare at their weapon... and forgot what I was doing..")))
		return
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_warning(pick("I will not lure another into violence.", "I refuse to tempt them into striking.", "I have no desire to coax another into violence.")))
		return

	var/mob/living/carbon/human/HT = target
	var/mob/living/HU = user
	var/mob/living/carbon/human/human_user = ishuman(user) ? user : null
	var/target_zone = HT.zone_selected
	var/user_zone = HU.zone_selected
	var/newcd = (BAIT_RCLICK_CD - HU.get_tempo_bonus(TEMPO_TAG_RCLICK_CD_BONUS))

	if(HT.has_status_effect(/datum/status_effect/debuff/baited) || user.has_status_effect(/datum/status_effect/debuff/baitcd))
		return	//We don't do anything if either of us is affected by bait statuses

	if(!HT.can_see_cone(user) && HT.mind && HT.get_tempo_bonus(TEMPO_TAG_FEINTBAIT_FOV))
		newcd = 5 SECONDS
		to_chat(user, span_notice("[HT.p_they()] didn't see me! Nothing happened!"))
		HU.apply_status_effect(/datum/status_effect/debuff/baitcd, newcd)
		return

	HU.visible_message(span_danger("[HU] baits an attack from [HT]!"))

	HU.apply_status_effect(/datum/status_effect/debuff/baitcd, newcd)


	if((target_zone != user_zone) || ((target_zone == BODY_ZONE_CHEST) || (user_zone == BODY_ZONE_CHEST))) //Our zones do not match OR either of us is targeting chest.
		var/guaranteed_fail = TRUE
		if(check_face_subzone(target_zone) && check_face_subzone(user_zone))	//We simplify the myriad of face targeting zones
			guaranteed_fail = FALSE
		if(guaranteed_fail)
			to_chat(HU, span_danger("It didn't work! [HT.p_their(TRUE)] footing returned!"))
			to_chat(HT, span_notice("I fooled [HU.p_them()]! I've regained my footing!"))
			HU.emote("groan", forced = TRUE)
			HU.stamina_add(HU.max_stamina * 0.2)
			HT.bait_stacks = 0
			return

	var/fatiguemod	//The heavier the target's armor, the more fatigue (green bar) we drain.
	var/targetac = HT.highest_ac_worn()
	switch(targetac)
		if(ARMOR_CLASS_NONE)
			fatiguemod = 5
		if(ARMOR_CLASS_LIGHT, ARMOR_CLASS_MEDIUM)
			fatiguemod = 4
		if(ARMOR_CLASS_HEAVY)
			fatiguemod = 3


	HT.interrupt_spell_channel()

	HT.apply_status_effect(/datum/status_effect/debuff/baited)
	SEND_SIGNAL(HT, COMSIG_LIVING_BAITED, HU)
	HT.apply_status_effect(/datum/status_effect/debuff/exposed)
	HT.apply_status_effect(/datum/status_effect/debuff/clickcd, 5 SECONDS)
	if(HT.d_intent == INTENT_DODGE)
		HT.changeNext_def(clamp(HT.dodgetime + 5, 0, CLICK_CD_DODGE))
		HT.changeMaxDodge(-5)
	if(HU.d_intent == INTENT_DODGE)
		HU.changeNext_def(clamp(HU.dodgetime - 5, 0, CLICK_CD_DODGE))
		HU.changeMaxDodge(5)
	HT.bait_stacks++
	HT.reset_desert_rider_momentum_tier()

	if(HT.has_status_effect(/datum/status_effect/buff/clash/limbguard))
		HT.bad_guard()

	if(HT.bait_stacks <= 1)
		HT.Immobilize(0.5 SECONDS)
		HT.stamina_add(HT.max_stamina / fatiguemod)
		HT.apply_slowdown(5 SECONDS)
		HT.emote("huh")
		HU.changeNext_move(0.1 SECONDS, override = TRUE)
		to_chat(HU, span_notice("[HT.p_they(TRUE)] fell for my bait <b>perfectly</b>! One more!"))
		to_chat(HT, span_danger("I fall for [HU.p_their()]'s bait <b>perfectly</b>! I'm losing my footing! <b>I can't let this happen again!</b>"))

	if(human_user?.has_duelist_ring() && HT.has_duelist_ring() || HT.bait_stacks >= 2)	//We're explicitly (hopefully non-lethally) dueling. Flavor.
		HT.emote("gasp")
		HT.OffBalance(2 SECONDS)
		HT.Immobilize(2 SECONDS)
		to_chat(HU, span_notice("[HT.p_they(TRUE)] fell for it again and is off-balanced! NOW!"))
		to_chat(HT, span_danger("I fall for [HU.p_their()] bait <b>perfectly</b>! My balance is GONE!</b>"))
		HT.bait_stacks = 0


	if(!HT.pulling)
		return

	HT.stop_pulling()
	to_chat(HU, span_notice("[HT.p_they(TRUE)] fell for my dirty trick! I am loose!"))
	to_chat(HT, span_danger("I fall for [HU.p_their()] dirty trick! My hold is broken!"))
	HU.OffBalance(2 SECONDS)
	HT.OffBalance(2 SECONDS)
	playsound(user, 'sound/combat/riposte.ogg', 100, TRUE)

/datum/rmb_intent/strong
	name = "strong"
	desc = "Your attacks deal +15% damage. Your attacks will cost the enemy more sharpness and integrity to defend against. Higher critrate with brutal attacks. Intentionally fails surgery steps.\nCosts more stamina per hit."
	icon_state = "rmbstrong"
	adjacency = FALSE
	prioritize_turfs = TRUE

/datum/rmb_intent/strong/special_attack(mob/living/user, atom/target)
	if(!user)
		return
	if(user.incapacitated())
		return
	user.try_special(target)

/datum/rmb_intent/swift
	name = "swift"
	desc = "Your attacks have less recovery time but are less accurate.\nDrains extra stamina from anyone dodging you, most of all while their dodge is fresh. Does not work with a HEAVY balanced weapon.\n Right click will perform a <b>Juke</b>, dashing backwards or in a chosen direction if they meet dodge expert requirements. \n If they have Expert weapon skills and are not a mage / high divinity class, the juke will leave two defensive Marked tiles behind."
	icon_state = "rmbswift"
	adjacency = FALSE
	prioritize_turfs = TRUE

/datum/rmb_intent/swift/special_attack(mob/living/user, atom/target)
	if(!ishuman(user))
		to_chat(user, span_warning("I can't! I do not have the body for this."))
		return

	if(user.IsImmobilized())
		to_chat(user, span_warning("I can't! I'm immobilized!"))
		return

	if(user.IsStun())
		to_chat(user, span_warning("I can't! I'm stunned!"))
		return

	if(!(user.mobility_flags & MOBILITY_STAND))
		to_chat(user, span_warning("I can't! I need to be standing!"))
		return

	if(user.stat == DEAD)
		to_chat(user, span_warning("I can't! I'm dead!"))
		return

	if(length(user.grabbedby))
		to_chat(user, span_warning("I can't! I'm grabbed!"))
		return

	// Infinite blue = This would be without cost.
	if(user.mind && user.mind.has_antag_datum(/datum/antagonist/skeleton))
		to_chat(user, span_warning("I can't! I'm a Skeleton!"))
		return

	if(user.has_status_effect(/datum/status_effect/debuff/jukecd))
		to_chat(user, span_warning("I can't! It's on cooldown!"))
		return

	var/mob/living/carbon/human/H = user

	var/obj/item/rogueweapon/mainhand = H.get_active_held_item()
	var/obj/item/rogueweapon/offhand = H.get_inactive_held_item()

	if((mainhand && istype(mainhand, /obj/item/rogueweapon/shield)) || (offhand && istype(offhand, /obj/item/rogueweapon/shield)))
		to_chat(user, span_warning("The shield encumbers me too much to perform this."))
		return

	var/dodge_variant = FALSE
	if(H.check_dodge_skill(TRUE))
		dodge_variant = TRUE

	// Hyper-specific anti Heretic Wretch Spy check. I -really- don't think that class needs a noclip dash.
	// Tentative, though!
	if(H.devotion)
		if(H.devotion.level >= CLERIC_T3 && dodge_variant)
			dodge_variant = FALSE

	var/turf/move_destination
	var/turf/origin = get_turf(user)

	if(dodge_variant)
		var/turf/clicked_on = target
		if(!isturf(target))
			clicked_on = get_turf(target)
		var/dest_dir = get_dir(origin, clicked_on)
		move_destination = get_step(origin, dest_dir)
		user.pass_flags |= PASSMOB	// if this works like this it'll be the best hackjob of my lyfe
	else
		move_destination = get_step(get_turf(user), turn(user.dir, 180))

	if(!move_destination)
		return

	var/solid_obstacle
	if(move_destination.density)
		solid_obstacle = move_destination
	else
		for(var/obj/structure/S in move_destination.contents)
			if(S && S.density)
				solid_obstacle = S

	// 1:1 taken from running into walls.
	if(solid_obstacle)
		H.do_jump_animation()
		H.Immobilize(10)
		H.apply_damage(15, BRUTE, "head", H.run_armor_check("head", "blunt", damage = 15))
		H.toggle_rogmove_intent(MOVE_INTENT_WALK, TRUE)
		playsound(src, "genblunt", 100, TRUE)
		H.visible_message(span_warning("[H] steps into [solid_obstacle]!"), span_warning("I dash into [solid_obstacle]!"))
		addtimer(CALLBACK(H, TYPE_PROC_REF(/mob/living/carbon/human, Knockdown), 10), 10)
		if(H.client && !H.client.is_localhost())
			H.apply_status_effect(/datum/status_effect/debuff/jukecd, 15 SECONDS)
		return

	// Incredibly hacky, but lets us control how fast we move.
	// And works diagonally.
	H.set_glide_size(12)
	if(!H.fixedeye)
		H.nodirchange = TRUE
	H.Move(move_destination)
	if(!user.has_status_effect(/datum/status_effect/buff/dagger_dash))
		user.pass_flags &= ~PASSMOB // EDIT: (it worked)
	if(!H.fixedeye)
		H.nodirchange = FALSE

	// Not really a balancing thing, just prevents odd jittering if the user keeps moving right after this.
	// Dodge variant moves forwards, which doesn't have this problem (as much).
	if(!dodge_variant)
		H.Immobilize(0.2 SECONDS)

	if((H.last_fatigued + 6) > world.time)
		H.update_stamina(6)

	// We pay 5% blue to get a boost in green regen. Tentative. Might
	H.stamina = min((H.stamina - (H.max_stamina / 4)), 0)

	var/simple_ver = FALSE
	if(H.devotion)
		if(H.devotion.level > CLERIC_T1)
			simple_ver = TRUE

	if(length(H.mind?.major_aspects))
		simple_ver = TRUE

	if(!simple_ver)
		if(mainhand)
			if((user.get_skill_level(mainhand?.associated_skill) < SKILL_LEVEL_EXPERT))
				simple_ver = TRUE
		if(offhand)
			if((user.get_skill_level(offhand?.associated_skill) < SKILL_LEVEL_EXPERT))
				simple_ver = TRUE

		if(!offhand && !mainhand)
			if(user.get_skill_level(/datum/skill/combat/unarmed) < SKILL_LEVEL_EXPERT)
				simple_ver = TRUE

	if(HAS_TRAIT(H, TRAIT_BATTLEMASTER))
		simple_ver = FALSE

	if(H.mind)
		if(H.mind.has_spell(/datum/action/cooldown/spell/caedo) || H.mind.has_spell(/datum/action/cooldown/spell/azurean_phalanx) || H.mind.has_spell(/datum/action/cooldown/spell/telegraphed_strike/spellblade/shatter))
			simple_ver = TRUE

	if(H.client && !H.client.is_localhost())
		H.apply_status_effect(/datum/status_effect/debuff/jukecd)

	if(simple_ver)
		H.energy_add(-(H.max_energy / 30)) // 3% of blue.
		playsound(user, 'sound/combat/marked_step_simple.ogg', 100, TRUE)
		return

	H.energy_add(-(H.max_energy / 16.6)) // ~6% of blue.
	playsound(user, 'sound/combat/marked_step_init.ogg', 100, TRUE)
	if(!origin.GetComponent(/datum/component/active_evade))
		origin.AddComponent(/datum/component/active_evade, user, (dodge_variant ? null : TRUE))
	if(!move_destination.GetComponent(/datum/component/active_evade))
		move_destination.AddComponent(/datum/component/active_evade, user)


/datum/rmb_intent/special
	name = "special"
	desc = "(RMB WHILE DEFENSE IS ACTIVE) A special attack that depends on the type of weapon you are using."
	icon_state = "rmbspecial"

/datum/rmb_intent/feint
	name = "feint"
	desc = "(RMB WHILE IN COMBAT MODE) A deceptive half-attack with no follow-through, meant to force your opponent to open their guard. Will fail on targets that are relaxed and less alert. Feinting will cancel any yellow / red (Channelled) attacks while it is being charged from a caster and make them VULNERABLE, leaving you room to counterattack them."
	icon_state = "rmbfeint"
	var/feintdur = 7.5 SECONDS

/datum/rmb_intent/feint/special_attack(mob/living/user, atom/target)
	if(!isliving(target))
		return
	if(!user)
		return
	if(user.incapacitated())
		return
	if(user.has_status_effect(/datum/status_effect/debuff/feintcd))
		return
	if(HAS_TRAIT(user, TRAIT_DEADITE)) //You're not even smart enough to know what you're doing to begin with.
		to_chat(user, span_warning(pick("I... Prepare to lunge vaguely towards nothing in particular, then stumble..", "I claw at nothing in particular uselessly..", "I trip and flail wildly... nothing happens..", "I claw... at the air and stumble, this achieves nothing..", "I swing for a moment... then stop, what is a feint..?")))
		return
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_warning(pick("I will not invite violence with false intent.", "I will not provoke bloodshed through trickery.", "I cannot bring myself to threaten another, even falsely.", "I will not pretend to attack another.")))
		return

	var/mob/living/L = target
	user.visible_message(span_danger("[user] feints an attack at [target]!"))
	var/perc = 50
	var/obj/item/I = user.get_active_held_item()
	var/ourskill = 0
	var/theirskill = 0
	var/skill_factor = 0
	ourskill = user.get_wskill(I, /datum/skill/combat/unarmed)
	if(L.mind)
		I = L.get_active_held_item()
		theirskill = L.get_wskill(I, /datum/skill/combat/unarmed)
	perc += (ourskill - theirskill)*15	//skill is of the essence
	perc += (user.STAINT - L.STAINT)*10	//but it's also mostly a mindgame
	skill_factor = (ourskill - theirskill)/2

	perc = CLAMP(perc, 10, 90) // guaranteed at least a 10% chance barring extenuations

	var/special_msg
	var/newcd = (FEINT_RCLICK_CD - user.get_tempo_bonus(TEMPO_TAG_RCLICK_CD_BONUS))
	var/channel_broken = L.channeling_spell?.is_committed_channel()

	if(channel_broken)
		perc = 100
	else
		if(L.has_status_effect(/datum/status_effect/debuff/exposed) || L.has_status_effect(/datum/status_effect/debuff/vulnerable))
			perc = 0

		if(L.has_status_effect(/datum/status_effect/buff/weapon_binded))
			perc = 0
			special_msg = span_warning("They had my tricks figured out and are too aware!")
			newcd = 10 SECONDS

		if(L.has_status_effect(/datum/status_effect/debuff/feinted))
			perc = 0
			special_msg = span_warning("Too soon! They were expecting it!")

		if(!L.can_see_cone(user) && L.mind && L.get_tempo_bonus(TEMPO_TAG_FEINTBAIT_FOV))
			perc = 0
			newcd = 5 SECONDS
			special_msg = span_warning("They need to see me for me to feint them!")

	if(L.has_status_effect(/datum/status_effect/buff/clash))
		L.remove_status_effect(/datum/status_effect/buff/clash)
		to_chat(user, span_notice("[L.p_their(TRUE)] Guard disrupted!"))
		newcd = ((BASE_RCLICK_CD + 10 SECONDS) - user.get_tempo_bonus(TEMPO_TAG_RCLICK_CD_BONUS))
		perc = 100

	if(!prob(perc)) //feint intent increases the immobilize duration significantly
		playsound(user, 'sound/combat/feint.ogg', 100, TRUE)
		if(user.client?.prefs.showrolls)
			to_chat(user, span_warning("[L.p_they(TRUE)] did not fall for my feint... [HAS_TRAIT(L, TRAIT_DECEIVING_MEEKNESS) ? "???" : perc]%"))
		user.apply_status_effect(/datum/status_effect/debuff/feintcd, newcd)
		if(special_msg)
			to_chat(user, special_msg)
		if(L.d_intent == INTENT_DODGE)
			L.changeNext_def(clamp(L.dodgetime - 2, 0, CLICK_CD_DODGE))
			L.changeMaxDodge(-2)
		return

	L.interrupt_spell_channel()

	var/effect_to_apply = (L.mind ? /datum/status_effect/debuff/vulnerable : /datum/status_effect/debuff/exposed)

	L.apply_status_effect(effect_to_apply, feintdur)
	L.apply_status_effect(/datum/status_effect/debuff/clickcd, max(1.5 SECONDS + skill_factor, 2.5 SECONDS))
	L.Immobilize(0.5 SECONDS)
	L.stamina_add(L.stamina * 0.1)
	L.apply_slowdown(3 SECONDS)
	if(L.d_intent == INTENT_DODGE)
		L.changeNext_def(clamp(L.dodgetime + 3, 0, CLICK_CD_DODGE))
		L.changeMaxDodge(-3)
	if(user.d_intent == INTENT_DODGE)
		user.changeNext_def(clamp((user.dodgetime - 3), 0, CLICK_CD_DODGE))
		user.changeMaxDodge(2)

	user.changeNext_move(CLICK_CD_FAST)	//We don't want the feint effect to be popped instantly.
	user.apply_status_effect(/datum/status_effect/debuff/feintcd, newcd)
	to_chat(user, span_notice("[L.p_they(TRUE)] fell for my feint attack!"))
	to_chat(L, span_danger("I fall for [user.p_their()] feint attack!"))
	playsound(user, 'sound/combat/riposte.ogg', 100, TRUE)


/datum/rmb_intent/riposte
	name = "defend"
	desc = "No delay between dodge and parry rolls.\n(RMB WHILE NOT GRABBING ANYTHING AND HOLDING A WEAPON)\nEnter a defensive stance, guaranteeing the next hit is defended against.\nTwo people who hit each other with the Guard up will have their weapons Clash, potentially disarming them.\nLetting it expire or hitting someone with it who has no Guard up is tiresome."
	icon_state = "rmbdef"
	adjacency = FALSE
	bypasses_click_cd = TRUE

/datum/rmb_intent/riposte/special_attack(mob/living/user, atom/target)
	if((ishuman(user) || isanimal(user)) && !HAS_TRAIT(user, TRAIT_DEADITE)) //Deadites... are too stiff to even attempt this, let alone think to do this.
		user.try_guard()
	if(HAS_TRAIT(user, TRAIT_DEADITE))
		to_chat(user, span_warning("...What?")) //Item use, we're just using the default fallback. No humor here.

/datum/rmb_intent/guard
	name = "guarde"
	desc = "(RMB WHILE DEFENSE IS ACTIVE) Raise your weapon, ready to attack any creature who moves onto the space you are guarding."
	icon_state = "rmbguard"

/datum/rmb_intent/weak
	name = "weak"
	desc = "Your attacks deal 20% damage and will never critically-hit. Useful for longer punishments, play-fighting, and bloodletting."
	icon_state = "rmbweak"
