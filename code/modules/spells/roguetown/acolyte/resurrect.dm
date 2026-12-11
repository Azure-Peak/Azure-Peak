/obj/effect/proc_holder/spell/invoked/resurrect
	name = "Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Depending on the patron, there might be supplementary requirements or caveats that \
	come with resurrecting the chosen target. </br>Casting this on an undead or unholy target will smite them with explosive results. </br>Depending on how far gone \
	the spirit is, the 'Anastasis' blessing might need to be casted multiple times before successfully resurrecting them. </br>Unlike a regular Healing miracle, this \
	can affect - and resurrect - devout Psydonians as well."
	mechanics_desc = "Revives a valid dead target. Requirements differ by patron: check the listed offerings and nearby holy structure unless a variant says otherwise. The 5-second cast asks the target or their spirit for consent, clears oxygen loss, and brings them back without fully healing them. They receive healing over time and a temporary weakness that lowers all attributes by 1. The spell removes zombie status and grants revival credit once. Unhallowed undead can instead be permanently destroyed if you confirm a purge. If the revived person dies again within 5 minutes, they risk permanent death. This Miracle can affect devoted Psydonites."
	overlay_state = "revive"
	releasedrain = 90
	chargedrain = 0
	chargetime = 50
	range = 1
	warnie = "sydwarning"
	no_early_release = TRUE
	movement_interrupt = TRUE
	chargedloop = /datum/looping_sound/invokeholy
	req_items = list(/obj/item/clothing/neck/roguetown/psicross)
	sound = 'sound/magic/revive.ogg'
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 10 MINUTES
	miracle = TRUE
	devotion_cost = 250
	var/revive_pq = PQ_GAIN_REVIVE
	var/required_structure = /obj/structure/fluff/psycross
	var/required_items = list(/obj/item/clothing/neck/roguetown/psicross = 1)
	var/alt_required_items = list(/obj/item/clothing/neck/roguetown/psicross = 1)
	var/item_radius = 1
	var/debuff_type = /datum/status_effect/debuff/revived
	var/revival_patron_type
	var/structure_range = 1
	var/harms_undead = TRUE
	var/zizo = FALSE
	var/matthios = FALSE
	priest_excluded = TRUE

/obj/effect/proc_holder/spell/invoked/resurrect/proc/get_display_desc(mob/user)
	if(!isliving(user))
		return desc
	var/mob/living/caster = user
	if(!has_revival_upgrade(caster, "revival") && !has_revival_upgrade(caster, "revival_2"))
		return desc
	var/description = "Resurrects the chosen target. Undead targets may be destroyed instead. This can also resurrect devout Psydonians."
	if(istype(src, /obj/effect/proc_holder/spell/invoked/resurrect/dream))
		description += " Successful revivals produce higher-tier dream materials."
	var/atom/structure = required_structure
	description += "<br>Requires [initial(structure.name)] near the target; normal casting requirements still apply."
	var/list/components = get_current_required_items(caster)
	if(length(components))
		var/list/component_descriptions = list()
		for(var/item_path in components)
			var/obj/item/item_type = item_path
			component_descriptions += "[components[item_path]]x [initial(item_type.name)]"
		description += "<br>Required components: [component_descriptions.Join(", ")]."
	else
		description += "<br>" + span_honeyyellow("<b>Revival II:</b> No consumable components are required.")
	if(has_revival_upgrade(caster, "revival"))
		description += "<br>" + span_honeyyellow("<b>Revival I:</b> Only standard revival sickness applies; any patron-specific debuff is removed.")
	return description

/obj/effect/proc_holder/spell/invoked/resurrect/get_spell_statistics(mob/living/user)
	. = ..()
	var/list/needed_items = get_current_required_items(user)

	if(!length(needed_items))
		. += span_notice("<b>Required Components:</b> None.")
		return

	var/has_alt_reduction = SSchimeric_tech.has_revival_cost_reduction() && length(alt_required_items)
	var/cost_header = "Required Components" + (has_alt_reduction ? " (Reduced Cost Active):" : ":")

	. += "<br><span class='notice'><b>[cost_header]</b></span>"

	for(var/item_path in needed_items)
		var/amount = needed_items[item_path]
		var/obj/item/item_datum = item_path
		var/item_name = initial(item_datum.name)

		. += span_info("- [amount]x [item_name][amount > 1 ? "s" : ""]")

