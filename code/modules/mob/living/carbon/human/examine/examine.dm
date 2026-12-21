/mob/living/carbon/human/proc/on_examine_face(mob/living/carbon/human/user)
	if(!istype(user))
		return
	if(user.mind && src.client)
		user.mind.i_know_person(src)
	if(user.has_flaw(/datum/charflaw/paranoid))	//The weak should fear the strong..
		if((STASTR - user.STASTR) > 1 && !has_flaw(/datum/charflaw/paranoid))
			user.add_stress(/datum/stressevent/parastr)
	if(HAS_TRAIT(user, TRAIT_JESTERPHOBIA) && job == "Jester")
		user.add_stress(/datum/stressevent/jesterphobia)
	if(HAS_TRAIT(src, TRAIT_BEAUTIFUL) && user != src)
		user.add_stress(/datum/stressevent/beautiful)
	if(HAS_TRAIT(src, TRAIT_UNSEEMLY) && user != src)
		if(!HAS_TRAIT(user, TRAIT_UNSEEMLY))
			user.add_stress(/datum/stressevent/unseemly)
	if(HAS_TRAIT(src, TRAIT_LEPROSY) && user != src)
		user.add_stress(/datum/stressevent/leprosy)
	if(HAS_TRAIT(user, TRAIT_XYLIX) && !user.has_status_effect(/datum/status_effect/buff/xylix_joy) && user.has_stress_event(/datum/stressevent/beautiful))
		user.apply_status_effect(/datum/status_effect/buff/xylix_joy)
		to_chat(user, span_info("Their beauty brings a smile to my face, and fortune to my steps!"))

