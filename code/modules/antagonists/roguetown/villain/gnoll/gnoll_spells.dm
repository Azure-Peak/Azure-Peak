#define GNOLL_ABDUCT_TIMER 20 SECONDS
#define GNOLL_ABDUCT_DAMAGE_TRESHOLD 100

/datum/action/cooldown/spell/gnoll/claws
	name = "Gnoll Claws"
	desc = "Unsheathe your claws. Your claws have an alt-grip for digging. And you can DROP them in order to free one hand."
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "claws"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = 2 SECONDS
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	var/left_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/generic/left
	var/right_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/generic/right

/datum/action/cooldown/spell/gnoll/claws/champion
	left_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/champion/left
	right_claw_type = /obj/item/rogueweapon/werewolf_claw/gnoll/champion/right

/datum/action/cooldown/spell/gnoll/claws/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	var/extending = FALSE
	for(var/hand_index in list(LEFT_HANDS, RIGHT_HANDS))
		if(H.has_hand_for_held_index(hand_index) && !H.get_item_for_held_index(hand_index))
			extending = TRUE
	for(var/hand_index in list(LEFT_HANDS, RIGHT_HANDS))
		var/obj/item/held = H.get_item_for_held_index(hand_index)
		if(!extending)
			if(istype(held, /obj/item/rogueweapon/werewolf_claw/gnoll))
				H.temporarilyRemoveItemFromInventory(held, force = TRUE)
				qdel(held)
			continue
		if(held || !H.has_hand_for_held_index(hand_index))
			continue
		var/claw_type = hand_index == LEFT_HANDS ? left_claw_type : right_claw_type
		H.put_in_hand(new claw_type(H), hand_index)
	return TRUE

/datum/action/cooldown/spell/gnoll/howl
	name = "Howl"
	desc = "Howl to the moon to communicate with my fellow volves. Do beware, those versed in beasttongue may be listening."
	button_icon = 'icons/mob/actions/roguespells.dmi'
	button_icon_state = "howl"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = 1 MINUTES
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/howl/cast(atom/cast_on)
	. = ..()
	var/message = capitalize(sanitize(input(owner, "Howl at the hidden moon...", "MOONCURSED") as text|null))
	if(!message)
		return FALSE
	if(!owner.client?.prefs?.no_autopunctuate)
		message = autopunct_bare(message)
	playsound(owner, 'sound/vo/mobs/hyena/gnoll_distant.ogg', 75, TRUE)
	for(var/mob/player in GLOB.player_list)
		if(!player.mind || player.stat == DEAD || isbrain(player))
			continue
		if(player.mind.has_antag_datum(/datum/antagonist/gnoll))
			to_chat(player, span_boldannounce("[owner.real_name] howls to the hidden moon: [message]"))
		if(player == owner)
			continue
		var/player_distance = get_dist(player, owner)
		if(player_distance > 7 && player_distance <= GNOLL_HOWL_SOUND_RANGE)
			player.playsound_local(get_turf(player), 'sound/vo/mobs/hyena/gnoll_distant.ogg', 50, FALSE, pressure_affected = FALSE)
	owner.log_message("howls: [message] (/datum/antagonist/gnoll)", LOG_GAME)
	return TRUE

/datum/action/cooldown/spell/gnoll/track
	name = "Track"
	desc = "Graggar has some worthy folks for you, hunt them down! Cast on self to set target, cast to track target, cast on a person to remember their scent temporarily. Does not break stealth on use."
	button_icon = 'icons/mob/actions/gnollmiracles.dmi'
	button_icon_state = "sniff"
	charge_required = FALSE
	cooldown_time = 0.5 SECONDS
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	breaks_invisibility = FALSE
	var/mob/living/tracked_target
	var/shown_hunt_disclaimer = FALSE