/obj/effect/proc_holder/spell/invoked/resurrect/start_recharge()
	var/old_recharge = recharge_time
	recharge_time = initial(recharge_time) * SSchimeric_tech.get_resurrection_multiplier()
	// If the spell was fully charged, keep it fully charged after adjusting recharge_time
	if(charge_counter >= old_recharge && old_recharge > 0)
		charge_counter = recharge_time
	. = ..()

/obj/effect/proc_holder/spell/invoked/resurrect/proc/has_revival_upgrade(mob/living/user, upgrade_id)
	return revival_patron_type && user?.patron?.type == revival_patron_type && GLOB.church_devotion.has_fragmented_upgrade(user.patron, upgrade_id)

/obj/effect/proc_holder/spell/invoked/resurrect/proc/get_current_required_items(mob/living/user)
	if(has_revival_upgrade(user, "revival_2"))
		return list()
	if(SSchimeric_tech.has_revival_cost_reduction() && length(alt_required_items))
		return alt_required_items
	return required_items

/obj/effect/proc_holder/spell/invoked/resurrect/proc/get_revival_debuff(mob/living/user)
	if(has_revival_upgrade(user, "revival"))
		return /datum/status_effect/debuff/revived
	return debuff_type

/obj/effect/proc_holder/spell/invoked/resurrect/cast(list/targets, mob/living/user)
	. = ..()
	if(isliving(targets[1]))
		var/mob/living/target = targets[1]

		var/validation_result = validate_items(target, user)
		if(validation_result != "")
			to_chat(user, span_warning("[validation_result] on the floor next to or on top of [target]."))
			revert_cast()
			return FALSE
		if(!zizo)
			var/found_structure = FALSE
			var/list/search_area = oview(structure_range, target)

			for(var/atom/A in search_area)
				// Check if the atom itself is the required structure type
				if(istype(A, required_structure))
					found_structure = TRUE
					break

				if(istype(A, /turf))
					var/turf/T = A
					for(var/obj/O in T.contents)
						if(istype(O, required_structure))
							found_structure = TRUE
							break // Found it in the turf, no need to check further
				if(found_structure)
					break

			if(!found_structure)
				var/atom/temp_structure = required_structure
				to_chat(user, span_warning("I need a holy [initial(temp_structure.name)] near [target]."))
				revert_cast()
				return FALSE
		if(!target.check_revive(user))
			revert_cast()
			return FALSE

		if(target.mob_biotypes & MOB_UNDEAD && harms_undead) //positive energy harms the undead
			if(alert(user, "[target]'s body rattles and seizes under the divine force. This will likely unmake them permanently. Continue?", "Divine Revival", "PURGE THE UNCLEAN!", "Stop") != "PURGE THE UNCLEAN!")
				to_chat(user, span_notice("You halt the rite before the divine force can fully take hold."))
				revert_cast()
				return FALSE
			target.visible_message(span_danger("[target] is unmade by divine magic!"), span_userdanger("Holy power tears my undead form apart!"))
			playsound(target.loc, 'sound/magic/churn.ogg', 100, TRUE)
			target.dust()
			return TRUE

		var/mob/dead/observer/underworld_spirit = target.get_spirit()
		if(alert(underworld_spirit || target, "They are calling for you. Are you ready?", "TEETERING BETWEEN PARADISE AND PERDITION.", "I need to wake up!", "Don't let me go..") != "I need to wake up!")
			target.visible_message(span_notice("Nothing happens. They are not being let go."))
			return FALSE
		target.adjustOxyLoss(-target.getOxyLoss()) //Ye Olde CPR
		if(!target.revive(full_heal = FALSE))
			to_chat(user, span_warning("Nothing happens."))
			revert_cast()
			return FALSE

		//GET OVER HERE!
		target.grab_ghost(force = TRUE) // even suicides
		target.emote("breathgasp")
		target.Jitter(100)
		target.update_body()
		target.visible_message(span_notice("[target] is revived by divine magic!"), span_green("I awake from the void."))
		if(revive_pq && !HAS_TRAIT(target, TRAIT_IWASREVIVED) && user?.ckey)
			adjust_playerquality(revive_pq, user.ckey)
			ADD_TRAIT(target, TRAIT_IWASREVIVED, "[type]")
		target.mind.remove_antag_datum(/datum/antagonist/zombie)
		target.remove_status_effect(/datum/status_effect/debuff/rotted_zombie)	//Removes the rotted-zombie debuff if they have it - Failsafe for it.
		var/revival_debuff = get_revival_debuff(user)
		if(revival_debuff)
			target.apply_status_effect(revival_debuff)
		//Due to an increased cost and cooldown, these revival types heal quite a bit.
		target.apply_status_effect(/datum/status_effect/buff/healing, 14)
		addtimer(CALLBACK(src, GLOBAL_PROC_REF(deathmark), target), 5 MINUTES)
		consume_items(target, user)
		return TRUE
	revert_cast()
	return FALSE

