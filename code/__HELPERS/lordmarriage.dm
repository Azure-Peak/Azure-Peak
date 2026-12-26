// Relationship defines.

// This choice determines how many consort/suitor slots open.
#define DUCAL_RELATIONSHIP_MARRIED "Married"
#define DUCAL_RELATIONSHIP_POLYGAMOUS "Polygamous"
#define DUCAL_RELATIONSHIP_SINGLE "Single"
#define DUCAL_RELATIONSHIP_WIDOWED "Widowed"

// This choice gender-locks consort slots and is only required if there's consort slots open.
#define DUCAL_AFFECTION_MEN "Men"
#define DUCAL_AFFECTION_WOMEN "Women"
#define DUCAL_AFFECTION_NONBINARY "Others"

// This choice determines the relationship of the heirs to the crown.
// Cousins are probably about as far removed from the duke as it should get; anything more feels kind of nonsensical.
// If you want to play someone not at all related to the duke, prince probably isn't the appropriate role for that.
#define DUCAL_HEIR_RELATIONSHIP_CHILDREN "Children"
#define DUCAL_HEIR_RELATIONSHIP_SIBLINGS "Siblings"
#define DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS "Nieces & Nephews"
#define DUCAL_HEIR_RELATIONSHIP_COUSINS "Cousins"

GLOBAL_VAR(ducal_heir_relationship)
GLOBAL_VAR(ducal_lineage_ruler_mind)
GLOBAL_VAR(ducal_relationship_status)
GLOBAL_VAR_INIT(ducal_lineage_revision, 0)
GLOBAL_LIST_INIT(ducal_relationship_choices, list(DUCAL_RELATIONSHIP_MARRIED, DUCAL_RELATIONSHIP_SINGLE, DUCAL_RELATIONSHIP_WIDOWED, DUCAL_RELATIONSHIP_POLYGAMOUS))
GLOBAL_LIST_INIT(ducal_affection_choices, list(DUCAL_AFFECTION_MEN, DUCAL_AFFECTION_WOMEN, DUCAL_AFFECTION_NONBINARY))
GLOBAL_LIST_INIT(ducal_heir_choices, list(DUCAL_HEIR_RELATIONSHIP_CHILDREN, DUCAL_HEIR_RELATIONSHIP_SIBLINGS, DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS, DUCAL_HEIR_RELATIONSHIP_COUSINS))
GLOBAL_LIST_INIT(ducal_consort_pronouns, list())

/mob/var/datum/ducal_lineage_menu/ducal_lineage_menu
/mob/living/var/ducal_lineage_notified_revision = 0
/mob/living/carbon/human/var/datum/ducal_surname_offer/ducal_surname_offer
/mob/living/carbon/human/var/ducal_surname_offer_done = FALSE
/mob/living/carbon/human/var/ducal_spawn_setup_role
/mob/living/carbon/human/var/ducal_spawn_ready = FALSE

//Lineage menu is only handled after subclass/spawn loadout stuff.
/mob/living/carbon/human/proc/queue_ducal_spawn_setup()
	if(ducal_spawn_setup_role || !(job in list("Grand Duke", "Prince", "Consort")) || mind?.assigned_role != job)
		return
	ducal_spawn_setup_role = job
	invoke_after_loadout(CALLBACK(src, PROC_REF(schedule_ducal_spawn_setup)))

/mob/living/carbon/human/proc/schedule_ducal_spawn_setup()
	// Allow the class selection handler to close before displaying royal choices.
	addtimer(CALLBACK(src, PROC_REF(finish_ducal_spawn_setup)), 1)

