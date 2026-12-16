/datum/advclass/vagabond_excommunicated
	name = "Excommunicated"
	tutorial = "The Church has found you bereft of mercy, and you walk the lands of Azuria with nothing but the tattered shreds of the faith you cling to."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/vagabond/excommunicated
	category_tags = list(CTAG_VAGABOND)
	subclass_stats = list(
		STATKEY_PER = 2,
		STATKEY_CON = -1,
		STATKEY_WIL = -1
	)
	subclass_skills = list(
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "Contains randomized skills and stats."

/datum/outfit/job/roguetown/vagabond/excommunicated/pre_equip(mob/living/carbon/human/H)
	..()
	if(should_wear_femme_clothes(H))
		armor = /obj/item/clothing/suit/roguetown/shirt/rags
	else if(should_wear_masc_clothes(H))
		pants = /obj/item/clothing/under/roguetown/tights/vagrant
		if(prob(50))
			pants = /obj/item/clothing/under/roguetown/tights/vagrant/l
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant
		if(prob(50))
			shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant/l

	if(prob(33))
		cloak = /obj/item/clothing/cloak/half/brown
		gloves = /obj/item/clothing/gloves/roguetown/fingerless

	r_hand = /obj/item/rogueweapon/woodstaff

	if (H.mind)
		var/datum/devotion/C = new /datum/devotion(H, H.patron)
		C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MINOR)
		GLOB.excommunicated_players += H.real_name // HERETIC, SHAME!
		if (H.patron && !HAS_TRAIT(src, TRAIT_OUTLAW)) // wanted vagabonds do not get that you are EXCOMMUNICADO'd leeway, you know what you signed up for even if its with the duchy/inquisition.
			ADD_TRAIT(H, TRAIT_EXCOMMUNICATED, TRAIT_GENERIC)
			if (istype(H.patron, /datum/patron/divine))
				//no debuffs, look into the bishop's file and at how abserdly severe those are, that will answer this for you.
				to_chat(H, span_warning("Your divine light has been severed. Gods turn their backs to you."))
		H.adjust_skillrank(/datum/skill/magic/holy, rand(1,4), TRUE)
		H.adjust_skillrank(/datum/skill/craft/cooking, rand(1,4), TRUE)
		H.STAWIL = rand(8, 20) //Many fall in the face of chaos, but not this one, not today.
		H.STACON = rand(5, 10)
		if(istype (H.patron, /datum/patron/inhumen/zizo))
			if(H.mind)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_order)
				H.mind.AddSpell(new /datum/action/cooldown/spell/minion_mark)
		if(istype(H.patron, /datum/patron/divine/necra))
			if(H.mind)
				ADD_TRAIT(H, TRAIT_LESSER_RITUALIST, JOB_TRAIT)
				l_hand = /obj/item/ritechalk // don't eat it, ser
