/**
	* # Outfit datums
	*
	* This is a clean system of applying outfits to mobs, if you need to equip someone in a uniform
	* this is the way to do it cleanly and properly.
	*
	* You can also specify an outfit datum on a job to have it auto equipped to the mob on join
	*
	* /mob/living/carbon/human/proc/equipOutfit(outfit) is the mob level proc to equip an outfit
	* and you pass it the relevant datum outfit
	*
	* outfits can also be saved as json blobs downloadable by a client and then can be uploaded
	* by that user to recreate the outfit, this is used by admins to allow for custom event outfits
	* that can be restored at a later date
	*/
/datum/outfit
	///Name of the outfit (shows up in the equip admin verb)
	var/name = "Naked"

	/// Type path of item to go in uniform slot
	var/uniform = null

	/// Type path of item to go in suit slot
	var/suit = null

	/// Type path of item to go in back slot
	var/back = null

	/// Type path of item to go in belt slot
	var/belt = null

	/// Type path of item to go in gloves slot
	var/gloves = null

	/// Type path of item to go in shoes slot
	var/shoes = null

	/// Type path of item that goes in the shoes slot if the mob is a saiga taur
	var/saiga_shoes = null

	/// Type path of item to go in head slot
	var/head = null

	/// Type path of item to go in mask slot
	var/mask = null

	/// Type path of item to go in neck slot
	var/neck = null

	/// Type path of item to go in ears slot
	var/ears = null

	/// Type path of item to go in the glasses slot
	var/glasses = null

	/// Type path of item to go in the idcard slot
	var/id = null

	/// Type path of item to go in the idcard slot
	var/wrists = null

	/// Type path of item for left pocket slot
	var/l_pocket = null

	/// Type path of item for right pocket slot
	var/r_pocket = null

	var/beltr = null

	var/beltl = null

	var/backr = null

	var/backl = null

	var/cloak = null

	var/shirt = null

	var/armsleeves = null

	var/mouth = null

	var/pants = null

	var/armor = null

	var/underwear_bottom = null

	var/underwear_top = null

	var/undershirt = null

	var/earrings = null

	var/legwear_socks = null

	/**
		* Type path of item to go in suit storage slot
		*
		* (make sure it's valid for that suit)
		*/
	var/suit_store = null

	///Type path of item to go in the right hand
	var/r_hand = null

	//Type path of item to go in left hand
	var/l_hand = null

	/// Should the toggle helmet proc be called on the helmet during equip
	var/toggle_helmet = TRUE

	///ID of the slot containing a gas tank
	var/internals_slot = null

	/**
		* list of items that should go in the backpack of the user
		*
		* Format of this list should be: list(path=count,otherpath=count)
		*/
	var/list/backpack_contents = null

	///Items to go in the armour decor slot.
	var/list/chest_decor = null

	///Items to go in the head armour's decor slot.
	var/list/head_decor = null

	/// Internals box. Will be inserted at the start of backpack_contents
	var/box

	/**
		* Any implants the mob should start implanted with
		*
		* Format of this list is (typepath, typepath, typepath)
		*/
	var/list/implants = null

	/// Any clothing accessory item
	var/accessory = null

	/// Set to FALSE if your outfit requires runtime parameters
	var/can_be_admin_equipped = TRUE

	/**
		* extra types for chameleon outfit changes, mostly guns
		*
		* Format of this list is (typepath, typepath, typepath)
		*
		* These are all added and returns in the list for get_chamelon_diguise_info proc
		*/
	var/list/chameleon_extras

	var/preload = TRUE

	var/datum/advclass/advclass
	var/list/class_choices
	var/list/class_answers
	var/list/given_class_answers
	var/datum/wanted_bounty/wanted_bounty
	var/name_role

