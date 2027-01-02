/datum/advclass/gnoll/shaman
	name = "Gnoll Shaman"
	tutorial = "Leader in faith, often the main source of wisdom within a gnoll pack. Few are closer to Graggar himself than you are. You may choose to waylay the hunt, in order to nurture fallen opponents back to health so they may grow stronger, providing a true challenge in a future fight."
	maximum_possible_slots = 1
	outfit = /datum/outfit/job/roguetown/gnoll/shaman
	traits_applied = list(TRAIT_RITUALIST, TRAIT_DODGEEXPERT, TRAIT_ALCHEMY_EXPERT, TRAIT_UNCONVERTIBLE, TRAIT_HALLOWED) // Surely this won't be broken.
	reset_stats = TRUE
	subclass_stats = list(
		STATKEY_PER = 2,
		STATKEY_WIL = 2,
		STATKEY_SPD = 3,
		STATKEY_CON = 1,
		STATKEY_INT = 2
	)
	subclass_skills = list(
		/datum/skill/magic/holy = SKILL_LEVEL_MASTER,
		/datum/skill/misc/tracking = SKILL_LEVEL_LEGENDARY,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_MASTER,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/lockpicking = SKILL_LEVEL_EXPERT,
		/datum/skill/craft/traps = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/medicine = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/crafting = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/alchemy = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/hunting = SKILL_LEVEL_EXPERT,
		/datum/skill/labor/butchering = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/cooking = SKILL_LEVEL_JOURNEYMAN,
	)
	category_tags = list(CTAG_GNOLL)
	subclass_spells = list(
		/datum/action/cooldown/spell/gnoll/claws,
		/datum/action/cooldown/spell/gnoll/howl,
		/datum/action/cooldown/spell/gnoll/consume,
		/datum/action/cooldown/spell/gnoll/abduct/shaman,
		/datum/action/cooldown/spell/gnoll/track,
		/datum/action/cooldown/spell/miracle/dysanastasis/graggar/gnoll,
		/datum/action/cooldown/spell/gnoll/seal_wounds,
		/datum/action/cooldown/spell/gnoll/death_sense,
		/datum/action/cooldown/spell/gnoll/blood_cocoon,
		/datum/action/cooldown/spell/convert_heretic,
	)
	cmode_music = 'sound/music/combat_graggar.ogg'

/datum/outfit/job/roguetown/gnoll/shaman
	head_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/shaman
	torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/shaman
	arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/shaman
	leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/shaman
	underhide_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/shaman

/datum/outfit/job/roguetown/gnoll/shaman/pre_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	..()
	if(visualsOnly)
		return
	backpack_contents[/obj/item/ritechalk] = 1
	if(!H.mind)
		H.grant_npc_miracle_tier(CLERIC_T4)
		return
	var/datum/devotion/C = new /datum/devotion(H, H.patron)
	C.grant_miracles(H, cleric_tier = CLERIC_T4, passive_gain = CLERIC_REGEN_MINOR, start_maxed = TRUE)
