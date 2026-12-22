GLOBAL_LIST_EMPTY(ministry_bureaus)
GLOBAL_LIST_EMPTY(active_ministries)
GLOBAL_LIST_INIT(ministry_charters, list(
	"Guildmaster" = /datum/ministry/crafts,
	"Bishop" = /datum/ministry/faith,
	"Bathmaster" = /datum/ministry/vice,
	"Inquisitor" = /datum/ministry/orthodoxy,
	"Court Magician" = /datum/ministry/magic,
	"Head Physician" = /datum/ministry/health,
	"Innkeeper" = /datum/ministry/commons,
	"Merchant" = /datum/ministry/trade
))

/mob/living/carbon/human
	var/datum/ministry/ministry_active
	var/datum/ministry/ministry_pending
	var/datum/ministry/ministry_sponsor
	var/ministry_previous_type

/datum/ministry
	var/office_title = "Minister"
	var/list/keys = list()
	var/list/training_traits = list()
	var/list/training_spells = list()
	var/benefit_description = ""
	var/income_bonus = 20
	var/end_reason
	var/mob/living/carbon/human/minister
	var/mob/living/carbon/human/sponsor
	var/obj/item/clothing/ring/ministry/ring
	var/obj/item/clothing/ring/ministry/sponsor_ring
	var/active = FALSE

/datum/ministry/proc/add_package_items(list/items)
	return

/datum/ministry/New(mob/living/carbon/human/minister, mob/living/carbon/human/sponsor)
	..()
	src.minister = minister
	src.sponsor = sponsor
	minister.ministry_pending = src
	sponsor.ministry_sponsor = src
	RegisterSignal(minister, COMSIG_PARENT_QDELETING, PROC_REF(participant_gone))
	RegisterSignal(sponsor, COMSIG_PARENT_QDELETING, PROC_REF(participant_gone))

/datum/ministry/Destroy()
	if(minister)
		UnregisterSignal(minister, COMSIG_PARENT_QDELETING)
		if(minister.ministry_pending == src)
			minister.ministry_pending = null
		if(minister.ministry_active == src)
			minister.ministry_active = null
			var/datum/noble_estate/estate = SSeconomy.estates[minister]
			if(estate)
				estate.ministry_income -= income_bonus
			if(!QDELETED(minister))
				to_chat(minister, span_warning(end_reason || "My ministry has ended because its sponsor is gone."))
	if(sponsor)
		UnregisterSignal(sponsor, COMSIG_PARENT_QDELETING)
		if(sponsor.ministry_sponsor == src)
			sponsor.ministry_sponsor = null
		if(!QDELETED(sponsor))
			to_chat(sponsor, span_warning("The ministry's appointment has ended."))
	if(ring)
		ring.ministry = null
	if(sponsor_ring)
		sponsor_ring.ministry = null
	if(GLOB.active_ministries[type] == src)
		GLOB.active_ministries -= type
	minister = null
	sponsor = null
	ring = null
	sponsor_ring = null
	return ..()

/datum/ministry/proc/participant_gone(datum/source)
	SIGNAL_HANDLER
	qdel(src)

/proc/ministry_faith_eligible(mob/living/carbon/human/councillor, charter, notify = FALSE)
	if(charter == /datum/ministry/faith && !istype(councillor.patron, /datum/patron/divine))
		if(notify)
			to_chat(councillor, span_warning("I must follow the Ten to serve as Minister of the Faith."))
		return FALSE
	if(charter == /datum/ministry/orthodoxy && !istype(councillor.patron, /datum/patron/old_god))
		if(notify)
			to_chat(councillor, span_warning("I must follow Psydon to serve as Minister of Orthodoxy."))
		return FALSE
	return TRUE

/mob/living/carbon/human/proc/check_ministry_faith()
	var/datum/ministry/office = ministry_active
	if(!office)
		office = ministry_pending
	if(!office || ministry_faith_eligible(src, office.type))
		return
	office.end_reason = "My faith no longer qualifies me for this ministry."
	if(ministry_pending == office)
		to_chat(src, span_warning(office.end_reason))
	qdel(office)

/datum/ministry/proc/grant_training(mob/living/carbon/human/recipient)
	for(var/trait in training_traits)
		ADD_TRAIT(recipient, trait, "ministry_training")
	for(var/spell_type in training_spells)
		if(!recipient.mind.has_spell(spell_type))
			var/datum/spell = new spell_type
			recipient.mind.AddSpell(spell, recipient)