/**
	* Called at the start of the equip proc
	*
	* Override to change the value of the slots depending on client prefs, species and
	* other such sources of change
	*
	* Extra Arguments
	* * visualsOnly true if this is only for display (in the character setup screen)
	*
	* If visualsOnly is true, you can omit any work that doesn't visually appear on the character sprite
	*/
/datum/outfit/proc/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	//to be overridden for customization depending on client prefs,species etc
	return

/**
	* Called after the equip proc has finished
	*
	* All items are on the mob at this point, use this proc to toggle internals
	* fiddle with id bindings and accesses etc
	*
	* Extra Arguments
	* * visualsOnly true if this is only for display (in the character setup screen)
	*
	* If visualsOnly is true, you can omit any work that doesn't visually appear on the character sprite
	*/
/datum/outfit/proc/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	//to be overridden for toggling internals, id binding, access etc
	return

/datum/outfit/proc/get_class_choices()
	if(advclass)
		return advclass.subclass_choices
	for(var/i in 1 to length(class_choices))
		var/choice_type = class_choices[i]
		if(ispath(choice_type))
			class_choices[i] = new choice_type()
	return class_choices

/// Asks the advclass's choices plus any extra questions in one modal, applies the choices and returns all answers.
/datum/outfit/proc/ask_class_choices(mob/living/carbon/human/H, list/extra_questions, list/extra_defaults, list/extra_validators, list/extra_descriptions, list/extra_option_descriptions)
	var/list/choices = list()
	var/list/given_choices = list()
	for(var/datum/class_choice/choice as anything in get_class_choices())
		if(!choice.given_met(given_class_answers))
			continue
		if(choice.name in given_class_answers)
			given_choices += choice
			continue
		var/list/options = choice.get_options(H)
		if(length(options))
			choices[choice] = options
	var/list/questions = list()
	var/list/requires = list()
	var/list/defaults = extra_defaults ? extra_defaults.Copy() : list()
	var/list/validators = extra_validators ? extra_validators.Copy() : list()
	var/list/descriptions = list()
	var/list/option_descriptions = list()
	if(name_role)
		questions["Name"] = MAX_NAME_LEN
		if(!defaults["Name"])
			defaults["Name"] = H.real_name
		validators["Name"] = CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(chosen_name_change_error), H.real_name)
		descriptions["Name"] = "What should your [name_role] name be?"
	for(var/question in extra_questions)
		questions[question] = extra_questions[question]
	for(var/datum/class_choice/choice as anything in choices)
		questions[choice.name] = choices[choice]
		if(choice.requires)
			var/list/needed = choice.requires - given_class_answers
			if(length(needed))
				requires[choice.name] = needed
		if(choice.desc)
			descriptions[choice.name] = choice.desc
		var/list/option_descs = choice.get_option_descriptions()
		if(length(option_descs))
			option_descriptions[choice.name] = option_descs
	for(var/question in extra_descriptions)
		descriptions[question] = extra_descriptions[question]
	for(var/question in extra_option_descriptions)
		option_descriptions[question] = extra_option_descriptions[question]
	wanted_bounty?.add_questions(questions, requires, descriptions, option_descriptions)
	var/list/answers
	if(length(questions))
		answers = tgui_input_choices(H, length(choices) ? "Choose your equipment." : null, advclass?.name || name, questions, requires, defaults, validators, descriptions, option_descriptions)
	class_answers = given_class_answers ? given_class_answers.Copy() : list()
	if(answers)
		for(var/question in answers)
			class_answers[question] = answers[question]
	else
		for(var/datum/class_choice/choice as anything in choices)
			if(choice.requires_met(class_answers))
				class_answers[choice.name] = choices[choice][1]
	for(var/datum/class_choice/choice as anything in get_class_choices())
		if(((choice in choices) || (choice in given_choices)) && (choice.name in class_answers))
			choice.apply(H, src, class_answers[choice.name])
	if(name_role && answers)
		H.apply_chosen_name(UNLINT(html_decode(answers["Name"])), name_role)
	wanted_bounty?.apply(H, class_answers)
	return class_answers