/datum/action/cooldown/spell/gnoll/track/cast(atom/cast_on)
	. = ..()
	if(owner.m_intent != MOVE_INTENT_SNEAK)
		owner.emote("sniff")
	to_chat(owner, span_notice("I sniff the air."))
	if(!tracked_target || QDELETED(tracked_target) || tracked_target.stat == DEAD || cast_on == owner)
		select_new_target()
	else
		give_tracking_directions()

	if(is_valid_hunted(cast_on) && cast_on != owner)
		tracked_target = cast_on
		to_chat(owner, span_notice("You catch the scent of [tracked_target.real_name]. The hunt begins!"))
		owner.playsound_local(get_turf(owner), 'sound/vo/mobs/wwolf/sniff.ogg', 50, TRUE)
	else if(!tracked_target)
		to_chat(owner, span_warning("[cast_on] isn't something you can hunt."))
		return FALSE

	return TRUE

/datum/action/cooldown/spell/gnoll/track/proc/select_new_target()
	var/list/possible_targets = list()
	for(var/mob/living/L in GLOB.player_list)
		if(L == owner || istype(L, /mob/living/carbon/human/dummy) || !L.mind)
			continue
		if(L.has_flaw(/datum/charflaw/hunted))
			possible_targets["[L.real_name]"] = L

	if(!length(possible_targets))
		to_chat(owner, span_warning("The air is stale. No hunted souls are in the region."))
		return

	var/selection = tgui_input_list(owner, "Whose scent shall we follow?", "The Great Hunt", null|sort_list(possible_targets))
	if(!selection)
		return

	if(!shown_hunt_disclaimer)
		to_chat(owner, span_boldnotice("You have chosen your first prey. Remember to judge whether or not your target is a worthy foe. Graggar does not reward spilling the blood of the meek when you have this much to prove."))
		to_chat(owner, span_boldwarning("Hunted targets still may have ERP protections. Escalation is NOT required with the Hunted. If you don't find a compelling reason to pursue them, you do not have to."))
		shown_hunt_disclaimer = TRUE

	tracked_target = possible_targets[selection]
	to_chat(owner, span_notice("You focus your senses on [tracked_target.real_name]. (<a href='?src=[REF(owner)];task=gnoll_recall_secret;secret_target=[REF(tracked_target)]'>Recall Secrets</a>)"))
	give_tracking_directions()

/datum/action/cooldown/spell/gnoll/track/proc/give_tracking_directions()
	if(!tracked_target || QDELETED(tracked_target) || tracked_target.stat == DEAD)
		to_chat(owner, span_warning("The scent has gone cold... your target is no more."))
		tracked_target = null
		return
	sniff_toward(tracked_target, "The prey is right here! Blood and steel!")

/datum/action/cooldown/spell/gnoll/proc/sniff_toward(mob/living/target, here_message)
	var/turf/user_turf = get_turf(owner)
	var/turf/target_turf = get_turf(target)
	var/datum/dungeon/target_ruin = SSdungeons.get_portaled_dungeon(target)
	var/datum/dungeon/own_ruin = SSdungeons.get_portaled_dungeon(owner)
	if(target_ruin != own_ruin)
		if(own_ruin)
			to_chat(owner, span_notice("The scent of [target.real_name] leads out of this ruin."))
			return
		target_turf = get_turf(target_ruin.portal)
		here_message = "The portal is right here."
		to_chat(owner, span_notice("[target.real_name] is inside a ruin. The scent leads to its portal."))
	var/area/target_area = get_area(target_turf)
	if(target_area)
		if(target_area.area_sniff_message)
			to_chat(owner, span_notice("[target_area.area_sniff_message]"))
		else
			to_chat(owner, span_notice("The scent of the area is difficult to discern."))

	if(user_turf.z != target_turf.z)
		to_chat(owner, span_notice("The scent of [target.real_name] drifts from [user_turf.z > target_turf.z ? "below" : "above"] you."))
		return

	var/dist = get_dist(user_turf, target_turf)
	var/dir_text = dir2text(get_dir(user_turf, target_turf))
	if(dist <= 1)
		to_chat(owner, span_boldnotice(here_message))
	else if(dist < 10)
		to_chat(owner, span_notice("The scent is thick to the [dir_text]. They are very close."))
	else
		to_chat(owner, span_notice("You catch a faint whiff of [target.real_name] to the [dir_text]."))