/datum/ministry/crafts
	office_title = "Minister of Crafts"
	keys = list(/obj/item/roguekey/crafterguild)
	training_traits = list(TRAIT_SQUIRE_REPAIR)
	benefit_description = "equipment repair training"

/datum/ministry/crafts/add_package_items(list/items)
	items += new /obj/item/ingot/iron()
	items += new /obj/item/ingot/steel()
	if(prob(30))
		switch(rand(1, 5))
			if(1)
				items += new /obj/item/clothing/ring/silver()
			if(2)
				items += new /obj/item/clothing/ring/gold()
			if(3)
				items += new /obj/item/ingot/blacksteel()
			if(4)
				items += new /obj/item/ingot/silver()
			if(5)
				items += new /obj/item/ingot/gold()

/datum/ministry/faith
	office_title = "Minister of Faith"
	keys = list(/obj/item/roguekey/church)
	benefit_description = "minor miracles of my patron"

/datum/ministry/faith/grant_training(mob/living/carbon/human/recipient)
	..()
	if(recipient.devotion)
		recipient.devotion.try_add_spells(silent = TRUE)
		return
	var/datum/devotion/faith = new(recipient, recipient.patron)
	faith.grant_miracles(recipient, cleric_tier = CLERIC_T0, passive_gain = CLERIC_REGEN_DEVOTEE, devotion_limit = CLERIC_REQ_1 - 10)

/datum/ministry/vice
	office_title = "Minister of Vice"
	keys = list(/obj/item/roguekey/bathworker)
	training_traits = list(TRAIT_GOOD_MASSEUR)
	training_spells = list(/obj/effect/proc_holder/spell/invoked/massage)
	benefit_description = "expert massage training"

/datum/ministry/vice/add_package_items(list/items)
	items += new /obj/item/clothing/mask/cigarette/rollie/nicotine()
	items += new /obj/item/clothing/mask/cigarette/rollie/mentha()
	items += new /obj/item/clothing/mask/cigarette/rollie/apple()
	if(prob(30))
		switch(rand(1, 5))
			if(1)
				items += new /obj/item/reagent_containers/powder/ozium()
			if(2)
				items += new /obj/item/reagent_containers/powder/moondust()
			if(3)
				items += new /obj/item/reagent_containers/powder/spice()
			if(4)
				items += new /obj/item/reagent_containers/powder/herozium()
			if(5)
				items += new /obj/item/reagent_containers/powder/starsugar()

/datum/ministry/orthodoxy
	office_title = "Minister of Orthodoxy"
	keys = list(/obj/item/roguekey/inquisitionmanor)
	training_traits = list(TRAIT_STEELHEARTED)
	benefit_description = "steelhearted resolve"

/datum/ministry/magic
	office_title = "Minister of Magick"
	keys = list(/obj/item/roguekey/university)
	training_spells = list(/datum/action/cooldown/spell/touch/prestidigitation)
	benefit_description = "minor arcyne abilities"

/datum/ministry/magic/grant_training(mob/living/carbon/human/recipient)
	..()
	if(!LAZYLEN(recipient.mind.mage_aspect_config))
		recipient.mind.setup_mage_aspects(list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 0), grant_attunement = FALSE)
	recipient.mind.mage_aspect_config["utilities"] += 3
	recipient.mind.check_learnspell()

/datum/ministry/health
	office_title = "Minister of Health"
	keys = list(/obj/item/roguekey/apothecary)
	training_traits = list(TRAIT_CICERONE)
	benefit_description = "the ability to identify reagents"

/datum/ministry/health/add_package_items(list/items)
	items += new /obj/item/alch/calendula()
	items += new /obj/item/alch/rosa/azure()
	items += new /obj/item/alch/rosa()
	if(prob(30))
		switch(rand(1, 3))
			if(1)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/healthpot()
			if(2)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/manapot()
			if(3)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/antidote()

/datum/ministry/commons
	office_title = "Minister of Commons"
	keys = list(/obj/item/roguekey/tavern)
	training_traits = list(TRAIT_EMPATH)
	benefit_description = "cooking skills and a newfound sense of empathy"