/**
	* Equips all defined types and paths to the mob passed in
	*
	* Extra Arguments
	* * visualsOnly true if this is only for display (in the character setup screen)
	*
	* If visualsOnly is true, you can omit any work that doesn't visually appear on the character sprite
	*/
/datum/outfit/proc/equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	// Move Forlorne owners first so anything dropped while equipping lands where they end up
	if(!visualsOnly)
		var/datum/charflaw/forlorne/forlorne_vice = H.get_flaw(/datum/charflaw/forlorne)
		forlorne_vice?.send_away(H)
	pre_equip(H, visualsOnly)
	if(!visualsOnly && (length(get_class_choices()) || wanted_bounty || name_role) && isnull(class_answers))
		ask_class_choices(H)

	//Start with uniform,suit,backpack for additional slots
	if(uniform)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(pants, H), SLOT_PANTS, TRUE)
	if(suit)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(suit, H), SLOT_ARMOR, TRUE)
	if(back)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(back, H), SLOT_BACK, TRUE)
	if(belt)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(belt, H), SLOT_BELT, TRUE)
	if(gloves)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(gloves, H), SLOT_GLOVES, TRUE)
	if(saiga_shoes)
		var/obj/item/bodypart/taur/taur = H.get_taur_tail()
		if(istype(taur, /obj/item/bodypart/taur/horse))
			H.equip_to_slot_or_del(SSwardrobe.provide_type(saiga_shoes, H), SLOT_SHOES, TRUE)
	if(shoes)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(shoes, H), SLOT_SHOES, TRUE)
	if(head)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(head, H), SLOT_HEAD, TRUE)
	if(mask)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(mask, H), SLOT_WEAR_MASK, TRUE)
	if(neck)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(neck, H), SLOT_NECK, TRUE)
	if(ears)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(ears, H), SLOT_WEAR_MASK, TRUE)
	if(glasses)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(glasses, H), SLOT_GLASSES, TRUE)
	if(id)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(id, H), SLOT_RING, TRUE)
	if(wrists)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(wrists, H), SLOT_WRISTS, TRUE)
	if(suit_store)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(suit_store, H), SLOT_S_STORE, TRUE)
	if(cloak)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(cloak, H), SLOT_CLOAK, TRUE)
	if(beltl)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(beltl, H), SLOT_BELT_L, TRUE)
	if(beltr)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(beltr, H), SLOT_BELT_R, TRUE)
	if(backr)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(backr, H), SLOT_BACK_R, TRUE)
	if(backl)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(backl, H), SLOT_BACK_L, TRUE)
	if(mouth)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(mouth, H), SLOT_MOUTH, TRUE)
	if(underwear_bottom)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(underwear_bottom, H), SLOT_UNDERWEAR_BOTTOM, TRUE)
	if(underwear_top)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(underwear_top, H), SLOT_UNDERWEAR_TOP, TRUE)
	if(undershirt)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(undershirt, H), SLOT_UNDERSHIRT, TRUE)
	if(earrings)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(earrings, H), SLOT_EARRINGS, TRUE)
	if(legwear_socks)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(legwear_socks, H), SLOT_SOCKS, TRUE)
	if(pants)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(pants, H), SLOT_PANTS, TRUE)
	if(armor)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(armor, H), SLOT_ARMOR, TRUE)
	if(shirt)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(shirt, H), SLOT_SHIRT, TRUE)
	if(armsleeves)
		H.equip_to_slot_or_del(SSwardrobe.provide_type(armsleeves, H), SLOT_ARMSLEEVES, TRUE)
	if(accessory)
		var/obj/item/clothing/under/U = H.wear_pants
		if(U)
			U.attach_accessory(SSwardrobe.provide_type(accessory, H))
		else
			WARNING("Unable to equip accessory [accessory] in outfit [name]. No uniform present!")
	decorate(H, H.wear_armor, chest_decor, visualsOnly)
	decorate(H, H.head, head_decor, visualsOnly)

	if(!visualsOnly)
		// gives a 50/50 chance for hands to be swapped
		if(prob(50))
			if(l_hand)
				H.put_in_l_hand(SSwardrobe.provide_type(l_hand, get_turf(H)), TRUE)
			if(r_hand)
				H.put_in_r_hand(SSwardrobe.provide_type(r_hand, get_turf(H)), TRUE)
		else
			if(l_hand)
				H.put_in_r_hand(SSwardrobe.provide_type(l_hand, get_turf(H)), TRUE)
			if(r_hand)
				H.put_in_l_hand(SSwardrobe.provide_type(r_hand, get_turf(H)), TRUE)

	if(!visualsOnly) // Items in pockets or backpack don't show up on mob's icon.
		if(l_pocket)
			H.equip_to_slot_or_del(SSwardrobe.provide_type(l_pocket, H), SLOT_L_STORE, TRUE)
		if(r_pocket)
			H.equip_to_slot_or_del(SSwardrobe.provide_type(r_pocket, H), SLOT_R_STORE, TRUE)

