/datum/component/night_form
	var/transformed = FALSE
	var/transforming = FALSE
	var/untransforming = FALSE
	var/chosen_form_path
	var/datum/mind/owner_mind

	var/static/list/possible_forms = list(
		"Wolf" = /mob/living/carbon/human/species/wildshape/volf/accursed,
		"Vernard" = /mob/living/carbon/human/species/wildshape/fox/accursed,
		"Saiga" = /mob/living/carbon/human/species/wildshape/saiga/accursed,
		"Cat" = /mob/living/carbon/human/species/wildshape/cat,
		"Spider" = /mob/living/carbon/human/species/wildshape/spider,
		"Direvolf" = /mob/living/carbon/human/species/wildshape/direvolf/accursed,
		"Direbear" = /mob/living/carbon/human/species/wildshape/bear,
	)

/datum/component/night_form/Initialize()
	if(!istype(parent, /datum/mind))
		return COMPONENT_INCOMPATIBLE

	owner_mind = parent
	var/mob/living/carbon/human/H = owner_mind.current

	if(!istype(H))
		return COMPONENT_INCOMPATIBLE

	INVOKE_ASYNC(src, PROC_REF(choose_form), H)
	START_PROCESSING(SSprocessing, src)

/datum/component/night_form/proc/choose_form(mob/living/carbon/human/H)
	if(!H.client)
		return

	var/chosen_name = tgui_input_list(H, "What shape did the Wild One force upon your soul?", "Bestial Form", possible_forms + "Random each time")
	if(QDELETED(src))
		return

	if(!chosen_name)
		to_chat(H, span_warning("You hesitated, and the wilds chose for you. Your form shall be unpredictable."))
		return

	chosen_form_path = possible_forms[chosen_name]
	if(chosen_form_path)
		to_chat(H, span_notice("You have chosen the path of the [chosen_name]."))
	else
		to_chat(H, span_notice("You have chosen an unpredictable nature. Each night you shall take a different form."))

/datum/component/night_form/proc/get_transform_path()
	return chosen_form_path || possible_forms[pick(possible_forms)]

/datum/component/night_form/process()
	if(!owner_mind)
		qdel(src)
		return

	var/mob/living/carbon/human/H = owner_mind.current
	if(!istype(H))
		return

	if(H.stat == DEAD)
		return
	if(H.advsetup)
		return

	if(H.mind?.has_antag_datum(/datum/antagonist/werewolf))
		to_chat(H, span_userdanger("The beast's curse overwhelms the moon's call! Your old affliction is consumed by a darker power..."))
		qdel(src)
		return

	if(!transformed && !transforming)
		if(GLOB.tod == "night")
			if(isturf(H.loc))
				var/turf/loc = H.loc
				if(loc.can_see_sky())
					to_chat(H, span_warning("The moonlight stirs something within you..."))
					H.playsound_local(get_turf(H), 'sound/music/wolfintro.ogg', 80, FALSE, pressure_affected = FALSE)
					if(H.show_redflash())
						H.flash_fullscreen("redflash3")
					transforming = world.time

	else if(transforming)
		if(world.time >= transforming + 20 SECONDS)
			H.wildshape_transformation(get_transform_path(), grant_devotion = FALSE)
			transforming = FALSE
			transformed = TRUE
			untransforming = FALSE

		else if(world.time >= transforming + 15 SECONDS)
			if(H.show_redflash())
				H.flash_fullscreen("redflash3")
			H.emote("pain", forced = TRUE)
			to_chat(H, span_danger("Your body twists and reforms!"))
			H.Stun(20)
			H.Knockdown(20)

		else if(world.time >= transforming + 5 SECONDS)
			to_chat(H, span_warning("Your muscles begin to ache..."))

	else if(transformed)
		if(GLOB.tod != "night")
			if(!untransforming)
				untransforming = world.time

			if(world.time >= untransforming + 20 SECONDS)
				var/mob/living/carbon/human/species/wildshape/current_form = H
				if(istype(current_form) && current_form.stored_mob)
					current_form.wildshape_untransform()
				transformed = FALSE
				untransforming = FALSE

			else if(world.time >= untransforming + 10 SECONDS)
				to_chat(H, span_warning("The daylight weakens your bestial form..."))

/datum/component/night_form/Destroy()
	STOP_PROCESSING(SSprocessing, src)
	owner_mind = null
	return ..()