/datum/ministry/commons/add_package_items(list/items)
	items += new /obj/item/reagent_containers/food/snacks/rogue/crabcake()
	items += new /obj/item/reagent_containers/food/snacks/rogue/handpie/meat()
	items += new /obj/item/reagent_containers/food/snacks/rogue/handpie/apple()
	if(prob(30))
		switch(rand(1, 3))
			if(1)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/redwine()
			if(2)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/whitewine()
			if(3)
				items += new /obj/item/reagent_containers/glass/bottle/rogue/elfred()

/datum/ministry/commons/grant_training(mob/living/carbon/human/recipient)
	..()
	recipient.adjust_skillrank_up_to(/datum/skill/craft/cooking, SKILL_LEVEL_JOURNEYMAN, silent = TRUE)

/datum/ministry/trade
	office_title = "Minister of Commerce"
	keys = list(/obj/item/roguekey/shop)
	training_spells = list(/obj/effect/proc_holder/spell/invoked/appraise/secular)
	income_bonus = 40
	benefit_description = "secular appraisal"

/obj/structure/roguemachine/ministry_bureau
	name = "ministerial bureau"
	desc = "An esoteric machine for recording and officiating ministerial appointments. A councillor with a sponsor may claim an office here. Ten zenarii can be inserted to replace a pair of signet rings."
	icon_state = "ministry"
	icon = 'icons/roguetown/misc/machines.dmi'
	density = TRUE
	layer = BELOW_OBJ_LAYER
	attacked_sound = "woodimpact"

/obj/structure/roguemachine/ministry_bureau/Initialize(mapload)
	. = ..()
	GLOB.ministry_bureaus += src

/obj/structure/roguemachine/ministry_bureau/Destroy()
	GLOB.ministry_bureaus -= src
	return ..()

/obj/structure/roguemachine/ministry_bureau/examine(mob/user)
	. = ..()
	for(var/charter in GLOB.active_ministries)
		var/datum/ministry/office = GLOB.active_ministries[charter]
		. += span_notice("[office.office_title]: [office.minister.real_name], sponsored by [office.sponsor.real_name].")

/obj/structure/roguemachine/ministry_bureau/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("A councillor can petition a nearby eligible sponsor to serve in one of the ministry offices.")
	. += span_info("Each office can have only one occupant. The councillor and sponsor receive paired ministerial signets that allow private correspondence.")
	. += span_info("Claim the office here after sponsorship to receive the ministry benefits and additional daily estate income.")
	. += span_info("The councillor can insert ten zenarii to print a replacement pair of signets. Printing a new pair invalidates the previous pair.")
	. += span_info("If the sponsor leaves the realm, the relationship is ended - and the councilor may only petition for the same ministry office whenever a new sponsor arrives.")

/obj/structure/roguemachine/ministry_bureau/attack_hand(mob/living/carbon/human/user)
	. = ..()
	if(. || !istype(user))
		return
	var/datum/ministry/office = user.ministry_pending
	if(user.mind?.assigned_role != /datum/job/roguetown/councillor::title || !office)
		to_chat(user, span_warning("A councillor must obtain a sponsor before claiming an office."))
		return
	if(!can_appoint(user, office))
		return
	to_chat(user, span_notice("I begin recording the appointment."))
	if(!do_after(user, 10 SECONDS, target = src))
		return
	if(!can_appoint(user, office))
		return
	appoint(user, office)

/obj/structure/roguemachine/ministry_bureau/proc/can_appoint(mob/living/carbon/human/user, datum/ministry/office)
	if(QDELETED(office) || user.ministry_pending != office || user.ministry_active || QDELETED(office.sponsor) || office.sponsor.ministry_sponsor != office)
		to_chat(user, span_warning("The appointment is no longer valid."))
		return FALSE
	if(user.mind?.assigned_role != /datum/job/roguetown/councillor::title || GLOB.ministry_charters[office.sponsor.mind?.assigned_role] != office.type)
		to_chat(user, span_warning("The participants no longer hold the required positions."))
		qdel(office)
		return FALSE
	if(!ministry_faith_eligible(user, office.type, TRUE))
		qdel(office)
		return FALSE
	if(user.stat == DEAD)
		to_chat(user, span_warning("I cannot take office while dead."))
		return FALSE
	if(office.sponsor.stat == DEAD)
		to_chat(user, span_warning("My sponsor must be alive for the appointment."))
		return FALSE
	if(GLOB.active_ministries[office.type])
		to_chat(user, span_warning("That office is already occupied."))
		qdel(office)
		return FALSE
	if(!SSeconomy.estates[user])
		to_chat(user, span_warning("The bureau cannot find my estate account."))
		return FALSE
	if(QDELETED(SSroguemachine.hermailermaster))
		to_chat(user, span_warning("The HERMES is unavailable; the appointment must wait."))
		return FALSE
	return TRUE