//		if(box)
//			if(!backpack_contents)
//				backpack_contents = list()
//			backpack_contents.Insert(1, box)
//			backpack_contents[box] = 1

		if(backpack_contents && !visualsOnly)
			for(var/path in backpack_contents)
				var/number = backpack_contents[path]
				if(!isnum(number))//Default to 1
					number = 1
				for(var/i in 1 to number)
					var/obj/item/new_item = SSwardrobe.provide_type(path, H)
					var/obj/item/item = H.get_item_by_slot(SLOT_BACK_L)
					if(!item)
						item = H.get_item_by_slot(SLOT_BACK_R)
					if(!item || !SEND_SIGNAL(item, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))
						item = H.get_item_by_slot(SLOT_BACK_R)
						if(!item || !SEND_SIGNAL(item, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))
							item = H.get_item_by_slot(SLOT_BELT)
							if(!item || !SEND_SIGNAL(item, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))
								item = H.get_item_by_slot(SLOT_CLOAK)
								if(!item || !SEND_SIGNAL(item, COMSIG_TRY_STORAGE_INSERT, new_item, null, TRUE, TRUE))
									addtimer(CALLBACK(src, PROC_REF(move_storage), new_item, H), 3 SECONDS)

	if(class_answers)
		for(var/datum/class_choice/choice as anything in get_class_choices())
			if(choice.name in class_answers)
				choice.post_equip(H, class_answers[choice.name])
	post_equip(H, visualsOnly)

	if(istype(H.patron))
		H.patron.post_equip(H)

	if(!visualsOnly)
		apply_fingerprints(H)

	if(!visualsOnly && H.client)
		// Refreshes spell that are granted during pre equip so that they reflects availability correctly.
		H.update_mob_action_buttons(ALL, TRUE)
		addtimer(CALLBACK(H, TYPE_PROC_REF(/mob, update_mob_action_buttons), ALL, TRUE), 1 SECONDS)

	H.update_body()
	return TRUE

/datum/outfit/proc/move_storage(obj/item/new_item, atom/dest)
	var/turf/T = get_turf(dest)
	if(!new_item || !T || QDELETED(new_item))
		return FALSE
	new_item.forceMove(T)
	return TRUE

/datum/outfit/proc/decorate(mob/living/carbon/human/H, obj/item/worn, list/paths, visualsOnly)
	for(var/path in paths)
		var/obj/item/decor = SSwardrobe.provide_type(path, H)
		if(worn && SEND_SIGNAL(worn, COMSIG_TRY_STORAGE_CAN_INSERT, decor, null, TRUE) && SEND_SIGNAL(worn, COMSIG_TRY_STORAGE_INSERT, decor, null, TRUE))
			continue
		if(visualsOnly)
			qdel(decor)
			continue
		addtimer(CALLBACK(src, PROC_REF(move_storage), decor, H), 3 SECONDS)

