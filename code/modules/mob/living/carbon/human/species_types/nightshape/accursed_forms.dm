/mob/living/carbon/human/species/wildshape/volf/accursed

/mob/living/carbon/human/species/wildshape/volf/accursed/gain_inherent_skills()
	. = ..()
	if(mind)
		adjust_skillrank(/datum/skill/misc/hunting, SKILL_LEVEL_EXPERT, TRUE)
		AddSpell(new /obj/effect/proc_holder/spell/self/howl/call_of_the_moon)

/mob/living/carbon/human/species/wildshape/direvolf/accursed

/mob/living/carbon/human/species/wildshape/direvolf/accursed/gain_inherent_skills()
	. = ..()
	if(mind)
		AddSpell(new /obj/effect/proc_holder/spell/self/howl/call_of_the_moon)

/mob/living/carbon/human/species/wildshape/fox/accursed

/mob/living/carbon/human/species/wildshape/fox/accursed/gain_inherent_skills()
	. = ..()
	if(mind)
		adjust_skillrank(/datum/skill/misc/hunting, SKILL_LEVEL_JOURNEYMAN, TRUE)
		AddSpell(new /obj/effect/proc_holder/spell/targeted/woundlick)

/mob/living/carbon/human/species/wildshape/saiga/accursed

/mob/living/carbon/human/species/wildshape/saiga/accursed/gain_inherent_skills()
	. = ..()
	if(mind)
		real_name = "saiga"