/proc/deathmark(mob/living/victim)
	if(victim.stat != DEAD)
		victim.apply_status_effect(HAS_TRAIT(victim, TRAIT_LASTLEGS) ? /datum/status_effect/debuff/permadeath/permanent : /datum/status_effect/debuff/permadeath) //The deathmark in question. This temporarily adds unrevivability to the target; die again while it's active, and your story'll be over.. for now.
		victim.play_permadeath_indicator()
		to_chat(victim, span_danger("You suddenly feel a deathly chill from within, as the lux begins to creep across your heart once more. The thread betwixt your soul and body remains thin; to succumb again so soon would ensure its total severance."))

/obj/effect/proc_holder/spell/invoked/resurrect/cast_check(skipcharge, mob/user = usr)
	if(!..())
		to_chat(user, span_warning("The miracle fizzles."))
		return FALSE
	return TRUE

/obj/effect/proc_holder/spell/invoked/resurrect/proc/validate_items(atom/center, mob/living/user)
	// Zizo revivals require nearby bleeding sacrifice instead of items
	if(zizo)
		for(var/mob/living/L in range(1, center))
			if(L == center)
				continue
			if(QDELETED(L))
				continue
			if(L.stat == DEAD)
				continue

			if(L.get_bleed_rate() > 0)
				return ""

		return "A living, bleeding victim"

	if(matthios)
	// Matthios revivals will drain mammon actively now
		return ""

	var/list/current_required_items = get_current_required_items(user)
	var/list/available_items = list()
	var/list/missing_items = list()

	// Scan for items in radius
	for(var/obj/item/I in range(item_radius, center))
		if(I.type in current_required_items)
			available_items[I.type] += 1

	// Check quantities and compile missing list
	for(var/item_type in current_required_items)
		var/needed = current_required_items[item_type]
		var/have = available_items[item_type] || 0

		if(have < needed) {
			var/obj/item/I = item_type
			var/amount_needed = needed - have
			missing_items += "[amount_needed] [initial(I.name)][amount_needed > 1 ? "s" : ""]"
		}

	if(length(missing_items))
		var/string = ""
		for(var/item in missing_items)
			string += item
		return "Missing components: [string]"
	return ""

/obj/effect/proc_holder/spell/invoked/resurrect/proc/consume_items(atom/center, mob/living/user)
	var/list/current_required_items = get_current_required_items(user)
	for(var/item_type in current_required_items)
		var/needed = current_required_items[item_type]

		for(var/obj/item/I in range(item_radius, center))
			if(needed <= 0)
				break
			if(I.type == item_type)
				needed--
				qdel(I)