/client/proc/test_spawn_outfits()
	for(var/path in subtypesof(/datum/outfit/job/roguetown))
		var/mob/living/carbon/human/new_human = new(mob.loc)
		var/datum/outfit/new_outfit = new path()
		new_outfit.equip(new_human)
/**
	* Apply a fingerprint from the passed in human to all items in the outfit
	*
	* Used for forensics setup when the mob is first equipped at roundstart
	* essentially calls add_fingerprint to every defined item on the human
	*
	*/
/datum/outfit/proc/apply_fingerprints(mob/living/carbon/human/H)
	if(!istype(H))
		return
	if(H.back)
		H.back.add_fingerprint(H,1)	//The 1 sets a flag to ignore gloves
		for(var/obj/item/I in H.back.contents)
			I.add_fingerprint(H,1)
	if(H.wear_ring)
		H.wear_ring.add_fingerprint(H,1)
	if(H.wear_pants)
		H.wear_pants.add_fingerprint(H,1)
	if(H.wear_armor)
		H.wear_armor.add_fingerprint(H,1)
	if(H.wear_mask)
		H.wear_mask.add_fingerprint(H,1)
	if(H.wear_neck)
		H.wear_neck.add_fingerprint(H,1)
	if(H.head)
		H.head.add_fingerprint(H,1)
	if(H.shoes)
		H.shoes.add_fingerprint(H,1)
	if(H.gloves)
		H.gloves.add_fingerprint(H,1)
	if(H.ears)
		H.ears.add_fingerprint(H,1)
	if(H.glasses)
		H.glasses.add_fingerprint(H,1)
	if(H.belt)
		H.belt.add_fingerprint(H,1)
		for(var/obj/item/I in H.belt.contents)
			I.add_fingerprint(H,1)
	if(H.s_store)
		H.s_store.add_fingerprint(H,1)
	if(H.l_store)
		H.l_store.add_fingerprint(H,1)
	if(H.r_store)
		H.r_store.add_fingerprint(H,1)
	for(var/obj/item/I in H.held_items)
		I.add_fingerprint(H,1)
	return 1

/// Return a list of all the types that are required to disguise as this outfit type
/datum/outfit/proc/get_chameleon_disguise_info()
	var/list/types = list(uniform, suit, back, belt, gloves, shoes, head, mask, neck, ears, glasses, id, l_pocket, r_pocket, suit_store, r_hand, l_hand, underwear_bottom, underwear_top, undershirt, earrings, legwear_socks)
	types += chameleon_extras
	listclearnulls(types)
	return types

/// Return a json list of this outfit
/datum/outfit/proc/get_json_data()
	. = list()
	.["outfit_type"] = type
	.["name"] = name
	.["uniform"] = uniform
	.["suit"] = suit
	.["toggle_helmet"] = toggle_helmet
	.["back"] = back
	.["belt"] = belt
	.["gloves"] = gloves
	.["shoes"] = shoes
	.["head"] = head
	.["mask"] = mask
	.["neck"] = neck
	.["ears"] = ears
	.["glasses"] = glasses
	.["id"] = id
	.["l_pocket"] = l_pocket
	.["r_pocket"] = r_pocket
	.["suit_store"] = suit_store
	.["r_hand"] = r_hand
	.["l_hand"] = l_hand
	.["internals_slot"] = internals_slot
	.["backpack_contents"] = backpack_contents
	.["box"] = box
	.["implants"] = implants
	.["accessory"] = accessory

/// Prompt the passed in mob client to download this outfit as a json blob
/datum/outfit/proc/save_to_file(mob/admin)
	var/stored_data = get_json_data()
	var/json = json_encode(stored_data)
	//Kinda annoying but as far as i can tell you need to make actual file.
	var/f = file("data/TempOutfitUpload")
	fdel(f)
	WRITE_FILE(f,json)
	admin << ftp(f,"[name].json")