/obj/structure/roguemachine/ministry_bureau/proc/appoint(mob/living/carbon/human/user, datum/ministry/office)
	if(!send_regalia(office, TRUE))
		to_chat(user, span_warning("The sponsor's package could not be mailed."))
		return FALSE
	var/datum/noble_estate/estate = SSeconomy.estates[user]
	estate.ministry_income += office.income_bonus
	office.active = TRUE
	GLOB.active_ministries[office.type] = office
	user.ministry_pending = null
	user.ministry_active = office
	if(!user.ministry_previous_type)
		for(var/key_type in office.keys)
			new key_type(get_turf(src))
		office.grant_training(user)
		to_chat(user, span_notice("My appointment grants me [office.benefit_description]."))
	user.ministry_previous_type = office.type
	user.put_in_hands(office.ring)
	to_chat(user, span_notice("I am appointed [office.office_title]. My sponsor's package has been mailed."))
	to_chat(office.sponsor, span_notice("[user.real_name] has been appointed [office.office_title]."))
	return TRUE

/obj/structure/roguemachine/ministry_bureau/proc/send_regalia(datum/ministry/office, include_payment)
	var/obj/item/clothing/ring/ministry/new_ring = new(get_turf(src))
	var/obj/item/storage/belt/rogue/pouch/ministry/package = new(get_turf(src))
	var/obj/item/clothing/ring/ministry/sponsor/new_sponsor_ring = new(get_turf(src))
	var/list/package_contents = list(new_sponsor_ring)
	if(include_payment)
		package_contents += new /obj/item/roguecoin/gold(get_turf(src), 10)
		var/obj/item/paper/ministry_appointment/letter = new(get_turf(src))
		letter.write_appointment(office)
		package_contents += letter
	for(var/obj/item/item as anything in package_contents)
		if(!SEND_SIGNAL(package, COMSIG_TRY_STORAGE_INSERT, item, null, TRUE))
			QDEL_LIST(package_contents)
			qdel(package)
			qdel(new_ring)
			return FALSE
	if(!deliver_mail(package, office.sponsor.real_name, office.office_title, "ministerial bureau"))
		qdel(package)
		qdel(new_ring)
		return FALSE
	if(office.ring)
		office.ring.ministry = null
	if(office.sponsor_ring)
		office.sponsor_ring.ministry = null
	office.ring = new_ring
	office.sponsor_ring = new_sponsor_ring
	new_ring.ministry = office
	new_sponsor_ring.ministry = office
	return TRUE

/obj/item/storage/belt/rogue/pouch/ministry
	name = "ministerial pouch"
	desc = "A small drawstring pouch issued with a ministerial appointment."

/obj/item/paper/ministry_appointment
	name = "letters of appointment"

/obj/item/paper/ministry_appointment/proc/write_appointment(datum/ministry/office)
	var/minister_name = html_encode(office.minister.real_name)
	var/office_name = html_encode(office.office_title)
	info = "I, [minister_name], hereby pledge my patronage and service as the [office_name].<br><br>\
		In this capacity, I shall serve as the establishment's appointed voice amongst the royal court, bringing its interests, petitions, and grievances before the Duchy and advocating on its behalf amongst the noble houses of the realm. I shall endeavour to secure the goodwill and patronage of the nobility and lend my name and standing towards the advancement of our mutual interests.<br><br>\
		In accepting this office, I pledge to represent the establishment faithfully, to act in good faith towards its proprietor, and to see that its interests are afforded due consideration within the halls of power.<br><br>\
		Issued under my hand and seal,<br><br><i>[minister_name]</i><br>[office_name]<br>Councillor of Azure Peak"
	updateinfolinks()
	update_icon()

