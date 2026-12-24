/datum/advclass/wretch/maestro
	name = "Maestro"
	tutorial = "You were renowned all over Psydonia for your song and merriment until you seduced the wrong dragon or made too many jokes at a noble's expense. Whatever happened, you now play melancholic or manic songs for the dregs of society. Lyve your best lyfe and lyve to tell the tale."
	allowed_sexes = list(MALE, FEMALE)

	outfit				= /datum/outfit/job/roguetown/wretch/maestro
	age_mod				= /datum/class_age_mod/wretch/maestro
	cmode_music			= 'sound/music/cmode/antag/combat_cutpurse.ogg'
	class_select_category = CLASS_CAT_ROGUE
	category_tags		= list(CTAG_WRETCH)
	traits_applied		= list(TRAIT_DODGEEXPERT, TRAIT_GOODLOVER, TRAIT_INSPIRING_MUSICIAN)
	extra_context		= "Allegro: All Maestros restore 75 Energy on every Crescendo.<br>\
							Busker gains Empath, Deceiving Meekness, and Light Step, with Expert Sneaking, Lockpicking, Climbing, and Knives (Parrying Knife).<br>\
							Cacophonist gains a bonus rhythm pick (3 total) and song slot (5 total), with Expert Swords and Whips & Flails (Alloy-tipped whip & Arming Sword).<br>\
							Boomwhacker gains Expert Pugilist, with Expert Unarmed and Wrestling (Knuckle dusters & Katar).<br>\
							Chanter gains T1 miracles (slow Devotion regen) and +1 Speed, with Journeyman Holy skill and a choice of Dagger or Sabre (Journeyman Swords).<br>\
							Cipher gains two Minor Arcane aspects, eight Utility points, Arcyne Ward, Bolstering Note, Arcyne Forge, Conjure Instrument, and +1 Speed, with a choice of Dagger or Sabre (Journeyman Swords)."
	subclass_stats = list(
		STATKEY_INT = 1,
		STATKEY_WIL = 2,
		STATKEY_SPD = 1,
	)
	subclass_skills = list(
		/datum/skill/misc/music		= SKILL_LEVEL_MASTER,
		/datum/skill/misc/sneaking	= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/athletics	= SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing	= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading		= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives	= SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming	= SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/traps		= SKILL_LEVEL_APPRENTICE,
	)
	subclass_stashed_items = list(
		"Sewing Kit" = /obj/item/repair_kit,
		"Stashed Funds" = /obj/item/roguecoin/silver/pile/wretchpile,
	)
	subclass_choices = list(
		/datum/class_choice/maestro_instrument,
		/datum/class_choice/maestro_genre,
		/datum/class_choice/maestro_weapon,
	)

/datum/outfit/job/roguetown/wretch/maestro/pre_equip(mob/living/carbon/human/H)
	..()

	head	= /obj/item/clothing/head/roguetown/bardhat
	armor	= /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	cloak	= /obj/item/clothing/cloak/thief_cloak/yoruku
	shirt	= /obj/item/clothing/suit/roguetown/armor/gambeson
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants	= /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes	= /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	gloves = /obj/item/clothing/gloves/roguetown/fingerless
	belt	= /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/iron
	beltr	= /obj/item/rogueweapon/huntingknife/idagger/steel
	backl	= /obj/item/storage/backpack/rogue/satchel
	mask	= /obj/item/clothing/mask/rogue/duelmask
	neck	= /obj/item/clothing/neck/roguetown/coif/heavypadding
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/lantern/prelit					= 1,
		/obj/item/rogueweapon/scabbard/sheath							= 1,
		/obj/item/reagent_containers/glass/bottle/alchemical/healthpot	= 1,
		/obj/item/reagent_containers/glass/bottle/rogue/manapot			= 1,
	)

	var/datum/inspiration/I = new /datum/inspiration(H)
	I.grant_inspiration(H, bard_tier = BARD_T2)
	I.allegro_enabled = TRUE

	if(H.mind)
		H.mind.AddSpell(new /datum/action/cooldown/spell/projectile/vicious_mockery)
		H.set_blindness(0)
		wanted_bounty = new /datum/wanted_bounty/wretch(H)