/// Create an outfit datum from a list of json data
/datum/outfit/proc/load_from(list/outfit_data)
	//This could probably use more strict validation
	name = outfit_data["name"]
	uniform = text2path(outfit_data["uniform"])
	suit = text2path(outfit_data["suit"])
	toggle_helmet = outfit_data["toggle_helmet"]
	back = text2path(outfit_data["back"])
	belt = text2path(outfit_data["belt"])
	gloves = text2path(outfit_data["gloves"])
	shoes = text2path(outfit_data["shoes"])
	head = text2path(outfit_data["head"])
	mask = text2path(outfit_data["mask"])
	neck = text2path(outfit_data["neck"])
	ears = text2path(outfit_data["ears"])
	glasses = text2path(outfit_data["glasses"])
	id = text2path(outfit_data["id"])
	l_pocket = text2path(outfit_data["l_pocket"])
	r_pocket = text2path(outfit_data["r_pocket"])
	suit_store = text2path(outfit_data["suit_store"])
	r_hand = text2path(outfit_data["r_hand"])
	l_hand = text2path(outfit_data["l_hand"])
	internals_slot = outfit_data["internals_slot"]
	var/list/backpack = outfit_data["backpack_contents"]
	backpack_contents = list()
	for(var/item in backpack)
		var/itype = text2path(item)
		if(itype)
			backpack_contents[itype] = backpack[item]
	box = text2path(outfit_data["box"])
	var/list/impl = outfit_data["implants"]
	implants = list()
	for(var/I in impl)
		var/imptype = text2path(I)
		if(imptype)
			implants += imptype
	accessory = text2path(outfit_data["accessory"])
	return TRUE


/// Return a list of types to pregenerate for later equipping
/// This should not be things that do unique stuff in Initialize() based off their location, since we'll be storing them for a while
/datum/outfit/proc/get_types_to_preload()
	var/list/preload = list()
	preload += uniform
	preload += suit
	preload += back
	preload += belt
	preload += gloves
	preload += shoes
	preload += saiga_shoes
	preload += head
	preload += mask
	preload += neck
	preload += ears
	preload += glasses
	preload += id
	preload += wrists
	preload += l_pocket
	preload += r_pocket
	preload += beltr
	preload += beltl
	preload += backr
	preload += backl
	preload += cloak
	preload += shirt
	preload += mouth
	preload += pants
	preload += armor
	preload += suit_store
	preload += r_hand
	preload += l_hand
	preload += accessory

	if(backpack_contents)
		for(var/type_to_load in backpack_contents)
			var/num_to_load = backpack_contents[type_to_load]
			if(!isnum(num_to_load))
				num_to_load = 1
			for(var/i in 1 to num_to_load)
				preload += type_to_load
	preload += chest_decor
	preload += head_decor

	return preload

/datum/outfit/proc/change_origin(mob/living/carbon/human/H, new_origin = /datum/virtue/none, wording = "Custom")
	var/client/player = H?.client
	if(player?.prefs)
		var/origin_memory = player.prefs.virtue_origin
		player.prefs.virtue_origin = new new_origin
		H.dna.species.skin_tone_wording = wording
		player.prefs.virtue_origin.job_origin = TRUE
		player.prefs.virtue_origin.last_origin = origin_memory
		apply_virtue(H, player.prefs.virtue_origin, VIRTUE_SOURCE_JOB)
		if(length(player.prefs.virtue_origin.added_languages))
			for(var/L in player.prefs.virtue_origin.added_languages)
				H.grant_language(L)
		if(length(player.prefs.virtue_origin.last_origin.added_languages))
			for(var/L in player.prefs.virtue_origin.last_origin.added_languages)
				if(L != player.prefs.extra_language)
					H.remove_language(L)
		if(player.prefs.extra_language != "None")
			H.grant_language(player.prefs.extra_language)
