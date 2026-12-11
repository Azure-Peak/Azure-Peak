/datum/virtue/utility/drover
	name = "Drover"
	desc = "I am experienced with herding animals, and have brought a small herd of livestock to my side."
	ui_fa_icon = "cow"
	custom_text = "Provides an ability to call a small herd of the chosen livestock to your side once, while outdoors. One female and one male, or three females and one male for chickens and cabbits."
	added_traits = list(TRAIT_HOMESTEAD_EXPERT, TRAIT_HERDSMAN)
	added_skills = list(list(/datum/skill/labor/butchering, SKILL_LEVEL_JOURNEYMAN, SKILL_LEVEL_JOURNEYMAN))
	added_stashed_items = list("Halter" = /obj/item/halter, "Branding Iron" = /obj/item/branding_iron)

GLOBAL_LIST_INIT(drover_herds, list(
	"Goats" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/goat = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/goatmale = 1,
	),
	"Swine" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/swine = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/swine/hog = 1,
	),
	"Cattle (Azurian Pied)" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull = 1,
	),
	"Cattle (Aavnic Red)" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/cow/red = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/bull/red = 1,
	),
	"Chickens" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster = 1,
	),
	"Cabbits" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame = 3,
		/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male = 1,
	),
	"Beespiders" = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame = 1,
		/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male = 1,
	),
))

/datum/virtue/utility/drover/apply_to_human(mob/living/carbon/human/recipient)
	if(!recipient.HasSpell(/obj/effect/proc_holder/spell/self/call_drover_herd))
		recipient.AddSpell(new /obj/effect/proc_holder/spell/self/call_drover_herd)

/obj/effect/proc_holder/spell/self/call_drover_herd
	name = "Call Herd"
	desc = "Call the small herd I drove here to my side."
	school = "transmutation"
	overlay_state = "book1"
	chargedrain = 0
	chargetime = 0
	var/choosing = FALSE

/obj/effect/proc_holder/spell/self/call_drover_herd/proc/can_call(mob/living/user)
	var/area/place = get_area(user)
	if(place?.outdoors)
		return TRUE
	to_chat(user, span_warning("I need to be outside to call my beasts."))
	return FALSE

/obj/effect/proc_holder/spell/self/call_drover_herd/cast(list/targets, mob/living/carbon/human/user = usr)
	. = ..()
	if(choosing || !can_call(user))
		revert_cast()
		return FALSE
	choosing = TRUE
	var/choice = tgui_input_list(user, "What beasts did I bring with me?", "Drover", GLOB.drover_herds)
	choosing = FALSE
	if(!choice || QDELETED(src) || QDELETED(user) || !can_call(user))
		revert_cast()
		return FALSE
	spawn_herd(user, GLOB.drover_herds[choice], get_turf(user))
	user.visible_message(span_info("[user] whistles sharply, and a small herd trots up from afar."), span_notice("I whistle, and my small herd comes to me."))
	playsound(user, 'sound/magic/saddleborn-call.ogg', 150, FALSE, 5)
	QDEL_IN(src, 0)
	return TRUE