/datum/class_choice/maestro_instrument
	name = "Instrument"
	slot = "backr"
	options = list(
		"Harp" = /obj/item/rogue/instrument/harp,
		"Lute" = /obj/item/rogue/instrument/lute,
		"Accordion" = /obj/item/rogue/instrument/accord,
		"Guitar" = /obj/item/rogue/instrument/guitar,
		"Hurdy-Gurdy" = /obj/item/rogue/instrument/hurdygurdy,
		"Viola" = /obj/item/rogue/instrument/viola,
		"Vocal Talisman" = /obj/item/rogue/instrument/vocals,
		"Psyaltery" = /obj/item/rogue/instrument/psyaltery,
		"Flute" = /obj/item/rogue/instrument/flute,
		"Drums" = /obj/item/rogue/instrument/drum,
		"Shamisen" = /obj/item/rogue/instrument/shamisen,
	)

/datum/class_choice/maestro_genre
	name = "Genre"
	options = list(
		"Busker" = list(
			"traits" = list(TRAIT_EMPATH, TRAIT_LIGHT_STEP),
			"skills" = list(
				/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
				/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
				/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying,
		),
		"Cacophonist" = list(
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/whip/triumph,
			"l_hand" = /obj/item/rogueweapon/sword,
			"beltl" = /obj/item/rogueweapon/scabbard/sword,
		),
		"Boomwhacker" = list(
			"traits" = list(TRAIT_CIVILIZEDBARBARIAN),
			"skills" = list(
				/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
			),
			"backpack_contents" = list(/obj/item/clothing/gloves/roguetown/knuckles = 1),
			"beltl" = /obj/item/rogueweapon/katar,
		),
		"Chanter" = list(
			"skills" = list(/datum/skill/magic/holy = SKILL_LEVEL_JOURNEYMAN),
			"stats" = list(STATKEY_SPD = 1),
		),
		"Cipher" = list(
			"traits" = list(TRAIT_ARCYNE),
			"skills" = list(/datum/skill/magic/arcane = SKILL_LEVEL_JOURNEYMAN),
			"spells" = list(
				/datum/action/cooldown/spell/projectile/bolstering_note,
				/datum/action/cooldown/spell/arcyne_forge,
				/datum/action/cooldown/spell/conjure_instrument,
			),
			"stats" = list(STATKEY_SPD = 1),
			"r_hand" = /obj/item/rogueweapon/spellbook,
		),
	)

/datum/class_choice/maestro_genre/apply(mob/living/carbon/human/H, datum/outfit/outfit, option)
	..()
	if(!H.mind)
		return
	switch(option)
		if("Busker")
			ADD_TRAIT(H, TRAIT_DECEIVING_MEEKNESS, TRAIT_VIRTUE)
			add_verb(H, list(
				/mob/living/carbon/human/proc/toggle_descriptors,
				/mob/living/carbon/human/proc/emote_ffsalute,
				/mob/living/carbon/human/proc/toggle_guarded,
			))
		if("Cacophonist")
			H.inspiration.bonus_rhythm_picks = 1 // 3 rhythm picks instead of T2 default 2
			H.inspiration.maxsongs++ // 5 song slots instead of T2 default 4
		if("Chanter")
			var/datum/devotion/D = new /datum/devotion(H, H.patron)
			D.grant_miracles(H, cleric_tier = CLERIC_T1, passive_gain = CLERIC_REGEN_WEAK, devotion_limit = CLERIC_REQ_1)
		if("Cipher")
			H.mind.setup_mage_aspects(list("mastery" = FALSE, "major" = 0, "minor" = 2, "utilities" = 8, "ward" = TRUE))

/datum/class_choice/maestro_weapon
	name = "Weapon"
	requires = list("Genre" = list("Chanter", "Cipher"))
	options = list(
		"Dagger" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/huntingknife/idagger/steel,
		),
		"Sabre" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN),
			"beltr" = /obj/item/rogueweapon/scabbard/sword,
			"l_hand" = /obj/item/rogueweapon/sword/sabre,
		),
	)