/obj/structure/roguemachine/ministry_bureau/attackby(obj/item/item, mob/living/carbon/human/user, params)
	if(!istype(user) || !istype(item, /obj/item/roguecoin/gold) || !user.ministry_active)
		return ..()
	var/obj/item/roguecoin/gold/coins = item
	var/datum/ministry/office = user.ministry_active
	if(coins.quantity < 10)
		to_chat(user, span_warning("Reissuing the signet costs ten zenarii."))
		return
	if(QDELETED(SSroguemachine.hermailermaster))
		to_chat(user, span_warning("The HERMES is unavailable."))
		return
	if(!do_after(user, 5 SECONDS, target = src))
		return
	if(QDELETED(office) || user.ministry_active != office || QDELETED(coins) || coins.quantity < 10 || recursive_loc_check(coins, /mob) != user || QDELETED(office.sponsor))
		to_chat(user, span_warning("The replacement could not be issued."))
		return
	if(!send_regalia(office, FALSE))
		to_chat(user, span_warning("The replacement signet could not be mailed."))
		return
	if(coins.quantity == 10)
		qdel(coins)
	else
		coins.set_quantity(coins.quantity - 10)
	SStreasury.mint(SStreasury.discretionary_fund, 100, "Ministry Recasting")
	user.put_in_hands(office.ring)
	to_chat(user, span_notice("The bureau issues a new signet and mails its match."))

/obj/effect/proc_holder/spell/self/petition_ministry
	name = "Petition Ministry"
	desc = "Ask a nearby town leader to sponsor a ministerial office."
	overlay_state = "recruit_titlegrant"
	antimagic_allowed = TRUE
	recharge_time = 100

/obj/effect/proc_holder/spell/self/petition_ministry/cast(list/targets, mob/user = usr)
	. = ..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/councillor = user
	if(councillor.ministry_active || councillor.ministry_pending)
		to_chat(user, span_warning("I already have an office or a pending appointment."))
		return
	if(!length(GLOB.ministry_bureaus))
		to_chat(user, span_warning("There is no ministerial bureau available."))
		return
	var/list/choices = list()
	for(var/mob/living/carbon/human/head in (get_hearers_in_view(3, user) - user))
		var/charter = GLOB.ministry_charters[head.mind?.assigned_role]
		if(!charter || head.stat == DEAD || head.ministry_sponsor || GLOB.active_ministries[charter])
			continue
		if(councillor.ministry_previous_type && councillor.ministry_previous_type != charter)
			continue
		choices[head] = head
	if(!length(choices))
		to_chat(user, span_warning("There is no eligible sponsor nearby."))
		if(councillor.ministry_previous_type)
			var/datum/ministry/previous_office_type = councillor.ministry_previous_type
			var/office_title = initial(previous_office_type.office_title)
			var/job_title
			for(var/title in GLOB.ministry_charters)
				if(GLOB.ministry_charters[title] == previous_office_type)
					job_title = title
					break
			to_chat(user, span_notice("I may only re-assume [office_title]."))
			var/datum/ministry/office = GLOB.active_ministries[previous_office_type]
			if(office)
				to_chat(user, span_warning("[office_title] is already held by [office.minister.real_name]."))
			else
				var/mob/living/carbon/human/nearby_sponsor
				for(var/mob/living/carbon/human/head in get_hearers_in_view(3, user))
					if(head != user && head.mind?.assigned_role == job_title)
						nearby_sponsor = head
						break
				if(nearby_sponsor?.stat == DEAD)
					to_chat(user, span_warning("[job_title] is dead."))
				else if(nearby_sponsor?.ministry_sponsor)
					to_chat(user, span_warning("The nearby [job_title] has already pledged sponsorship."))
				else
					to_chat(user, span_notice("There must be an eligible [job_title] within speaking distance."))
		else
			to_chat(user, span_notice("There must be an eligible town leader within speaking distance."))
		return
	var/prompt = "Whose sponsorship will I seek?"
	if(councillor.ministry_previous_type)
		var/datum/ministry/previous_office_type = councillor.ministry_previous_type
		prompt = "Whose sponsorship will I seek to re-assume the position of [initial(previous_office_type.office_title)]?"
	var/mob/living/carbon/human/head = input(user, prompt, name) as null|anything in choices
	if(!head)
		return
	INVOKE_ASYNC(src, PROC_REF(propose), councillor, head)