/mob/living/carbon/human/proc/finish_ducal_spawn_setup()
	if(QDELETED(src) || job != ducal_spawn_setup_role || mind?.assigned_role != ducal_spawn_setup_role)
		return
	ducal_spawn_ready = TRUE
	switch(job)
		if("Grand Duke")
			var/list/prefs = mind?.job_subprefs?["Grand Duke"]
			var/list/affections = normalize_ducal_affection_selection(islist(prefs) ? prefs["affections"] : null)
			if(!islist(prefs) || !valid_ducal_lineage(prefs["relationship"], affections, prefs["heirs"]) || !apply_ducal_lineage(src, prefs["relationship"], affections, prefs["heirs"]))
				open_ducal_lineage()
		if("Prince")
			RegisterSignal(src, COMSIG_MOB_LOGIN, PROC_REF(on_ducal_heir_login))
			notify_ducal_heir(src, src)
			offer_ducal_surname()
		if("Consort")
			offer_ducal_surname()

/mob/living/carbon/human/proc/on_ducal_heir_login()
	SIGNAL_HANDLER
	notify_ducal_heir(src, src)

/mob/living/carbon/human/proc/offer_ducal_surname()
	if(ducal_surname_offer_done)
		return
	if(ducal_surname_offer)
		qdel(ducal_surname_offer)
	ducal_surname_offer = new(src)
	ducal_surname_offer.show_prompt()

/datum/ducal_surname_offer
	var/mob/living/carbon/human/owner
	var/role
	var/surname
	var/warned_waiting = FALSE

/datum/ducal_surname_offer/New(mob/living/carbon/human/new_owner)
	owner = new_owner
	role = owner.job
	RegisterSignal(owner, COMSIG_MOB_LOGIN, PROC_REF(on_login))
	RegisterSignal(owner, COMSIG_PARENT_QDELETING, PROC_REF(on_owner_deleted))
	RegisterSignal(SSdcs, COMSIG_TICKER_RULERMOB_SET, PROC_REF(on_ruler_set))

/datum/ducal_surname_offer/Destroy()
	if(owner)
		UnregisterSignal(owner, list(COMSIG_MOB_LOGIN, COMSIG_PARENT_QDELETING))
		if(owner.ducal_surname_offer == src)
			owner.ducal_surname_offer = null
		owner = null
	UnregisterSignal(SSdcs, COMSIG_TICKER_RULERMOB_SET)
	return ..()

/datum/ducal_surname_offer/proc/on_login()
	SIGNAL_HANDLER
	show_prompt()

/datum/ducal_surname_offer/proc/on_owner_deleted()
	SIGNAL_HANDLER
	qdel(src)

/datum/ducal_surname_offer/proc/on_ruler_set()
	SIGNAL_HANDLER
	if(!surname)
		show_prompt()

/datum/ducal_surname_offer/proc/show_prompt()
	if(!owner.client)
		return
	if(owner.job != role || owner.mind?.assigned_role != role)
		qdel(src)
		return
	if(!surname)
		var/mob/ruler = SSticker.rulermob
		if(!ruler)
			if(!warned_waiting)
				to_chat(owner, span_notice("When a Grand Duke arrives, I may choose whether to take their surname."))
				warned_waiting = TRUE
			return
		surname = get_lord_surname(ruler.real_name)
		if(!surname)
			to_chat(owner, span_warning("The Grand Duke's surname could not be determined."))
			return
		UnregisterSignal(SSdcs, COMSIG_TICKER_RULERMOB_SET)
	to_chat(owner, span_notice("Would I like to take the Grand Duke's surname, [html_encode(surname)]? <a href='?src=[REF(src)];ducal_surname=yes'>\[Yes\]</a> | <a href='?src=[REF(src)];ducal_surname=no'>\[No\]</a>"))

/datum/ducal_surname_offer/Topic(href, list/href_list)
	. = ..()
	if(usr != owner || !owner.client || !surname)
		return
	var/choice = href_list["ducal_surname"]
	if(!(choice in list("yes", "no")))
		return
	if(owner.job != role || owner.mind?.assigned_role != role)
		to_chat(owner, span_warning("This surname choice is no longer available for my role."))
	else if(choice == "yes")
		give_lord_surname(owner, surname)
		to_chat(owner, span_notice("I am known as [html_encode(owner.real_name)]."))
	else
		to_chat(owner, span_notice("I will keep my own name."))
	owner.ducal_surname_offer_done = TRUE
	qdel(src)