/datum/action/cooldown/spell/gnoll/track/proc/is_valid_hunted(atom/A)
	if(!isliving(A))
		return FALSE
	var/mob/living/L = A
	if(QDELETED(L) || L.stat == DEAD)
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/gnoll_recall_tracked_secret(mob/living/secret_target)
	var/datum/action/cooldown/spell/gnoll/track/track_spell = mind?.get_spell(/datum/action/cooldown/spell/gnoll/track)
	if(!track_spell)
		to_chat(src, span_warning("I cannot remember my prey."))
		return
	if(!secret_target || QDELETED(secret_target) || secret_target.stat == DEAD)
		to_chat(src, span_warning("My prey is gone..."))
		return

	if(secret_target != track_spell.tracked_target)
		to_chat(src, span_warning("I must track [secret_target.real_name] again if I wish to recall their secret(s)."))
		return
	if(!ishuman(secret_target))
		to_chat(src, span_warning("I recall nothing secret about my mark."))
		return

	var/mob/living/carbon/human/H = secret_target
	var/secret = H.get_secret_for(src, "gnoll")
	if(!secret)
		to_chat(src, span_warning("I recall nothing secret about my mark."))
		return
	to_chat(src, span_warning("I recall my mark's secret(s) with blessed foreknowledge..."))

	var/parsed_secret = parsemarkdown_basic(html_encode(secret), hyperlink = TRUE)
	to_chat(src, "<span class='info'>[parsed_secret]</span>")

/datum/action/cooldown/spell/gnoll/trackless
	name = "Trackless"
	desc = "You will leave no tracks for a time."
	button_icon = 'icons/mob/actions/gnollmiracles.dmi'
	button_icon_state = "stalk"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = GNOLL_TRACKLESS_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	breaks_invisibility = FALSE

/datum/action/cooldown/spell/gnoll/trackless/cast(atom/cast_on)
	. = ..()
	var/mob/living/living_owner = owner
	living_owner.apply_status_effect(/datum/status_effect/buff/trackless)
	to_chat(owner, span_notice("My feet will no longer leave any tracks. Let the hunt begins."))
	return TRUE

/datum/action/cooldown/spell/gnoll/relentless
	name = "Relentless"
	desc = "I will not be slowed down by ordinary wounds!"
	button_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon_state = "vicious_roar"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = GNOLL_RELENTLESS_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/relentless/cast(atom/cast_on)
	. = ..()
	var/mob/living/living_owner = owner
	living_owner.apply_status_effect(/datum/status_effect/buff/relentless)
	to_chat(owner, span_notice("Ordinary wounds will slow me no more!"))
	return TRUE

/datum/action/cooldown/spell/gnoll/pack_tactics
	name = "Pack Tactics"
	desc = "Roar to lend +1 Strength to every gnoll in sight."
	button_icon = 'icons/mob/actions/graggarmiracles.dmi'
	button_icon_state = "vicious_roar"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = GNOLL_PACK_TACTICS_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/pack_tactics/cast(atom/cast_on)
	. = ..()
	owner.emote("roar")
	for(var/mob/living/carbon/human/packmate in view(GNOLL_PACK_TACTICS_RANGE, get_turf(owner)))
		if(packmate.stat == DEAD || !packmate.mind?.has_antag_datum(/datum/antagonist/gnoll))
			continue
		packmate.apply_status_effect(/datum/status_effect/buff/pack_tactics)
		to_chat(packmate, span_notice("Together in a pack, we stands stronger."))
	return TRUE