/obj/effect/proc_holder/spell/invoked/resurrect/abyssor
	revival_patron_type = /datum/patron/divine/abyssor
	name = "Abyssal Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Unlike the 'Anastasis' blessing, this requires a certain type of fish to cast. Cast \
	the blessing on yourself to check what's needed. </br>The resurrected target will not be brought back, alone; a fierce dreamfriend will be tethered to their spirit, \
	stalking and sapping their strength. Slaying this dreamfiend will fully restore their strength. </br>Unlike a regular Healing miracle, this can affect - and resurrect - devout Psydonians as well."
	sound = 'sound/magic/whale.ogg'
	//A medley of common ocean fish, totalling 6
	required_items = list(
		/obj/item/reagent_containers/food/snacks/fish/sole = 2,
		/obj/item/reagent_containers/food/snacks/fish/cod = 2,
		/obj/item/reagent_containers/food/snacks/fish/plaice = 1,
		/obj/item/reagent_containers/food/snacks/fish/lobster = 1,
	)
	alt_required_items = list(
		/obj/item/reagent_containers/food/snacks/fish/plaice = 2,
		/obj/item/reagent_containers/food/snacks/fish/angler = 1
	)
	debuff_type = /datum/status_effect/debuff/dreamfiend_curse
	//This will be Abyssor's statue soon.
	required_structure = /turf/open/water/ocean
	action_icon = 'icons/mob/actions/abyssormiracles.dmi'
	overlay_icon = 'icons/mob/actions/abyssormiracles.dmi'

/datum/status_effect/debuff/dreamfiend_curse
	id = "dreamfiend_curse"
	alert_type = /atom/movable/screen/alert/status_effect/dreamfiend_curse
	/// Type of dreamfiend to summon
	var/dreamfiend_type
	var/obj/effect/proc_holder/spell/invoked/summon_dreamfiend_curse/curse_spell

/datum/status_effect/debuff/dreamfiend_curse/on_creation(mob/living/new_owner)
	// Choose dreamfiend type from weighted list
	var/list/dreamfiend_types = list(
		/mob/living/simple_animal/hostile/rogue/dreamfiend = 50,
		/mob/living/simple_animal/hostile/rogue/dreamfiend/major = 49,
		/mob/living/simple_animal/hostile/rogue/dreamfiend/ancient = 1
	)
	dreamfiend_type = pickweight(dreamfiend_types)

	effectedstats = list(
		STATKEY_STR = 1,
		STATKEY_INT = -5,
		STATKEY_LCK = -5,
		STATKEY_SPD = -2,
		STATKEY_PER = -5
	)

	// Add summoning spell to the victim
	if(!new_owner.mind?.has_spell(/obj/effect/proc_holder/spell/invoked/abyssal_strength))
		curse_spell = new(new_owner)
		new_owner.mind?.AddSpell(curse_spell)
		curse_spell.dreamfiend_type = dreamfiend_type
		curse_spell.timed_cooldown = world.time + 5 MINUTES

	. = ..()

	switch(dreamfiend_type)
		if(/mob/living/simple_animal/hostile/rogue/dreamfiend/ancient)
			linked_alert.icon_state = "dreamfiend_ancient"
			linked_alert.name = "Grand Abyssal Curse."
			linked_alert.desc = "A terrifying presence if felt fraying the edges of my mind. This is a threat I cannot face alone."
		if(/mob/living/simple_animal/hostile/rogue/dreamfiend/major)
			linked_alert.icon_state = "dreamfiend_major"
			linked_alert.name = "Major Abyssal Curse."
			linked_alert.desc = "A great deamon is sapping my mind, a dangerous foe which I must summon to regain my faculties."
		if(/mob/living/simple_animal/hostile/rogue/dreamfiend)
			linked_alert.icon_state = "dreamfiend"

/atom/movable/screen/alert/status_effect/dreamfiend_curse
	name = "Abyssal Curse."
	desc = "A nightmare entity has revived you, but now it is draining your vitality. Summon it to confront it."

/obj/effect/proc_holder/spell/invoked/summon_dreamfiend_curse
	name = "Confront Terror"
	desc = "Summon the dreamfiend haunting you to confront it directly"
	action_icon = 'icons/mob/actions/abyssormiracles.dmi'
	overlay_icon = 'icons/mob/actions/abyssormiracles.dmi'
	overlay_state = "revive"
	chargetime = 0
	invocations = list(span_danger("begins to smell of saltwater. You can hear waves crashing nearby..."))
	invocation_type = "emote"
	sound = 'sound/mobs/abyssal/abyssal_teleport.ogg'
	/// Type of dreamfiend to summon
	var/dreamfiend_type
	recharge_time = 600 SECONDS
	var/timed_cooldown