/mob/proc/open_ducal_lineage()
	if(SSticker.rulermob != src)
		if(ducal_lineage_menu)
			qdel(ducal_lineage_menu)
		return
	if(!client)
		addtimer(CALLBACK(src, PROC_REF(open_ducal_lineage)), 50)
		return
	if(!ducal_lineage_menu)
		ducal_lineage_menu = new(src)
	ducal_lineage_menu.ui_interact(src)

/datum/ducal_lineage_menu
	var/mob/owner
	var/relationship
	var/affections
	var/heirs
	var/confirmed = FALSE

/datum/ducal_lineage_menu/New(mob/new_owner)
	owner = new_owner
	affections = list()

/datum/ducal_lineage_menu/Destroy()
	SStgui.close_uis(src)
	if(owner?.ducal_lineage_menu == src)
		owner.ducal_lineage_menu = null
	owner = null
	return ..()

/datum/ducal_lineage_menu/ui_state(mob/user)
	return GLOB.always_state

/datum/ducal_lineage_menu/ui_interact(mob/user, datum/tgui/ui)
	if(user != owner || SSticker.rulermob != owner)
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "DucalLineage", "Your Story and Lineage")
		if(!ui.open())
			qdel(ui)
			addtimer(CALLBACK(user, TYPE_PROC_REF(/mob, open_ducal_lineage)), 50)

/datum/ducal_lineage_menu/ui_close(mob/user)
	. = ..()
	var/reopen = !confirmed && !QDELETED(src) && user == owner && SSticker.rulermob == owner
	qdel(src)
	if(reopen)
		addtimer(CALLBACK(user, TYPE_PROC_REF(/mob, open_ducal_lineage)), 50)

/datum/ducal_lineage_menu/ui_data(mob/user)
	return list(
		"relationship" = relationship,
		"affections" = affections,
		"heirs" = heirs,
	)

/datum/ducal_lineage_menu/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(..())
		return TRUE
	if(usr != owner || SSticker.rulermob != owner)
		return TRUE

	switch(action)
		if("relationship")
			if(params["choice"] in GLOB.ducal_relationship_choices)
				relationship = params["choice"]
				return TRUE
		if("affections")
			var/choice = params["choice"]
			if((relationship == DUCAL_RELATIONSHIP_MARRIED || relationship == DUCAL_RELATIONSHIP_POLYGAMOUS) && (choice in GLOB.ducal_affection_choices))
				if(choice in affections)
					affections -= choice
				else
					affections += choice
				return TRUE
		if("heirs")
			if(params["choice"] in GLOB.ducal_heir_choices)
				heirs = params["choice"]
				return TRUE
		if("confirm")
			if(!apply_ducal_lineage(owner, relationship, affections, heirs))
				return TRUE
			confirmed = TRUE
			ui.close()
			return TRUE
	return FALSE

/proc/normalize_ducal_affection_selection(affections)
	if(islist(affections))
		var/list/selection = affections
		return selection.Copy()
	if(affections in GLOB.ducal_affection_choices)
		return list(affections)
	return list()

/proc/valid_ducal_affection_selection(affections)
	if(!islist(affections) || !length(affections))
		return FALSE
	for(var/choice in affections)
		if(!(choice in GLOB.ducal_affection_choices))
			return FALSE
	return TRUE

/proc/valid_ducal_lineage(relationship, affections, heirs)
	if(!(relationship in GLOB.ducal_relationship_choices) || !(heirs in GLOB.ducal_heir_choices))
		return FALSE
	if(relationship == DUCAL_RELATIONSHIP_MARRIED || relationship == DUCAL_RELATIONSHIP_POLYGAMOUS)
		return valid_ducal_affection_selection(affections)
	return TRUE