/datum/action/cooldown/spell/gnoll/seal_wounds
	name = "Seal Wounds"
	desc = "Closes bleeding wounds on myself or one of my fellow gnolls. It will not heal any damage."
	button_icon = 'icons/mob/actions/genericmiracles.dmi'
	button_icon_state = "woundheal"
	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	charge_required = FALSE
	cooldown_time = GNOLL_SEAL_WOUNDS_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/seal_wounds/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/patient = cast_on
	if(!istype(patient) || !patient.mind?.has_antag_datum(/datum/antagonist/gnoll))
		to_chat(owner, span_warning("I can only seal the wounds of my fellow gnolls."))
		return FALSE
	var/list/bleeding_wounds = list()
	for(var/datum/wound/wound as anything in patient.get_sewable_wounds())
		if(wound.bleed_rate)
			bleeding_wounds += wound
	if(!length(bleeding_wounds))
		to_chat(owner, span_warning("There are no wounds to seal."))
		return FALSE
	var/sealed = 0
	for(var/datum/wound/wound as anything in bleeding_wounds)
		if(QDELETED(wound))
			continue
		if(!do_after(owner, GNOLL_SEAL_WOUND_TIME, target = patient, extra_checks = CALLBACK(src, PROC_REF(unhurt_since), patient, world.time)))
			break
		if(QDELETED(wound) || !wound.sew_wound())
			continue
		sealed++
		playsound(patient, 'sound/foley/sewflesh.ogg', 100, TRUE, -2)
		owner.visible_message(span_notice("[owner] seals \a [wound.name] on [patient]."), span_notice("I seal \a [wound.name] on [patient]."))
	if(!sealed)
		return FALSE
	return TRUE

/datum/action/cooldown/spell/gnoll/seal_wounds/proc/unhurt_since(mob/living/patient, start_time)
	for(var/mob/living/member as anything in list(owner, patient))
		var/datum/component/gnoll_combat_tracker/tracker = member.GetComponent(/datum/component/gnoll_combat_tracker)
		if(tracker && tracker.last_damage_time > start_time)
			return FALSE
	return TRUE

/datum/action/cooldown/spell/gnoll/death_sense
	name = "Death Sense"
	desc = "Sniff out the direction of a fallen gnoll. It will only follow the most recently departed and it will give me an alert whenever a gnoll dies."
	button_icon = 'icons/mob/actions/gnollmiracles.dmi'
	button_icon_state = "stalk"
	click_to_activate = FALSE
	charge_required = FALSE
	cooldown_time = GNOLL_DEATH_SENSE_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	breaks_invisibility = FALSE
	var/mob/living/fallen_packmate

/datum/action/cooldown/spell/gnoll/death_sense/cast(atom/cast_on)
	. = ..()
	if(owner.m_intent != MOVE_INTENT_SNEAK)
		owner.emote("sniff")
	if(!fallen_packmate || QDELETED(fallen_packmate) || fallen_packmate.stat != DEAD)
		fallen_packmate = null
		to_chat(owner, span_warning("I don't smell any fallen gnolls."))
		return TRUE
	sniff_toward(fallen_packmate, "[fallen_packmate.real_name] lies right here.")
	return TRUE

/datum/action/cooldown/spell/gnoll/death_sense/proc/on_packmate_death(mob/living/fallen)
	fallen_packmate = fallen
	to_chat(owner, span_userdanger("[fallen.real_name] has fallen."))

/datum/action/cooldown/spell/gnoll/blood_cocoon
	name = "Blood Cocoon"
	desc = "Uses my own blood to wrap a corpse in a cocoon for consumption later. Corpses inside will not rot."
	button_icon = 'modular/Mapping/icons/webbing.dmi'
	button_icon_state = "cocoon_person"
	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	charge_required = FALSE
	primary_resource_type = SPELL_COST_BLOOD
	primary_resource_cost = GNOLL_BLOOD_COCOON_BLOOD_COST
	cooldown_time = GNOLL_BLOOD_COCOON_COOLDOWN
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE

/datum/action/cooldown/spell/gnoll/blood_cocoon/New(Target)
	desc = "[desc] Costs [primary_resource_cost] blood."
	return ..()