/obj/effect/proc_holder/spell/self/petition_ministry/proc/propose(mob/living/carbon/human/councillor, mob/living/carbon/human/head)
	if(QDELETED(councillor) || QDELETED(head) || !(head in get_hearers_in_view(3, councillor)))
		return
	var/charter = GLOB.ministry_charters[head.mind?.assigned_role]
	if(!charter)
		return
	if(!ministry_faith_eligible(councillor, charter, TRUE))
		return
	var/datum/ministry/office_type = charter
	var/answer = tgui_alert(head, "[councillor.real_name] asks for your sponsorship in becoming [initial(office_type.office_title)]. You will each receive additional funding and paired signet rings.", "Ministerial Petition", list("Refuse", "Accept"))
	if(answer != "Accept")
		to_chat(councillor, span_warning("[head.real_name] declines the petition."))
		return
	if(QDELETED(councillor) || QDELETED(head) || councillor.stat == DEAD || head.stat == DEAD || councillor.mind?.assigned_role != /datum/job/roguetown/councillor::title || !(head in get_hearers_in_view(3, councillor)) || councillor.ministry_active || councillor.ministry_pending || head.ministry_sponsor || GLOB.active_ministries[charter] || GLOB.ministry_charters[head.mind?.assigned_role] != charter || !length(GLOB.ministry_bureaus) || (councillor.ministry_previous_type && councillor.ministry_previous_type != charter))
		to_chat(head, span_warning("The appointment can no longer be made."))
		return
	if(!ministry_faith_eligible(councillor, charter, TRUE))
		to_chat(head, span_warning("The councillor no longer meets the office's faith requirement."))
		to_chat(councillor, span_warning("You no longer meet the office's faith requirement."))
		return
	new charter(councillor, head)
	to_chat(councillor, span_notice("[head.real_name] agrees. Visit the ministerial bureau to take office."))
	to_chat(head, span_notice("The bureau will mail your package once the appointment is recorded."))

/obj/item/clothing/ring/ministry
	name = "ministerial signet"
	desc = "A signet paired with another ministerial ring. Right click it to speak through the pair."
	icon_state = "signet"
	sellprice = 50
	static_price = TRUE
	var/datum/ministry/ministry
	var/last_ministry_message = 0

/obj/item/clothing/ring/ministry/sponsor
	name = "sponsor's ministerial signet"

/obj/item/clothing/ring/ministry/Destroy()
	if(ministry?.ring == src)
		ministry.ring = null
	if(ministry?.sponsor_ring == src)
		ministry.sponsor_ring = null
	ministry = null
	return ..()

/obj/item/clothing/ring/ministry/attack_self(mob/user)
	attack_right(user)

/obj/item/clothing/ring/ministry/attack_right(mob/user)
	speak_through_ministry(user, src, ministry)

/obj/item/clothing/ring/ministry/proc/relay_ministry_message(message, datum/language/language)
	playsound(src, 'sound/misc/scom.ogg', 80, FALSE, -1)
	send_speech(message, 1, src, , list("green"), message_language = language)

/proc/speak_through_ministry(mob/user, obj/item/clothing/ring/ministry/source, datum/ministry/office)
	if(!can_speak_through_ministry(user, source, office))
		return
	var/message = input(user, "What do I say?", "Ministerial correspondence") as null|text
	message = reject_bad_text(message, MAX_MESSAGE_LEN)
	if(!message || !can_speak_through_ministry(user, source, office))
		return
	var/mob/living/living_user = user
	if(!living_user.can_speak(message))
		to_chat(user, span_warning("I cannot speak through the correspondence."))
		return
	var/obj/item/clothing/ring/ministry/target = source == office.ring ? office.sponsor_ring : office.ring
	source.last_ministry_message = world.time + 10 SECONDS
	living_user.whisper(message, ignore_spam = TRUE)
	target.relay_ministry_message(message, living_user.get_default_language())

/proc/can_speak_through_ministry(mob/user, obj/item/clothing/ring/ministry/source, datum/ministry/office)
	if(!isliving(user) || QDELETED(source) || QDELETED(office) || !office.active || source.ministry != office || user.restrained() || user.incapacitated() || recursive_loc_check(source, /mob) != user)
		to_chat(user, span_warning("I cannot use the correspondence now."))
		return FALSE
	var/obj/item/clothing/ring/ministry/target
	if(source == office.ring && user == office.minister)
		target = office.sponsor_ring
	else if(source == office.sponsor_ring && user == office.sponsor)
		target = office.ring
	else
		to_chat(user, span_warning("This signet was not made for me."))
		return FALSE
	if(world.time < source.last_ministry_message || QDELETED(target) || !recursive_loc_check(target, /mob))
		to_chat(user, span_warning("The other half cannot be reached yet."))
		return FALSE
	return TRUE
