/datum/advclass/gnoll/champion
	name = "Gnoll Champion"
	tutorial = "You were forged in the fires of the volcano, burn marks have long since healed, but the armor hammered against your muscle isn't so fleeting."
	allowed_sexes = list(MALE, FEMALE)
	maximum_possible_slots = 1

	outfit = /datum/outfit/job/roguetown/gnoll/champion
	category_tags = list(CTAG_GNOLL)
	traits_applied = list(TRAIT_HEAVYARMOR, TRAIT_UNCONVERTIBLE)
	reset_stats = TRUE
	subclass_stats = list(
		STATKEY_WIL = 5,
		STATKEY_CON = 5,
		STATKEY_SPD = 2,
		STATKEY_INT = 1
	)
	subclass_skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_MASTER,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/craft/crafting = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/hunting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_NOVICE,
	)
	subclass_spells = list(
		/datum/action/cooldown/spell/gnoll/claws/champion,
		/datum/action/cooldown/spell/gnoll/howl,
		/datum/action/cooldown/spell/gnoll/consume,
		/datum/action/cooldown/spell/gnoll/abduct,
		/datum/action/cooldown/spell/gnoll/track,
		/datum/action/cooldown/spell/gnoll/trackless,
		/datum/action/cooldown/spell/graggar/rush/gnoll,
		/datum/action/cooldown/spell/gnoll/pack_tactics,
	)
	cmode_music = 'sound/music/cmode/antag/combat_thewall.ogg'

/datum/outfit/job/roguetown/gnoll/champion
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/champion
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/champion
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/champion
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/champion
	underhide_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/champion
