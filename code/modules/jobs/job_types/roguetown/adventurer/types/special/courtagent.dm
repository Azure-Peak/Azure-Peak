/datum/job/roguetown/adventurer/courtagent
	title = "Court Agent"
	flag = COURTAGENT
	display_order = JDO_COURTAGENT


	total_positions = 2
	spawn_positions = 2
	round_contrib_points = 2
	tutorial = "Whether acquired by merit, shrewd negotiation or fulfilled bounties, you have found yourself under the underhanded employ of the Hand. Fulfill desires and whims of the court that they would rather not be publicly known. Your position is anything but secure, and any mistake can leave you disowned and charged like the petty criminal are. Garrison and Court members know who you are."
	min_pq = 5
	job_reopens_slots_on_death = FALSE
	always_show_on_latechoices = TRUE
	show_in_credits = TRUE
	advclass_cat_rolls = list(CTAG_COURTAGENT = 20)
	vice_restrictions = list(/datum/charflaw/wanted)
	obfuscated_job = TRUE
	townie_contract_gate_exempt = TRUE
	class_setup_examine = FALSE
	has_subprefs = TRUE
	subpref_types = list(
		/datum/job_subpref/choice/subclass,
		/datum/job_subpref/text/codename,
		/datum/job_subpref/text/hand_file_notes,
	)

/datum/job_subpref/text/codename
	key = "codename"
	label = "Codename"
	note = "You can define a codename and the contents of the Hand's file on you here. Keep codenames sensible, please.\nIn addition to what you write here, the Hand's file will contain your name, descriptors, species, and subclass."

/datum/job_subpref/text/hand_file_notes
	key = "hand_file_notes_raw"
	label = "Hand Notes"
	note = {"The Hand file is an IC document, but should be used like OOC notes to provide RP hooks specific to the Hand. Some suggestions:
- How you ended up in the Hand's employ/what leverage they have over you. Are you a criminal serving an unorthodox sentence? A debtor? An old friend?
- Your specialties, strengths, weaknesses; what kind of work you, OOC, want to do. Keep in mind they can already see your class.
- Anything else the Hand would know about you, but nobody else. Do you have a habit of encoding your communiques with a pre-established method? Do you have a shared past? Be reasonable, as always."}
	footnote = "You can use backslash (\\) to escape special characters.\n# text : Defines a header.\n|text| : Centers the text.\n**text** : Makes the text bold.\n*text* : Makes the text italic.\n^text^ : Increases the size of the text.\n((text)) : Decreases the size of the text.\n* item : An unordered list item.\n--- : Adds a horizontal rule.\n-=FFFFFFtext=- : Adds a specific colour to text."
	max_length = MAX_TGUI_INPUT
	multiline = TRUE
	encode = FALSE

/datum/job_subpref/text/hand_file_notes/get_preview(list/roleprefs)
	return roleprefs["hand_file_notes"]

/datum/job_subpref/text/hand_file_notes/set_value(datum/job/job, list/roleprefs, list/params, mob/user)
	. = ..()
	if(!.)
		return
	var/raw_notes = roleprefs[key]
	roleprefs["hand_file_notes"] = raw_notes ? parsemarkdown(html_encode(raw_notes), user) : null

//Hooking in here does not mess with their equipment procs
/datum/job/roguetown/adventurer/courtagent/after_spawn(mob/living/L, mob/M, latejoin = TRUE)
	if(L)
		if(ishuman(L))
			var/mob/living/carbon/human/H = L
			GLOB.court_agents[H.real_name] = H
			if(H.mind)
				H.mind.special_role = "Court Agent" //For obfuscating them in the Actors list: _job.dm L:216
				add_verb(H, /datum/job/roguetown/adventurer/courtagent/proc/remember_employer)
				var/list/agent_prefs = H.mind.job_subprefs[title]
				if(!agent_prefs)
					agent_prefs = list("codename" = null, "hand_file_notes" = null, "hand_file_notes_raw" = null)
					H.mind.job_subprefs[title] = agent_prefs
			addtimer(CALLBACK(H, TYPE_PROC_REF(/mob/living/carbon/human, know_employer)), 1 MINUTES) // give roundstart a bit to settle
			addtimer(CALLBACK(src, PROC_REF(give_zadcage), H), 1 MINUTES) // this needs to happen after equipment ideally
			..()

/datum/job/roguetown/adventurer/courtagent/proc/give_zadcage(mob/living/carbon/human/H)
	if(QDELETED(H) || !H.is_court_agent())
		return
	var/datum/component/storage/bag
	var/obj/item/zadcage/cagent/cage = new /obj/item/zadcage/cagent(H.drop_location())
	if(GLOB.hand_zadcote)
		var/obj/item/roguemachine/zadcote/hand/handcote = GLOB.hand_zadcote
		for(var/datum/zadlink/link in handcote.slots)
			if(link.cage_ref && link.cage_ref.resolve() == src)
				link.display_name = H.real_name
				break
	if(H.backr && H.backr.GetComponent(/datum/component/storage))
		bag = H.backr.GetComponent(/datum/component/storage)
		if(!bag.handle_item_insertion(cage, TRUE))
			bag = null
	if(!bag && H.backl && H.backl.GetComponent(/datum/component/storage)) // some classes have bag on the left
		bag = H.backl.GetComponent(/datum/component/storage)
		if(!bag.handle_item_insertion(cage, TRUE))
			bag = null
	if(!bag) // ...if all else fails, just throw it in their hands or drop it
		H.put_in_hands(cage)
	to_chat(H, span_notice("I feel the reassuring weight of my zadcage[bag?" in my bag":""]. It is my lifeline; it risks exposing me. I must keep it safe and hidden."))
	var/list/prefs = H.mind?.job_subprefs?[title]
	if(!prefs || prefs["hand_file_notes"] || !H.client)
		return
	to_chat(H, span_notice("Set your class preferences for Court Agent to disable this popup!"))
	var/raw_notes = tgui_input_text(H, "What does your file say?", "THY DEEDS ARE KNOWN", multiline = TRUE, encode = FALSE)
	prefs["hand_file_notes_raw"] = raw_notes
	prefs["hand_file_notes"] = parsemarkdown(html_encode(raw_notes), H)
	prefs["codename"] = tgui_input_text(H, "Do you have a codename?", "CODENAME", null, MAX_NAME_LEN)

/mob/living/carbon/human/proc/is_court_agent()
	for(var/agent_name in GLOB.court_agents)
		if(GLOB.court_agents[agent_name] == src)
			return TRUE
	return FALSE

/mob/living/carbon/human/proc/know_employer()
	if(!is_court_agent())
		return
	if(!GLOB.court_spymaster.len)
		to_chat(src, span_boldnotice("I currently have no spymaster."))
	else
		to_chat(src, span_boldnotice("My spymaster is:"))
		for(var/name in GLOB.court_spymaster)
			to_chat(src, span_greentext(name))
			var/mob/living/carbon/human/hand = GLOB.court_spymaster[name]
			if(hand && istype(hand) && hand.mind)
				hand.mind.i_know_person(src)
				src.mind.i_know_person(hand)

/datum/job/roguetown/adventurer/courtagent/proc/remember_employer()
	set name = "Remember Spymaster"
	set category = "RoleUnique.Subterfuge"

	if(!ishuman(usr))
		return
	var/mob/living/carbon/human/H = usr
	H.know_employer()
	return