/obj/effect/proc_holder/spell/invoked/summon_dreamfiend_curse/cast(list/targets, mob/living/user)
	if (world.time < timed_cooldown)
		to_chat(user, span_warning("You must gather your strength before you are ready to confront your terror!"))
		to_chat(user, span_warning("Time remaining: [max(0, timed_cooldown - world.time)/10] seconds."))
		revert_cast()
		return FALSE
	// Summon the dreamfiend
	if(summon_dreamfiend(
		target = user,
		user = user,
		F = dreamfiend_type,
		outer_tele_radius = 6,
		inner_tele_radius = 5
	))
		// Remove the curse after summoning
		user.remove_status_effect(/datum/status_effect/debuff/dreamfiend_curse)
		user.mind.RemoveSpell(src)
		return TRUE

	to_chat(user, span_warning("No valid space to manifest the nightmare!"))
	return FALSE

/obj/effect/proc_holder/spell/invoked/resurrect/pestra
	revival_patron_type = /datum/patron/divine/pestra
	name = "Putrid Revival"
	desc = "Revive the target by consuming heartblood. Self cast for more information."
	sound = 'sound/magic/slimesquish.ogg'
	required_items = list(
		/obj/item/heart_blood_canister/filled = 1,
		/obj/item/heart_blood_vial/filled = 2
	)
	alt_required_items = list(
		/obj/item/heart_blood_vial/filled = 2
	)
	overlay_icon = 'icons/mob/actions/pestraspells.dmi'
	action_icon = 'icons/mob/actions/pestraspells.dmi'
	overlay_state = "resurrect"

/obj/effect/proc_holder/spell/invoked/resurrect/eora
	revival_patron_type = /datum/patron/divine/eora
	//Does heartfelt even exist?
	name = "Heartfelt Revival"
	desc = "Revive the target at a cost, cast on yourself to check.<br>The target will get hungry faster for a time."
	required_items = list(
		/obj/item/reagent_containers/food/snacks/rogue/breadslice/toast = 5
	)
	alt_required_items = list(
		/obj/item/reagent_containers/food/snacks/rogue/bread = 1
	)
	debuff_type = /datum/status_effect/debuff/metabolic_acceleration
	sound = 'sound/magic/heartbeat.ogg'
	overlay_icon = 'icons/mob/actions/eoramiracles.dmi'
	action_icon = 'icons/mob/actions/eoramiracles.dmi'
	overlay_state = "eora_revive"

/atom/movable/screen/alert/status_effect/nutrition_drain
	name = "Metabolic Acceleration"
	desc = "Your body is burning energy at an accelerated rate!"
	icon_state = "nutrition_drain"

/datum/status_effect/debuff/metabolic_acceleration
	id = "metabolic_accel"
	alert_type = /atom/movable/screen/alert/status_effect/nutrition_drain
	tick_interval = 1 MINUTES
	duration = 15 MINUTES

/datum/status_effect/debuff/metabolic_acceleration/tick()
	if(!owner || owner.stat == DEAD)
		qdel(src)
		return

	if(HAS_TRAIT(owner, TRAIT_NOHUNGER))
		// For those without hunger, drain blood instead. CONSEQUENCES FOR MY TRAIT CHOICES?!
		if(ishuman(owner))
			var/mob/living/carbon/human/H = owner
			H.blood_volume = max(H.blood_volume - 100, BLOOD_VOLUME_SURVIVE)
	else
		// For normal humans, drain nutrition
		owner.adjust_nutrition(-100)

/datum/status_effect/debuff/metabolic_acceleration/on_creation(mob/living/new_owner)
	effectedstats = list(
		STATKEY_CON = -5
	)

	return ..()

/obj/effect/proc_holder/spell/invoked/resurrect/xylix
	revival_patron_type = /datum/patron/divine/xylix
	//Cheap, but wildly unpretictable with possibly far worse effects than other methods.
	name = "Anastasis?"
	desc = "Resurrects the chosen target, bringing them back from the dead. Side effects may include crippling weaknesses from other godly rites, ending up \
	butt-naked in the middle of the kingdom's throne room, and much, much, more. </br>Unlike a regular Healing miracle, \
	this can affect - and resurrect - devout Psydonians as well."
	action_icon = 'icons/mob/actions/xylixmiracles.dmi'
	overlay_icon = 'icons/mob/actions/xylixmiracles.dmi'
	overlay_state = "revive"
	debuff_type = /datum/status_effect/debuff/random_revival
	alt_required_items = list(
		/obj/item/clothing/neck/roguetown/psicross/wood = 1
	)