/mob/living/carbon/human/examine(mob/user)
	. = list()
	if(!user.client?.prefs?.top_examine)
		. += span_info("ø ------------ ø")
	var/observer_privilege = isobserver(user)
	var/t_He = p_they(TRUE)
	var/t_his = p_their()
	var/t_has = p_have()
	var/t_is = p_are()
	var/obscure_name = FALSE
	var/race_name = "<a href='?src=[REF(src)];species_lore=1'><u>[dna.species.race_title || dna.species.name]</u></A> "
	var/origin_name = "<a href='?src=[REF(src)];origin_lore=1'><u>[dna.species.origin]</u></A>"
	var/datum/antagonist/maniac/maniac = user.mind?.has_antag_datum(/datum/antagonist/maniac) //obfusicate examining other races
	var/datum/antagonist/zombie/zombie = user.mind?.has_antag_datum(/datum/antagonist/zombie) //obfusicate examining other races
	var/datum/antagonist/skeleton/skeleton = mind?.has_antag_datum(/datum/antagonist/skeleton) //obfusicate race
	var/datum/antagonist/lich/lich = mind?.has_antag_datum(/datum/antagonist/lich) //obfusicate race
	//outwards examine obfusicates
	if(maniac && (user != src) && !isobserver(user)) //don't obfusicate in dchat
		race_name = "disgusting pig"
	if(zombie && (user != src) && !isobserver(user)) //don't obfusicate in dchat
		race_name = span_boldred("[pick("Shambling Thing", "Taut Thing", "Decrepit Thing", "Wyrd thing", "UHHHHHHH...", "Something", "Walking Thing", "Decaying Thing")]")
		origin_name = "[pick("what..", "huh..", "remember..", "home..", "hell..", "heaven..", "where..", "here..", "somewhere..", "where am I..")]" //confused walking corpse hours
	//inwards I.E we don't show race of these antags, but examining others shows their races
	if(skeleton && !lich)
		race_name = span_boldred("[pick("Shambling Skeleton", "Ancient Skeleton", "Taut Skeleton", "Decrepit Skeleton")]")
	if(lich)
		race_name = span_boldred("[pick("Ancient Skeleton", "Unnatural Skeleton", "Decrepit Skeleton")]")

	var/m1 = "[t_He] [t_is]"
	var/m2 = "[t_his]"
	var/m3 = "[t_He] [t_has]"
	if(user == src)
		m1 = "I am"
		m2 = "my"
		m3 = "I have"

	if(isliving(user))
		var/mob/living/L = user
		if(HAS_TRAIT(L, TRAIT_PROSOPAGNOSIA))
			obscure_name = TRUE

	var/static/list/unknown_names = list(
		"Unknown",
		"Unknown Man",
		"Unknown Woman",
	)
	if(get_face_name("U") != get_unmasked_name()) // 'U' is an impossible name to actually enter; thus, setting that as the default will properly differentiate between having the name 'Unknown' and being masked
		obscure_name = TRUE

	if(observer_privilege)
		obscure_name = FALSE

	if(user.client?.prefs?.top_examine)
		. += generate_main_examine_body(user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, unknown_names)

	if(user != src && HAS_TRAIT(user, TRAIT_MATTHIOS_EYES) && !HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
		var/atom/item = get_most_expensive()
		if(item)
			. += span_notice("You get the feeling [src]'s most valuable possession is \a [item].")
		var/mammonsonperson = get_mammons_in_atom(src)
		var/mammonsinbank = SStreasury.get_balance(src)
		var/totalvalue = mammonsonperson + mammonsinbank
		if(totalvalue && HAS_TRAIT(user, TRAIT_GILDED_SIGHT))
			. += span_notice("They carry [mammonsonperson] mammons, with [format_mammon(mammonsinbank)] stored away, totaling [format_mammon(totalvalue)].")
		else if(mammonsonperson && mammonsonperson >= 100)
			. += span_notice("They carry about [mammonsonperson] mammons with them.")

	if(HAS_TRAIT(user, TRAIT_ROYALSERVANT))
		var/datum/job/our_job = SSjob.name_occupations[job]
		if(is_type_in_list(our_job, list(/datum/job/roguetown/lord, /datum/job/roguetown/lady, /datum/job/roguetown/exlady, /datum/job/roguetown/prince)))
			var/list/tastes = list()
			if(favorite_cuisine)
				tastes += "[culinary_flag_name(GLOB.culinary_cuisines, favorite_cuisine)] cuisine"
			if(favorite_dish)
				tastes += culinary_flag_name(GLOB.culinary_dishes, favorite_dish)
			if(favorite_drink)
				tastes += culinary_flag_name(GLOB.culinary_drinks, favorite_drink)
			if(length(tastes))
				. += span_notice("They have a taste for [english_list(tastes)].")

	var/is_stupid = FALSE
	var/is_smart = FALSE
	var/is_normal = FALSE
	var/guarded = FALSE
	if(ishuman(user))
		var/mob/living/carbon/human/H = user

		if(HAS_TRAIT(H, TRAIT_INTELLECTUAL) || H.get_skill_level(H, /datum/skill/craft/blacksmithing) >= SKILL_EXP_EXPERT)
			is_smart = TRUE
		if(((H?.STAINT - 10) + round((H?.STAPER - 10) / 2) + H.get_skill_level(/datum/skill/misc/reading)) < 0 && !is_smart)
			is_stupid = TRUE
		if(((H?.STAINT - 10) + (H?.STAPER - 10) + H.get_skill_level(/datum/skill/misc/reading)) >= 5)
			is_normal = TRUE

		if(user != src)
			if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
				guarded = TRUE

	if(HAS_TRAIT(user, TRAIT_DEADITE) && !HAS_TRAIT(src, TRAIT_ZOMBIE_IMMUNE) && src.stat == !DEAD) //don't add DNR to the checks, I know they can't turn but you're meant to still hunt them down and kill them.
		. += span_cult(pick("KILL IT. KILL IT", "FLESH. HUNGER.", "KILL. CONSUME.", "CONSUME.", "CLAW. BITE. KILL.", "EAT. FLESH. HUNGER.", "KILL THE RASPING THING.", "HUNGER.", "EAT IT.", "MUST HAVE FLESH."))

	if(user != src)
		var/datum/mind/Umind = user.mind
		if(Umind && mind)
			for(var/datum/antagonist/aD in mind.antag_datums)
				for(var/datum/antagonist/bD in Umind.antag_datums)
					var/shit = bD.examine_friendorfoe(aD,user,src)
					if(shit)
						. += shit
		if(user.mind?.has_antag_datum(/datum/antagonist/vampire) || user.mind?.has_antag_datum(/datum/antagonist/vampire))
			. += span_userdanger("<a href='?src=[REF(src)];task=bloodpoolinfo;'>Vitae: [(mind && !clan) ? (bloodpool * CLIENT_VITAE_MULTIPLIER) : bloodpool]; Blood: [blood_volume]</a>")

	if(is_npc(src) && src.stat == CONSCIOUS)
		. += span_warning("[src]'s hollow expression is filled with mindless anger!")

	// CLOTHING START
	. += generate_clothing_examine(m1, m2, m3, is_smart, is_stupid, is_normal, guarded, user)
	// CLOTHING END

	var/datum/status_effect/bugged/effect = has_status_effect(/datum/status_effect/bugged)
	if(effect && HAS_TRAIT(user, TRAIT_INQUISITION))
		. += "<A href='?src=[REF(src)];item=[effect.device]'><span class='warning'>[m3] \a [effect.device] implanted.</span></A>"

	if(HAS_TRAIT(src, TRAIT_SILVER_BLESSED) && user.mind?.has_antag_datum(/datum/antagonist/vampire))
		. += span_redtext ("SILVER-BLOODED...")

	var/list/msg = list()

	var/appears_dead = FALSE
	if(stat == DEAD || (HAS_TRAIT(src, TRAIT_FAKEDEATH)))
		appears_dead = TRUE

	var/temp = 0
	for(var/obj/item/bodypart/part as anything in bodyparts)
		if(part.max_damage)
			temp = max(temp, part.get_damage() / part.max_damage)
	if(!HAS_TRAIT(src, TRAIT_NOPAIN))
		temp = max(temp, get_complex_pain() / max(pain_threshold, 1))

	if (get_bodypart(BODY_ZONE_HEAD)?.grievously_wounded)
		msg += span_bloody("<b>[p_their(TRUE)] neck is a ghastly ruin of blood and bone, barely hanging on!</b>")

	if(!(user == src && src.hal_screwyhud == SCREWYHUD_HEALTHY))
		switch(temp)
			if(0.05 to 0.25)
				msg += "[m1] a little wounded."
			if(0.25 to 0.5)
				msg += "[m1] wounded."
			if(0.5 to CRIT_DISMEMBER_DAMAGE_THRESHOLD)
				msg += "<B>[m1] severely wounded.</B>"
			if(CRIT_DISMEMBER_DAMAGE_THRESHOLD to INFINITY)
				msg += span_danger("[m1] gravely wounded.")

	switch(blood_volume)
		if(-INFINITY to BLOOD_VOLUME_SURVIVE)
			msg += span_artery("<B>[m1] extremely pale and sickly.</B>")
		if(BLOOD_VOLUME_SURVIVE to BLOOD_VOLUME_BAD)
			msg += span_artery("<B>[m1] very pale.</B>")
		if(BLOOD_VOLUME_BAD to BLOOD_VOLUME_OKAY)
			msg += span_artery("[m1] pale.")
		if(BLOOD_VOLUME_OKAY to BLOOD_VOLUME_SAFE)
			msg += span_artery("[m1] a little pale.")

	var/bleed_rate = get_bleed_rate()
	if(bleed_rate)
		if(!is_stupid)
			bleed_rate *= get_bleed_mod() * physiology.bleed_mod
			var/wording = "gushing blood"
			switch(bleed_rate)
				if(0 to 1)
					wording = "bleeding slightly"
				if(1 to 3)
					wording = "bleeding"
				if(3 to 8)
					wording = "bleeding a lot"
				if(8 to 18)
					wording = "bleeding profusely"
			var/list/bleeding_limbs = list()
			var/static/list/bleed_zones = list(
				BODY_ZONE_HEAD,
				BODY_ZONE_CHEST,
				BODY_ZONE_R_ARM,
				BODY_ZONE_L_ARM,
				BODY_ZONE_R_LEG,
				BODY_ZONE_L_LEG,
			)
			for(var/bleed_zone in bleed_zones)
				var/obj/item/bodypart/bleeder = get_bodypart(bleed_zone)
				if(!bleeder?.get_bleed_rate() || (!observer_privilege && !get_location_accessible(src, bleeder.body_zone)))
					continue
				bleeding_limbs += parse_zone(bleeder.body_zone)
			if(length(bleeding_limbs))
				if(bleed_rate >= 3)
					msg += span_bloody("<B>[capitalize(m2)] [english_list(bleeding_limbs)] [bleeding_limbs.len > 1 ? "are" : "is"] [wording]!</B>")
				else
					msg += span_bloody("[capitalize(m2)] [english_list(bleeding_limbs)] [bleeding_limbs.len > 1 ? "are" : "is"] [wording]!")
			else
				if(bleed_rate >= 3)
					msg += span_bloody("<B>[m1] [wording]</B>!")
				else
					msg += span_bloody("[m1] [wording]!")
		else
			if(isliving(user))
				var/mob/living/M = user
				if(M.patron.type == /datum/patron/inhumen/graggar)
					msg += span_bloody("[m1] shedding lyfe's blood, exposing weakness!")
				else
					msg += span_bloody("[m1] letting out the red stuff!")

	var/missing_head = FALSE
	var/list/missing_limbs = list()
	for(var/missing_zone in get_missing_limbs())
		if(missing_zone == BODY_ZONE_HEAD)
			missing_head = TRUE
			if (isdullahan(src))
				var/datum/species/dullahan/user_species = dna.species
				if(user_species.headless && user != src && !isdullahan(user))
					user.add_stress(/datum/stressevent/headless)
		missing_limbs += parse_zone(missing_zone)

	if(length(missing_limbs))
		var/missing_limb_message = "<B>[capitalize(m2)] [english_list(missing_limbs)] [missing_limbs.len > 1 ? "are" : "is"] gone.</B>"
		if(missing_head)
			missing_limb_message = span_dead("[missing_limb_message]")
		else
			missing_limb_message = span_danger("[missing_limb_message]")
		msg += missing_limb_message

	if(pulledby && pulledby.grab_state)
		msg += "[m1] being grabbed by [pulledby]."

	if(nutrition < (NUTRITION_LEVEL_STARVING - 50))
		msg += "[m1] looking emaciated."

	if(HAS_TRAIT(user, TRAIT_EXTEROCEPTION))
		switch(nutrition)
			if(NUTRITION_LEVEL_HUNGRY to NUTRITION_LEVEL_FED)
				msg += "[m1] looking peckish."
			if(NUTRITION_LEVEL_STARVING to NUTRITION_LEVEL_HUNGRY)
				msg += "[m1] looking hungry."
			if(NUTRITION_LEVEL_STARVING-50 to NUTRITION_LEVEL_STARVING)
				msg += "[m1] looking starved."
		switch(hydration)
			if(HYDRATION_LEVEL_THIRSTY to HYDRATION_LEVEL_SMALLTHIRST)
				msg += "[m1] looking like [m2] mouth is dry."
			if(HYDRATION_LEVEL_DEHYDRATED to HYDRATION_LEVEL_THIRSTY)
				msg += "[m1] looking thirsty for a drink."
			if(0 to HYDRATION_LEVEL_DEHYDRATED)
				msg += "[m1] looking parched."

	if(has_status_effect(/datum/status_effect/fire_handler))
		msg += "[m1] covered in something flammable."
	if(has_status_effect(/datum/status_effect/fire_handler/wet_stacks))
		msg += "[m1] soaked."

	var/list/status_examines = status_effect_examines()
	if(length(status_examines))
		msg += status_examines

	if(islist(stun_absorption))
		for(var/i in stun_absorption)
			if(stun_absorption[i]["end_time"] > world.time && stun_absorption[i]["examine_message"])
				msg += "[m1][stun_absorption[i]["examine_message"]]"

	if(src.skin_armor && istype(src.skin_armor, /obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed))
		var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/bestowed/W = src.skin_armor
		var/time_remaining = max(0, W.expires_at - world.time)
		var/total_seconds = round(time_remaining / 10)
		var/minutes = floor(total_seconds / 60)
		var/seconds = total_seconds % 60
		if(minutes > 0)
			msg += "<font color='#ffbd09'>A temporary ward surrounds them. It will last for [minutes] minute[minutes == 1 ? "" : "s"], [seconds] second[seconds == 1 ? "" : "s"].</font>"
		else
			msg += "<font color='#ffbd09'>A temporary ward surrounds them. It will last for [seconds] second[seconds == 1 ? "" : "s"].</font>"


	if(!appears_dead)
		var/skipface = (wear_mask && (wear_mask.flags_inv & HIDEFACE)) || (head && (head.flags_inv & HIDEFACE))
		if(!skipface)
			switch(disgust)
				if(DISGUST_LEVEL_SLIGHTLYGROSS to DISGUST_LEVEL_GROSS)
					msg += "[m1] a little disgusted."
				if(DISGUST_LEVEL_GROSS to DISGUST_LEVEL_VERYGROSS)
					msg += "[m1] disgusted."
				if(DISGUST_LEVEL_VERYGROSS to DISGUST_LEVEL_DISGUSTED)
					msg += "[m1] really disgusted."
				if(DISGUST_LEVEL_DISGUSTED to INFINITY)
					msg += "<B>[m1] extremely disgusted.</B>"

			switch(drunkenness)
				if(11 to 21)
					msg += "[m1] slightly flushed."
				if(21.01 to 41)
					msg += "[m1] flushed."
				if(41.01 to 51)
					msg += "[m1] quite flushed and [m2] breath smells of alcohol."
				if(51.01 to 61)
					msg += "[m1] very flushed, with breath reeking of alcohol."
				if(61.01 to 91)
					msg += "[m1] looking like a drunken mess."
				if(91.01 to INFINITY)
					msg += "[m1] a shitfaced, slobbering wreck."

			if(user.has_empath_for(src) && HAS_TRAIT(src, TRAIT_DETACHED))
				msg += "[m1] completely hollow inside, radiating a deep, tragic silence."

			var/stress = get_stress_amount()
			if(user.has_empath_for(src))
				switch(stress)
					if(20 to INFINITY)
						msg += "[m1] extremely stressed."
					if(10 to 19)
						msg += "[m1] very stressed."
					if(1 to 9)
						msg += "[m1] a little stressed."
					if(-9 to 0)
						msg += "[m1] not stressed."
					if(-19 to -10)
						msg += "[m1] somewhat at peace."
					if(-20 to INFINITY)
						msg += "[m1] at peace inside."
			else if(stress > 10)
				msg += "[m3] stress all over [m2] face."

		switch(jitteriness)
			if(300 to INFINITY)
				msg += "<B>[m1] convulsing violently!</B>"
			if(200 to 300)
				msg += "[m1] extremely jittery."
			if(100 to 200)
				msg += "[m1] twitching ever so slightly."

		if(InCritical())
			msg += span_warning("[m1] barely conscious.")
		else
			if(stat >= UNCONSCIOUS)
				msg += "[m1] [IsSleeping() ? "sleeping" : "unconscious"]."
			else if(eyesclosed)
				msg += "[capitalize(m2)] eyes are closed."
			else if(has_status_effect(/datum/status_effect/debuff/sleepytime))
				msg += "[m1] looking a little tired."
	else
		msg += "[m1] unconscious."

	if(length(msg))
		. += span_warning("[msg.Join("\n")]")

	for(var/obj/item/bodypart/part as anything in bodyparts)
		if(LAZYLEN(part.embedded_objects))
			for(var/obj/item/stuck_thing as anything in part.embedded_objects)
				if(stuck_thing.w_class >= WEIGHT_CLASS_SMALL)
					. += span_bloody("<b>[m3] \a [stuck_thing] stuck in [m2] [part.name]!</b>")

	if((user != src) && isliving(user))
		var/mob/living/L = user
		var/final_str = STASTR
		var/final_con = STACON
		if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			final_str = L.STASTR - rand(1,2)
			final_con = L.STACON - rand(1,2)
		var/strength_diff = final_str - L.STASTR
		var/con_diff = final_con - L.STACON

		var/str_desc
		var/str_extreme = FALSE
		switch(strength_diff)
			if(5 to INFINITY)
				str_desc = "much stronger"
				str_extreme = TRUE
			if(1 to 5)
				str_desc = "stronger"
			if(-5 to -1)
				str_desc = "weaker"
			if(-INFINITY to -5)
				str_desc = "much weaker"
				str_extreme = TRUE

		var/con_desc
		var/con_extreme = FALSE
		switch(con_diff)
			if(5 to INFINITY)
				con_desc = "much tougher"
				con_extreme = TRUE
			if(1 to 5)
				con_desc = "tougher"
			if(-5 to -1)
				con_desc = "frailer"
			if(-INFINITY to -5)
				con_desc = "much frailer"
				con_extreme = TRUE

		var/is_extreme = str_extreme || con_extreme
		var/phys_msg
		if(str_desc && con_desc)
			var/connector = ((strength_diff > 0) == (con_diff > 0)) ? "and" : "but"
			phys_msg = "[t_He] look[p_s()] [str_desc] [connector] [con_desc] than me."
		else if(str_desc)
			phys_msg = "[t_He] look[p_s()] [str_desc] than me."
		else if(con_desc)
			phys_msg = "[t_He] look[p_s()] [con_desc] than me."
		else
			phys_msg = "[t_He] look[p_s()] about as strong as I."

		if(is_extreme)
			. += span_warning("<B>[phys_msg]</B>")
		else if(str_desc || con_desc)
			. += span_warning(phys_msg)
		else
			. += phys_msg

	if((HAS_TRAIT(user,TRAIT_INTELLECTUAL)))
		var/mob/living/L = user
		var/final_int = STAINT
		if(HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS))
			final_int = L.STAINT
		var/int_diff = final_int - L.STAINT
		switch(int_diff)
			if(5 to INFINITY)
				. += span_revenwarning("[t_He] look[p_s()] far more intelligent than me.")
			if(2 to 5)
				. += span_revenminor("[t_He] look[p_s()] smarter than me.")
			if(-1 to 1)
				. += "[t_He] look[p_s()] about as intelligent as I."
			if(-5 to -2)
				. += span_revennotice("[t_He] look[p_s()] dumber than me.")
			if(-INFINITY to -5)
				. += span_revennotice("[t_He] look[p_s()] as blunt-minded as a rock.")

	if(maniac)
		var/obj/item/organ/heart/heart = getorganslot(ORGAN_SLOT_HEART)
		if(heart?.inscryption && (heart.inscryption_key in maniac.key_nums))
			. += span_danger("[t_He] know[p_s()] [heart.inscryption_key], I AM SURE OF IT!")

	if(!HAS_TRAIT(src, TRAIT_DECEIVING_MEEKNESS) && user != src)
		if(isliving(user))
			var/mob/living/L = user
			if((L.STAINT > 9 && L.STAPER > 9) || HAS_TRAIT(L, TRAIT_INTELLECTUAL))
				if(HAS_TRAIT(src, TRAIT_COMBAT_AWARE))
					. += span_warning("<i>[m1] battle-aware.</i>")
				if(HAS_TRAIT(src, TRAIT_DEATHLESS) && !mind?.has_antag_datum(/datum/antagonist/vampire))
					. += span_warning("<i>[m1] absent of lyfe. [t_He] will linger even without blood.</i>")
				if(HAS_TRAIT(user, TRAIT_COMBAT_AWARE))
					var/obj/item/userheld = user.get_active_held_item()
					var/obj/item/srcheld = get_active_held_item()
					var/skilldiff = round(user.get_wskill(userheld, /datum/skill/combat/unarmed) - get_wskill(srcheld, /datum/skill/combat/unarmed), 1)
					if(!skilldiff)
						. += "<font size = 3><i>[skilldiff_report(skilldiff)] in our wielded skills.</i></font>"
					else
						. += "<font size = 3><i>[skilldiff_report(skilldiff)] in my wielded skill than they are in theirs.</i></font>"

	if(lip_style)
		switch(lip_color)
			if("red")
				. += "<span class='info' style='color: #a81324'>[m1] wearing red lipstick.</span>"
			if("purple")
				. += "<span class='info' style='color: #800080'>[m1] wearing purple lipstick.</span>"
			if("lime")
				. += "<span class='info' style='color: #00FF00'>[m1] wearing lime lipstick.</span>"
			if("black")
				. += "<span class='info' style='color: #313131ff'>[m1] wearing black lipstick.</span>"

	if(show_descriptors)
		var/list/lines
		if((get_face_name("U") != get_unmasked_name()) && !observer_privilege)
			lines = build_cool_description_unknown(get_mob_descriptors_unknown(obscure_name, user), src)
		else
			lines = build_cool_description(get_mob_descriptors(obscure_name, user), src)

		var/app_str
		if(!(user.client?.prefs?.full_examine))
			app_str = "<details><summary>[span_info("Details")]</summary>"

		for(var/i in 1 to length(lines))
			app_str += span_info(lines[i])
			if(i != length(lines))
				app_str += "<br>"
		if(!(user.client?.prefs?.full_examine))
			if(length(lines))
				app_str += "</details>"

		. += app_str

	if(dna?.species?.type == /datum/species/gnoll)
		if(istype(user, /mob/living/carbon/human))
			var/mob/living/carbon/human/H = user
			if(H.dna?.species?.type == /datum/species/gnoll)
				if(user.advjob)
					. += span_notice("<i>They are a [advjob] of the pack.</i>")

	var/trait_exam = common_trait_examine()
	if(!isnull(trait_exam))
		. += trait_exam

	if(!user.client?.prefs?.top_examine)
		. += generate_main_examine_body(user, m1, m2, m3, obscure_name, race_name, origin_name, observer_privilege, unknown_names)

	if(pose_text)
		. += fieldset_block("Pose", pose_text, "pose_block")

	if(HAS_TRAIT(user, TRAIT_ASSASSIN) && src.has_flaw(/datum/charflaw/targeted))
		if(ishuman(user))
			var/mob/living/carbon/human/H = user
			if(locate(/obj/item/rogueweapon/huntingknife/idagger/steel/profane) in H.get_all_gear())
				if(HAS_TRAIT(src, TRAIT_CLAIMED_BY_DARKSTAR))
					. += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [src.real_name]! Successfully claimed!\"</i>")
				else if(src.stat != DEAD)
					. += "<span style='color:#3F5C6D'>The profane dagger</span> whispers, " + span_cult("<i>\"That's [src.real_name]! SLAY THEM!\"</i>")

	SEND_SIGNAL(src, COMSIG_PARENT_EXAMINE, user, .)