/datum/action/cooldown/spell/gnoll/blood_cocoon/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	var/mob/living/corpse = cast_on
	if(!istype(corpse) || corpse.stat != DEAD || !isturf(corpse.loc))
		to_chat(user, span_warning("Only a corpse can be cocooned."))
		return FALSE
	if(!do_after(user, GNOLL_BLOOD_COCOON_CHANNEL, target = corpse))
		return FALSE
	if(QDELETED(corpse) || corpse.stat != DEAD || !isturf(corpse.loc))
		return FALSE
	var/obj/structure/spider/cocoon/blood/cocoon = new(corpse.loc)
	corpse.forceMove(cocoon)
	playsound(cocoon, 'sound/magic/bloodheal.ogg', 100, TRUE)
	user.visible_message(span_danger("[user] bleeds over [corpse], the blood hardening and forming a silk-like cocoon that reeks of iron and blood."), span_notice("I wrap [corpse] in my blood."))
	return TRUE

/datum/action/cooldown/spell/gnoll/abduct
	name = "Abduct"
	desc = "Cast on self to set a destination. Cast on an aggressively grabbed human to teleport them to that destination. Much faster on hunted targets. Can't be cast if damaged severely recently."
	button_icon = 'icons/mob/actions/gnollmiracles.dmi'
	button_icon_state = "abduct"
	charge_required = FALSE
	primary_resource_type = SPELL_COST_BLOOD
	primary_resource_cost = GNOLL_ABDUCT_BLOOD_COST
	cooldown_time = 5 MINUTES
	check_flags = AB_CHECK_CONSCIOUS
	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	sound = null
	has_visual_effects = FALSE
	hide_charge_effect = TRUE
	var/turf/destination_turf
	var/corpse_channel_time

/datum/action/cooldown/spell/gnoll/abduct/shaman
	desc = "Cast on self to set a destination. Cast on an aggressively grabbed human to teleport them to that destination. Much faster on hunted targets and dead gnolls. Can't be cast if damaged severely recently."
	corpse_channel_time = GNOLL_ABDUCT_CORPSE_CHANNEL

/datum/action/cooldown/spell/gnoll/abduct/New(Target)
	desc = "[desc] A small blood tax of [primary_resource_cost] blood."
	return ..()

/datum/action/cooldown/spell/gnoll/abduct/Grant(mob/grant_to)
	. = ..()
	if(!destination_turf)
		destination_turf = get_turf(grant_to)

/datum/action/cooldown/spell/gnoll/abduct/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	if(cast_on == user)
		to_chat(user, span_notice("You begin setting your anchor for abduction."))
		if(do_after(user, 10 SECONDS, target = user))
			destination_turf = get_turf(user)
			to_chat(user, span_notice("You anchor your connection to Graggar's plane here. Any abducted will be fetched here."))
		return FALSE

	if(!ishuman(cast_on))
		to_chat(user, span_warning("This spell only works on humans or yourself!"))
		return FALSE
	var/mob/living/carbon/human/target = cast_on

	if(user.pulling != target || user.grab_state < GRAB_AGGRESSIVE)
		to_chat(user, span_warning("You must have an aggressive grab on [target] to begin the ritual!"))
		return FALSE

	if(!destination_turf)
		to_chat(user, span_warning("You haven't set a destination anchor yet!"))
		return FALSE

	var/datum/component/gnoll_combat_tracker/tracker = user.GetComponent(/datum/component/gnoll_combat_tracker)
	if(!tracker)
		tracker = user.AddComponent(/datum/component/gnoll_combat_tracker)

	if(tracker.get_recent_damage() > GNOLL_ABDUCT_DAMAGE_TRESHOLD)
		to_chat(user, span_warning("You've taken too much punishment recently to focus on the abduction, you flinch!"))
		return FALSE

	var/channel_time = 15 SECONDS
	if(target.has_flaw(/datum/charflaw/hunted))
		channel_time = 6 SECONDS
	if(corpse_channel_time && target.stat == DEAD && isgnoll(target))
		channel_time = corpse_channel_time

	to_chat(user, span_notice("I rip a tear in reality with my claw!"))
	to_chat(user, span_notice("You begin pulling [target] into Graggar's plane."))
	to_chat(target, span_userdanger("The world around you begins to dissolve into a blood scented nightmare!"))
	user.visible_message(span_userdanger("[user] tears a blood red rift into space with a claw, and begins dragging [target] into it!"))
	tracker.channeling_abduction = TRUE

	if(!do_after(user, channel_time, target = target))
		tracker.channeling_abduction = FALSE
		return FALSE

	if(tracker.get_recent_damage() > GNOLL_ABDUCT_DAMAGE_TRESHOLD)
		tracker.channeling_abduction = FALSE
		to_chat(user, span_warning("The pain of your wounds disrupts the abduction at the last moment!"))
		return FALSE

	var/turf/origin_turf = get_turf(target)

	do_teleport(user, destination_turf)
	do_teleport(target, destination_turf)

	new /obj/effect/gibspawner/human/bodypartless(origin_turf, target)

	to_chat(user, span_warning("The ritual is complete. You have brought them to your anchor."))
	tracker.channeling_abduction = FALSE
	return TRUE

