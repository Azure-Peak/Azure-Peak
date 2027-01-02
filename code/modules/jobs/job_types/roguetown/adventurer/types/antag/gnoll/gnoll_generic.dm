/datum/advclass/gnoll/generic
	name = "Gnoll"
	tutorial = "You are a warrior feared for your brutality, dedicated to using your might for your own gain. Might equals right, and you are the reminder of such a saying."
	allowed_sexes = list(MALE, FEMALE)

	outfit = /datum/outfit/job/roguetown/gnoll/generic
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_UNCONVERTIBLE)
	reset_stats = TRUE
	subclass_stats = list(
		STATKEY_CON = 3,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_STR = 1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)
	subclass_spells = list(
		/datum/action/cooldown/spell/gnoll/claws,
		/datum/action/cooldown/spell/gnoll/howl,
		/datum/action/cooldown/spell/gnoll/consume,
		/datum/action/cooldown/spell/gnoll/abduct,
		/datum/action/cooldown/spell/gnoll/track,
		/datum/action/cooldown/spell/gnoll/trackless,
		/datum/action/cooldown/spell/gnoll/relentless,
	)
	cmode_music = 'sound/music/combat_graggar.ogg'

/datum/outfit/job/roguetown/gnoll/generic
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/generic
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/generic
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/generic
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/generic
	underhide_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/generic