/proc/apply_ducal_lineage(mob/owner, relationship, affections, heirs)
	if(SSticker.rulermob != owner)
		return FALSE
	if(!valid_ducal_lineage(relationship, affections, heirs))
		to_chat(owner, span_warning("Your court choices are invalid. Please choose them again."))
		return FALSE
	var/datum/job/consort = SSjob.GetJob("Consort")
	var/datum/job/suitor = SSjob.GetJob("Suitor")
	if(!consort || !suitor)
		to_chat(owner, span_warning("The court positions could not be found. Please notify an administrator."))
		return FALSE
	if(!configure_ducal_court(consort, suitor, relationship, affections))
		to_chat(owner, span_warning("Your court choices are invalid. Please choose them again."))
		return FALSE
	GLOB.ducal_heir_relationship = heirs
	GLOB.ducal_lineage_ruler_mind = owner.mind
	GLOB.ducal_relationship_status = relationship
	GLOB.ducal_lineage_revision++
	for(var/mob/living/carbon/human/heir as anything in GLOB.human_list)
		if(heir.job == "Prince" && heir.mind?.assigned_role == "Prince")
			notify_ducal_heir(heir, heir)
			heir.offer_ducal_surname()
	to_chat(owner, span_notice("Your story and lineage have been recorded."))
	return TRUE

/proc/configure_ducal_court(datum/job/consort, datum/job/suitor, relationship, affections)
	if(!(relationship in GLOB.ducal_relationship_choices))
		return FALSE
	var/has_consort = relationship == DUCAL_RELATIONSHIP_MARRIED || relationship == DUCAL_RELATIONSHIP_POLYGAMOUS
	var/has_suitors = relationship == DUCAL_RELATIONSHIP_SINGLE || relationship == DUCAL_RELATIONSHIP_POLYGAMOUS
	if(has_consort && !valid_ducal_affection_selection(affections))
		return FALSE
	GLOB.ducal_consort_pronouns = list()
	if(has_consort)
		if(DUCAL_AFFECTION_MEN in affections)
			GLOB.ducal_consort_pronouns += HE_HIM
		if(DUCAL_AFFECTION_WOMEN in affections)
			GLOB.ducal_consort_pronouns += SHE_HER
		if(DUCAL_AFFECTION_NONBINARY in affections)
			GLOB.ducal_consort_pronouns += list(THEY_THEM, IT_ITS)
	consort.total_positions = has_consort ? (relationship == DUCAL_RELATIONSHIP_POLYGAMOUS ? 2 : 1) : 0
	consort.spawn_positions = consort.total_positions
	suitor.total_positions = has_suitors ? 2 : 0
	suitor.spawn_positions = suitor.total_positions
	return TRUE

/proc/ducal_consort_pronoun_allowed(pronouns)
	return pronouns in GLOB.ducal_consort_pronouns

/proc/close_ducal_court(datum/job/consort, datum/job/suitor)
	if(consort)
		consort.total_positions = 0
		consort.spawn_positions = 0
	if(suitor)
		suitor.total_positions = 0
		suitor.spawn_positions = 0

/proc/ducal_family_role(mob/living/carbon/human/person)
	if(!person.mind)
		return null
	if(GLOB.ducal_lineage_ruler_mind == person.mind)
		return "Ruler"
	if((GLOB.ducal_relationship_status == DUCAL_RELATIONSHIP_MARRIED || GLOB.ducal_relationship_status == DUCAL_RELATIONSHIP_POLYGAMOUS) && person.job == "Consort" && person.mind.assigned_role == "Consort")
		return "Consort"
	if(person.job == "Prince" && person.mind.assigned_role == "Prince")
		return "Heir"
	return null