/datum/component/gnoll_combat_tracker
	var/damage_taken = 0
	var/last_damage_time = 0
	var/death_loot_given = FALSE
	var/channeling_abduction = FALSE

/datum/component/gnoll_combat_tracker/Initialize(mapload)
	if(!isliving(parent))
		return COMPONENT_INCOMPATIBLE
	RegisterSignal(parent, COMSIG_MOB_APPLY_DAMGE, PROC_REF(on_damage))
	RegisterSignal(parent, COMSIG_LIVING_DEATH, PROC_REF(on_death))

/datum/component/gnoll_combat_tracker/proc/on_damage(datum/source, damage, damagetype, def_zone)
	SIGNAL_HANDLER
	last_damage_time = world.time
	damage_taken += damage

	if(channeling_abduction && ishuman(parent) && get_recent_damage() >= GNOLL_ABDUCT_DAMAGE_TRESHOLD)
		var/mob/living/carbon/human/H = parent
		// micro stun to break any do_afters
		// asyncronous as to not mess with signal behavior!
		spawn(0)
			H.Stun(1)
		to_chat(H, span_userdanger("The pain interrupts your concentration!"))
		channeling_abduction = FALSE // Reset channel flag

/datum/component/gnoll_combat_tracker/proc/on_death()
	SIGNAL_HANDLER
	if(HAS_TRAIT(parent, TRAIT_CONTRACT_SPAWNED))
		return
	if(!death_loot_given)
		var/obj/item/loot = pick(/obj/item/reagent_containers/food/snacks/rogue/meat/steak/gnoll, /obj/item/roguegem/blood_diamond)
		var/mob/living/gnoll = parent
		new loot(gnoll.loc)
		gnoll.visible_message(span_notice("A piece of [loot.name] is put down by a bloody ethereal hand, poised neatly by the gnoll's corpse."))
		death_loot_given = TRUE
	var/mob/living/fallen = parent
	for(var/mob/living/carbon/human/shaman in GLOB.player_list)
		if(shaman == fallen || shaman.stat == DEAD || !shaman.mind)
			continue
		var/datum/action/cooldown/spell/gnoll/death_sense/sense = shaman.mind.get_spell(/datum/action/cooldown/spell/gnoll/death_sense)
		if(sense)
			sense.on_packmate_death(fallen)

/datum/component/gnoll_combat_tracker/proc/get_recent_damage()
	if(world.time >= last_damage_time + GNOLL_ABDUCT_TIMER)
		damage_taken = 0
	return damage_taken

#undef GNOLL_ABDUCT_TIMER
#undef GNOLL_ABDUCT_DAMAGE_TRESHOLD