/datum/status_effect/debuff/random_revival
	id = "random_revival_debuff"
	duration = 2 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/random_revival

/datum/status_effect/debuff/random_revival/on_apply()
	. = ..()
	// 10% chance for special teleport effect
	if(prob(10))
		apply_teleport_effect()
	else
		// 90% chance for normal debuff
		apply_random_debuff()
		if(prob(33))
			apply_random_debuff()
		if(prob(20))
			apply_random_debuff()

	return TRUE

/datum/status_effect/debuff/random_revival/proc/apply_random_debuff()
	var/static/list/possible_debuffs = list(
		/datum/status_effect/debuff/revived,
		/datum/status_effect/debuff/dreamfiend_curse,
		/datum/status_effect/debuff/metabolic_acceleration,
		/datum/status_effect/debuff/malum_revival,
		/datum/status_effect/debuff/ravox_revival,
		/datum/status_effect/debuff/dendor_revival,
		/datum/status_effect/debuff/noc_revival,
	)
	var/debuff_type = pick(possible_debuffs)
	owner.apply_status_effect(debuff_type)

/datum/status_effect/debuff/random_revival/proc/apply_teleport_effect()
	var/area/target_area = locate(/area/rogue/indoors/town/manor) in GLOB.sortedAreas
	if(!target_area)
		apply_random_debuff() // Fallback if manor doesn't exist
		return

	// Find valid turf in manor
	var/turf/target_turf
	var/attempts = 0
	var/max_attempts = 5

	while(attempts < max_attempts && !target_turf)
		attempts++

		// Get all turfs in manor area
		var/list/area_turfs = get_area_turfs(target_area.type)
		if(!length(area_turfs))
			break

		var/list/valid_turfs = list()
		for(var/turf/T in area_turfs)
			if(T.density)
				continue
			if(istransparentturf(T))
				continue
			if(T.teleport_restricted)
				continue
			valid_turfs += T

		if(length(valid_turfs))
			target_turf = pick(valid_turfs)

	if(target_turf)
		// Unequip everything before teleporting
		owner.unequip_everything()

		// Teleport to manor
		owner.forceMove(target_turf)
		to_chat(owner, span_userdanger("You wake up in an unfamiliar place, stripped of your belongings!"))
		owner.Jitter(30)
	else
		// Fallback to random debuff if no valid turf found
		apply_random_debuff()

/atom/movable/screen/alert/status_effect/random_revival
	name = "Strange Aftereffects"
	desc = "The revival has left you with unexpected consequences.."

//Dendor, Malum, Ravox, Noc
//Fairly generic for now, I might give these more unique effects later!
/datum/status_effect/debuff/malum_revival
	id = "malum_revival"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/malum_revival

/datum/status_effect/debuff/malum_revival/on_creation(mob/living/new_owner)
	effectedstats = list(
		STATKEY_WIL = -5,
		STATKEY_STR = -2
	)
	return ..()

/atom/movable/screen/alert/status_effect/malum_revival
	name = "Malum's Burden"
	desc = "Your body feels heavy and slow to recover.."
	icon_state = "malum_burden"

/datum/status_effect/debuff/ravox_revival
	id = "ravox_revival"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/ravox_revival

/datum/status_effect/debuff/ravox_revival/on_creation(mob/living/new_owner)
	effectedstats = list(
		STATKEY_STR = -5,
		STATKEY_SPD = -2
	)
	return ..()

/atom/movable/screen/alert/status_effect/ravox_revival
	name = "Ravox's Weakness"
	desc = "Your muscles feel feeble and your movements feel sluggish.."
	icon_state = "ravox_weakness"

/datum/status_effect/debuff/dendor_revival
	id = "dendor_revival"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/dendor_revival

/datum/status_effect/debuff/dendor_revival/on_creation(mob/living/new_owner)
	effectedstats = list(
		STATKEY_SPD = -5,
		STATKEY_CON = -2
	)
	return ..()

