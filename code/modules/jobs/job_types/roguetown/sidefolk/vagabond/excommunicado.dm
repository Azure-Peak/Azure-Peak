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

		head = /obj/item/clothing/head/roguetown/roguehood

		pants = /obj/item/clothing/under/roguetown/tights/vagrant
		if(prob(50))
			pants = /obj/item/clothing/under/roguetown/tights/vagrant/l
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/priest //more distinctly 'faithful' look, their robes were taken away though.
		H.cmode_music = 'sound/music/cmode/church/combat_acolyte.ogg' // our cleric pre_equip handles cmode music this is our fallback
		neck = apply_cleric_pre_equip(H) //needed to cast + adjusts cmode music

	if(prob(33))
		cloak = /obj/item/clothing/cloak/half/brown
		gloves = /obj/item/clothing/gloves/roguetown/fingerless

	r_hand = /obj/item/rogueweapon/woodstaff

	if (H.mind)
		var/datum/devotion/C = new /datum/devotion(H, H.patron)
		C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MINOR)
		GLOB.excommunicated_players += H.real_name // HERETIC, SHAME!
		if (H.patron && !H.has_flaw(/datum/charflaw/wanted)) // wanted vagabonds do not get that you are EXCOMMUNICADO'd leeway, you know what you signed up. Fuck you.
			ADD_TRAIT(H, TRAIT_EXCOMMUNICATED, TRAIT_GENERIC)
			if (istype(H.patron, /datum/patron/divine))
				//no debuffs, look into the bishop's job file and those debuffs from there. It wouldn't be playable 1:1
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