/datum/action/cooldown/spell/gnoll/consume
	name = "Consume"
	desc = "Feast on bodies to recover from battle. Cast on a corpse to begin to consume it. More effective on animal corpses. Can also be used directly on blood cocoon."
	fluff_desc = "The hunger for flesh is eternal in Gnolls. They hunt to sate this desire, endlessly, for they are Graggar's chosen."
	button_icon = 'icons/mob/actions/gnollmiracles.dmi'
	button_icon_state = "consume"
	glow_intensity = 0

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT
	// I like showing icons ok?
	charge_time = 0.1 SECONDS
	charge_required = TRUE
	charge_slowdown = CHARGING_SLOWDOWN_NONE
	spell_color = "#6d0000"

	primary_resource_cost = NONE

	invocation_type = INVOCATION_NONE
	charge_required = FALSE
	cooldown_time = 10 SECONDS

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/gnoll/consume/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	var/obj/structure/spider/cocoon/blood/cocoon
	if(istype(cast_on, /obj/structure/spider/cocoon/blood))
		cocoon = cast_on
		cast_on = locate(/mob/living) in cocoon

	// corpse eating
	if(isliving(cast_on) && !(cast_on == owner))
		var/mob/living/corpse = cast_on
		var/was_player = null
		if(ishuman(corpse))
			var/mob/living/carbon/human/C = cast_on
			was_player = C.mind || C.last_mind || C.ckey

		// If it's a corpse and was not a player
		if(corpse.stat == DEAD && !was_player)
			var/is_animal = istype(corpse, /mob/living/simple_animal)
			if(is_animal)
				var/mob/living/simple_animal/animal = corpse
				if(animal.initial_butcher_count > 0 && length(animal.butcher_results) < animal.initial_butcher_count)
					to_chat(owner, span_warning("This creature has already been partially butchered! There's not enough left to consume."))
					return FALSE

			to_chat(owner, span_notice("You begin to consume [corpse.name]."))
			if(do_after(owner, 20 SECONDS, cocoon || corpse) && !QDELETED(corpse))
				corpse.unequip_everything()
				corpse.gib_without_throwing()
				if(cocoon)
					qdel(cocoon)
				to_chat(owner, span_notice("You finish consuming [corpse.name], restoring your physical form."))
				H.apply_status_effect(/datum/status_effect/buff/healing, 20)
				restore_armor_integrity(H, GNOLL_CONSUME_PELT_RESTORE_PERCENT)
				if(is_animal)
					heal_gnoll(H, 100)
			return TRUE

	to_chat(H, span_warning("You need to target a corpse!"))
	return FALSE

/datum/action/cooldown/spell/gnoll/consume/proc/heal_gnoll(mob/living/carbon/human/H, heal_amt = 7)
	if(!H)
		return

	if(H.blood_volume < BLOOD_VOLUME_NORMAL)
		H.blood_volume = min(H.blood_volume + heal_amt, BLOOD_VOLUME_NORMAL)
	var/list/wCount = H.get_wounds()
	if(length(wCount))
		H.heal_wounds(heal_amt)
		H.update_damage_overlays()
	H.adjustBruteLoss(-heal_amt, 0)
	H.adjustFireLoss(-heal_amt, 0)
	H.adjustOxyLoss(-heal_amt, 0)
	H.adjustToxLoss(-heal_amt, 0)
	H.adjustOrganLoss(ORGAN_SLOT_BRAIN, -heal_amt)
	H.adjustCloneLoss(-heal_amt, 0)
	// 400 for a corpse.
	H.energy_add(heal_amt * 4)

/datum/action/cooldown/spell/gnoll/consume/proc/restore_armor_integrity(mob/living/carbon/human/H, percent)
	if(!H)
		return

	for(var/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/pelt as anything in H.get_gnoll_pelts())
		var/heal_amount = round(pelt.max_integrity * (percent / 100))
		pelt.obj_integrity = min(pelt.obj_integrity + heal_amount, pelt.max_integrity)
		if(pelt.obj_broken && pelt.obj_integrity > 0)
			pelt.obj_fix(null, FALSE)