/atom/movable/screen/alert/status_effect/dendor_revival
	name = "Dendor's Sluggishness"
	desc = "Your movements are weighted by invisible roots and your body feels fragile.."
	icon_state = "dendor_sluggish"

/datum/status_effect/debuff/noc_revival
	id = "noc_revival"
	duration = 15 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/noc_revival
	tick_interval = 10 SECONDS
	var/static/list/valid_body_zones = list(
		BODY_ZONE_L_ARM,
		BODY_ZONE_R_ARM,
		BODY_ZONE_L_LEG,
		BODY_ZONE_R_LEG
	)

/datum/status_effect/debuff/noc_revival/on_creation(mob/living/new_owner)
	effectedstats = list(STATKEY_INT = -5)
	return ..()

/datum/status_effect/debuff/noc_revival/tick()
	// Check if outside at night
	if(istype(get_area(owner), /area/rogue/outdoors) && (GLOB.tod == "night"))
		if(prob(15))
			to_chat(owner, span_danger("Moonlight sears your flesh!"))
			owner.adjustFireLoss(15)
			if(iscarbon(owner))
				var/mob/living/carbon/C = owner
				var/list/valid_parts = list()

				for(var/obj/item/bodypart/BP in C.bodyparts)
					var/BP_name = BP.name
					if(!BP_name) BP_name = "Unnamed Bodypart" // Fallback

					var/bool_can_bloody_wound = BP.can_bloody_wound()
					var/bool_in_zone = (BP.body_zone in valid_body_zones)
					var/bool_combined_condition = (bool_in_zone && bool_can_bloody_wound)

					if(bool_combined_condition) //Idk but it works like this.
						valid_parts += BP

				if(length(valid_parts))
					var/obj/item/bodypart/BP = pick(valid_parts)
					BP.add_wound(/datum/wound/nocburn, FALSE, "looks burnt.")

/datum/wound/nocburn
	name = "light burn"
	whp = 15
	sewn_whp = 5
	bleed_rate = 0
	clotting_rate = 0.02
	sewn_clotting_rate = 0.02
	clotting_threshold = 0.1
	sewn_clotting_threshold = 0.05
	sew_threshold = 25
	mob_overlay = "cut"
	can_sew = TRUE
	//It's.. a burn..
	can_cauterize = FALSE

/atom/movable/screen/alert/status_effect/noc_revival
	name = "Noc's Moonlit Curse"
	desc = "Your mind feels clouded and moonlight burns your skin."
	icon_state = "noc_curse"

/obj/effect/proc_holder/spell/invoked/resurrect/malum
	revival_patron_type = /datum/patron/divine/malum
	name = "Diligent Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Unlike the 'Anastasis' blessing, this requires a certain type of ingot to cast. Cast \
	the blessing on yourself to check what's needed. </br>Successfully resurrected targets will suffer a strong malus to Strength and Willpower, for some time, before \
	fully recovering. </br>Unlike a regular Healing miracle, this can affect - and resurrect - devout Psydonians as well."
	required_items = list(
		/obj/item/ingot/iron = 3
	)
	alt_required_items = list(
		/obj/item/ingot/copper = 1
	)
	debuff_type = /datum/status_effect/debuff/malum_revival
	sound = 'sound/magic/clang.ogg'
	overlay_icon = 'icons/mob/actions/malummiracles.dmi'
	action_icon = 'icons/mob/actions/malummiracles.dmi'

/obj/effect/proc_holder/spell/invoked/resurrect/ravox
	revival_patron_type = /datum/patron/divine/ravox
	name = "Just Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Unlike the 'Anastasis' blessing, this requires the bones of defeated creechers to cast. Cast \
	the blessing on yourself to check what's needed. </br>Successfully resurrected targets will suffer a strong malus to Strength and Constitution for some time, before \
	fully recovering. </br>Unlike a regular Healing miracle, this can affect - and resurrect - devout Psydonians as well."
	// The items here are somewhat hard to pick as it still has to be something a ravox acolyte would reasonably obtain.
	// Bones insinuate that mayhaps, they went out there to delete some skeletons for justice?
	required_items = list(
		/obj/item/natural/bone = 10
	)
	alt_required_items = list(
		/obj/item/natural/bone = 7
	)
	debuff_type = /datum/status_effect/debuff/ravox_revival
	action_icon = 'icons/mob/actions/ravoxmiracles.dmi'
	overlay_icon = 'icons/mob/actions/ravoxmiracles.dmi'
	overlay_state = "revive"

