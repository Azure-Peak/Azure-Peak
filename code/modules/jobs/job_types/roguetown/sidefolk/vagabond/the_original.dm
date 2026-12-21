/datum/advclass/vagabond_original
	name = "The Vagabond"
	tutorial = "Fate's twists and turns lead many towards a wanderer's life. Find your fortunes in the shadows or in the pockets of another."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/vagabond/original
	category_tags = list(CTAG_VAGABOND)
	subclass_stats = list(
		STATKEY_CON = -1,
		STATKEY_WIL = -1
	)
	subclass_skills = list(
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	extra_context = "FOR and INT are randomised."

/datum/outfit/job/roguetown/vagabond/original/pre_equip(mob/living/carbon/human/H)
	..()
	//inheret the other stuff

	if(prob(10))
		r_hand = /obj/item/rogue/instrument/flute

	if (H.mind)
		H.STALUC = rand(5, 15)
		H.change_stat(STATKEY_INT, round(rand(-4,4)))

	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_DESTITUTE, H)
