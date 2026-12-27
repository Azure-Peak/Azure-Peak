/datum/advclass/vagabond_runner
	name = "Rumbled Runner"
	tutorial = "Ferrying messages in the dark is a dangerous profession at the best of times. You're lucky to have made it out of your last predicament alive, but all you have now is some rags and your trusty feet."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/vagabond/runner
	category_tags = list(CTAG_VAGABOND)
	subclass_stats = list(
		STATKEY_WIL = 4,
		STATKEY_SPD = 2,
		STATKEY_INT = -2,
		STATKEY_PER = -2,
		STATKEY_STR = -1
	)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
	)

/datum/outfit/job/roguetown/vagabond/runner/pre_equip(mob/living/carbon/human/H)
	..()
	//inheret the other stuff

	if(prob(10))
		r_hand = /obj/item/rogue/instrument/flute

	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_DESTITUTE, H)
