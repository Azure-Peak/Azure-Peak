/datum/job/roguetown/jester
	title = "Jester"
	flag = JESTER
	department_flag = COURTIERS
	faction = "Station"
	total_positions = 1
	spawn_positions = 1

	forbidden_races = list(RACES_DESPISED)

	tutorial = "The Grenzelhofts were known for their Jesters, wisemen with a tongue just as sharp as their wit. \
		You command a position of a fool, envious of the position your superiors have upon you. \
		Your cheap tricks and illusions of intelligence will only work for so long, \
		and someday you'll find yourself at the end of something sharper than you."

	allowed_ages = ALL_AGES_LIST
	outfit = /datum/outfit/job/roguetown/jester
	job_traits = list(TRAIT_ZJUMP, TRAIT_LEAPER, TRAIT_NUTCRACKER, TRAIT_TEMPO)
	display_order = JDO_JESTER
	give_bank_account = TRUE
	min_pq = -4 //silly jesters are funny so low PQ requirement
	max_pq = null
	round_contrib_points = 2
	has_subprefs = FALSE // only one subclass
	advclass_cat_rolls = list(CTAG_JESTER = 2)
	job_subclasses = list(
		/datum/advclass/jester
	)

/datum/job/roguetown/jester/get_preview_data()
	. = ..()
	.["obscured"] = "Come one, come all, where Psydon Lies!\nLet Xylix roll the dice,\nunto our untimely demise!\nAhahaha!"

/datum/advclass/jester
	name = "Jester"
	tutorial = "The Grenzelhofts were known for their Jesters, wisemen with a tongue just as sharp as their wit. \
		You command a position of a fool, envious of the position your superiors have upon you. \
		Your cheap tricks and illusions of intelligence will only work for so long, \
		and someday you'll find yourself at the end of something sharper than you."
	outfit = /datum/outfit/job/roguetown/jester/basic
	category_tags = list(CTAG_JESTER)

/datum/outfit/job/roguetown/jester/basic/pre_equip(mob/living/carbon/human/H)
	..()
	shoes = /obj/item/clothing/shoes/roguetown/jester
	saiga_shoes = /obj/item/clothing/shoes/roguetown/horseshoes/gold
	pants = /obj/item/clothing/under/roguetown/tights
	armor = /obj/item/clothing/suit/roguetown/shirt/jester
	belt = /obj/item/storage/belt/rogue/leather
	beltr = /obj/item/storage/keyring/jester
	beltl = /obj/item/storage/belt/rogue/pouch
	head = /obj/item/clothing/head/roguetown/jester
	neck = /obj/item/clothing/neck/roguetown/coif
	H.adjust_skillrank(/datum/skill/combat/knives, SKILL_LEVEL_JOURNEYMAN, TRUE)
	H.adjust_skillrank(/datum/skill/misc/reading, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank(/datum/skill/misc/sneaking, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, SKILL_LEVEL_EXPERT, TRUE)
	H.adjust_skillrank(/datum/skill/misc/music, rand(SKILL_LEVEL_EXPERT, SKILL_LEVEL_LEGENDARY), TRUE)
	H.adjust_skillrank(/datum/skill/misc/lockpicking, SKILL_LEVEL_APPRENTICE, TRUE)
	H.adjust_skillrank(/datum/skill/craft/cooking, rand(SKILL_LEVEL_NOVICE, SKILL_LEVEL_JOURNEYMAN), TRUE)
	var/datum/inspiration/I = new /datum/inspiration(H)
	I.grant_inspiration(H, bard_tier = BARD_T2)
	H.STASTR = rand(1, 21)
	H.STAWIL = rand(1, 21)
	H.STACON = rand(1, 21)
	H.STAINT = rand(1, 21)
	H.STAPER = rand(1, 21)
	H.STALUC = rand(1, 21)
	H.cmode_music = 'sound/music/combat_jester.ogg'
	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/vicious_mockery)
		// Mime vs Jester.
		// As a mute jester you cannot cast Tell Joke/Tragedy, so why even have them?
		if(HAS_TRAIT(H, TRAIT_PERMAMUTE)) // I considered adding a check for Xylix patron but in the off chance there's a mute non-xylix jester I don't want to fuck them over.
			H.mind.AddSpell(new /obj/effect/proc_holder/spell/aoe_turf/conjure/mime_wall)
			H.mind.AddSpell(new /obj/effect/proc_holder/spell/aoe_turf/conjure/mime_chair)
		else
			H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/telljoke)
			H.mind.AddSpell(new /obj/effect/proc_holder/spell/self/telltragedy)
	add_verb(H, /mob/living/carbon/human/proc/ventriloquate)
	add_verb(H, /mob/living/carbon/human/proc/ear_trick)
	add_verb(H, /mob/living/carbon/human/proc/jester_flip)
	if(!istype(H.getorganslot(ORGAN_SLOT_TONGUE), /obj/item/organ/tongue/wild_tongue))
		H.internal_organs_slot[ORGAN_SLOT_TONGUE] = new /obj/item/organ/tongue/wild_tongue
	if(prob(50))
		ADD_TRAIT(H, TRAIT_EMPATH, TRAIT_GENERIC) // Jester :3
	else
		ADD_TRAIT(H, TRAIT_STEELHEARTED, TRAIT_GENERIC) // Joker >:(
	if(should_wear_masc_clothes(H))
		H.dna.species.soundpack_m = GLOB.voice_packs[/datum/voicepack/male/jester] // Very funny
	if(H.mind)
		SStreasury.grant_savings(ECONOMIC_LETSGOGAMBLING, H)