/obj/effect/proc_holder/spell/invoked/resurrect/dendor
	revival_patron_type = /datum/patron/divine/dendor
	name = "Wild Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Unlike the 'Anastasis' blessing, this requires a certain type of herb, swampweed, and steak to cast. Cast \
	the blessing on yourself to check what's needed. </br>Successfully resurrected targets will suffer a strong malus to Constitution and Speed, for some time, before \
	fully recovering. </br>Unlike a regular Healing miracle, this can affect - and resurrect - devout Psydonians as well."
	//Herbs that have to do with intelligence mostly. Easier to remember.
	required_items = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3,
		/obj/item/alch/mentha = 3,
		/obj/item/reagent_containers/food/snacks/grown/rogue/swampweed = 3
	)
	alt_required_items = list(
		/obj/item/reagent_containers/food/snacks/rogue/meat/steak = 3,
		/obj/item/reagent_containers/food/snacks/grown/rogue/swampweed = 1
	)
	debuff_type = /datum/status_effect/debuff/dendor_revival
	required_structure = /obj/structure/flora/roguetree/wise
	sound = 'sound/magic/birdsong.ogg'

/obj/effect/proc_holder/spell/invoked/resurrect/noc
	revival_patron_type = /datum/patron/divine/noc
	name = "Moonlit Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. </br>Unlike the 'Anastasis' blessing, this requires a certain type of parchment to cast. Cast \
	the blessing on yourself to check what's needed. </br>Successfully resurrected targets will suffer a strong malus to Intelligence, for some time, before \
	fully recovering. </br>Unlike a regular Healing miracle, this can affect - and resurrect - devout Psydonians as well."
	required_items = list(
		/obj/item/paper/scroll = 15
	)
	alt_required_items = list(
		/obj/item/paper = 15
	)
	debuff_type = /datum/status_effect/debuff/noc_revival
	action_icon = 'icons/mob/actions/nocmiracles.dmi'
	overlay_icon = 'icons/mob/actions/nocmiracles.dmi'
	overlay_state = "revive"
	sound = 'sound/magic/owlhoot.ogg'

/obj/effect/proc_holder/spell/invoked/resurrect/dream
	revival_patron_type = /datum/patron/divine/abyssor
	name = "Oneiric Rite of Anastasis"
	desc = "Resurrects the chosen target, bringing them back from the dead. \
	Converts material used into random higher tier materials. \
	The resurrected target will be tethered to a dream entity. They must invoke the daemon and kill it to be freed from their curse. \
	Requires ocean water near."
	sound = 'sound/magic/chime.ogg'

	required_items = list(
		/obj/item/dream_material/dream_spike = 1,
		/obj/item/dream_material/parchment_raw = 1,
		/obj/item/dream_material/dream_ring = 1
	)
	alt_required_items = list(
		/obj/item/dream_material/dream_seed = 1
	)

	debuff_type = /datum/status_effect/debuff/dreamfiend_curse
	required_structure = /turf/open/water/ocean
	action_icon = 'icons/mob/actions/abyssormiracles.dmi'
	overlay_icon = 'icons/mob/actions/abyssormiracles.dmi'
	overlay_state = "paint_revive"

/obj/effect/proc_holder/spell/invoked/resurrect/dream/cast(list/targets, mob/living/user)
	var/mob/living/target = targets[1]
	var/was_dead = isliving(target) && target.stat == DEAD
	. = ..()
	if(. && was_dead && !QDELETED(target) && target.stat != DEAD)
		var/turf/T = get_turf(user)
		if(T)
			var/static/list/t2_items = list(
				/obj/item/dream_material/dream_effigy,
				/obj/item/dream_material/dream_fishes,
				/obj/item/dream_material/dream_blade
			)
			for(var/i in 1 to 3)
				var/chosen_type = pick(t2_items)
				new chosen_type(T)