// This handles the various different special examine text between royal family roles.
/proc/ducal_family_relationship(viewer_role, target_role, heirs, target_pronouns)
	var/list/terms
	if(viewer_role == "Heir" && target_role == "Heir")
		terms = (heirs == DUCAL_HEIR_RELATIONSHIP_COUSINS || heirs == DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS) ? list("cousin", "cousin", "cousin") : list("brother", "sister", "sibling")
	else if(viewer_role == "Heir" && (target_role == "Ruler" || target_role == "Consort"))
		switch(heirs)
			if(DUCAL_HEIR_RELATIONSHIP_CHILDREN)
				terms = list("father", "mother", "parent")
			if(DUCAL_HEIR_RELATIONSHIP_SIBLINGS)
				terms = target_role == "Ruler" ? list("brother", "sister", "sibling") : list("brother-in-law", "sister-in-law", "sibling-in-law")
			if(DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS)
				terms = target_role == "Ruler" ? list("uncle", "aunt", "parent's sibling") : list("uncle-in-law", "aunt-in-law", "parent's sibling-in-law")
			if(DUCAL_HEIR_RELATIONSHIP_COUSINS)
				terms = target_role == "Ruler" ? list("cousin", "cousin", "cousin") : list("cousin-in-law", "cousin-in-law", "cousin-in-law")
	else if(target_role == "Heir" && (viewer_role == "Ruler" || viewer_role == "Consort"))
		switch(heirs)
			if(DUCAL_HEIR_RELATIONSHIP_CHILDREN)
				terms = list("son", "daughter", "child")
			if(DUCAL_HEIR_RELATIONSHIP_SIBLINGS)
				terms = viewer_role == "Ruler" ? list("brother", "sister", "sibling") : list("brother-in-law", "sister-in-law", "sibling-in-law")
			if(DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS)
				terms = viewer_role == "Ruler" ? list("nephew", "niece", "sibling's child") : list("nephew-in-law", "niece-in-law", "sibling-in-law's child")
			if(DUCAL_HEIR_RELATIONSHIP_COUSINS)
				terms = viewer_role == "Ruler" ? list("cousin", "cousin", "cousin") : list("cousin-in-law", "cousin-in-law", "cousin-in-law")
	else if((viewer_role == "Ruler" && target_role == "Consort") || (viewer_role == "Consort" && (target_role == "Ruler" || target_role == "Consort")))
		terms = list("husband", "wife", "spouse")
	if(!terms)
		return null
	var/term_index = 3
	if(target_pronouns == HE_HIM)
		term_index = 1
	else if(target_pronouns == SHE_HER)
		term_index = 2
	return "My [terms[term_index]]."

//The message sent to prince/princess when a choice is made.
//Also visible from the latejoin menu.
/proc/get_ducal_heir_message(relationship)
	switch(relationship)
		if(DUCAL_HEIR_RELATIONSHIP_CHILDREN)
			return "Whether by birth or merely fostered into the royal family, you are counted among the Grand Duke's children, raised as their own and entrusted with the legacy of the crown."
		if(DUCAL_HEIR_RELATIONSHIP_SIBLINGS)
			return "You are the Grand Duke's sibling, kin to the reigning house and a member of the royal bloodline. The Grand Duke has yet to produce any children of their own, and in their passing, the crown will fall to you."
		if(DUCAL_HEIR_RELATIONSHIP_NIECES_NEPHEWS)
			return "You are the Grand Duke's niece/nephew, born to their late sibling. With no living siblings or children of their own, you are next in line to inherit the crown."
		if(DUCAL_HEIR_RELATIONSHIP_COUSINS)
			return "You are the Grand Duke's cousin, of distant relation to the royal bloodline. Through some remarkable stroke of fortune, you are the closest living claimant to the throne. In the Grand Duke's passing, the crown will fall to you."
	return null

/proc/get_ducal_heir_preview(relationship)
	return get_ducal_heir_message(relationship) || "The Grand Duke is away. Make your own story until they return."

/proc/notify_ducal_heir(mob/living/carbon/human/heir, mob/recipient)
	if(heir.job != "Prince" || heir.mind?.assigned_role != "Prince" || !heir.ducal_spawn_ready || !recipient?.client)
		return
	if(!GLOB.ducal_heir_relationship || !GLOB.ducal_lineage_ruler_mind)
		return
	if(heir.ducal_lineage_notified_revision == GLOB.ducal_lineage_revision)
		return
	var/message = get_ducal_heir_message(GLOB.ducal_heir_relationship)
	if(!message)
		return
	heir.ducal_lineage_notified_revision = GLOB.ducal_lineage_revision
	heir.mind?.store_memory(message)
	to_chat(recipient, span_notice(message))
