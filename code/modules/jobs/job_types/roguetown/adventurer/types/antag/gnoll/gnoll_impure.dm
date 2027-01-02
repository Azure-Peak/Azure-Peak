/datum/advclass/gnoll_impure
	name = "Impure Gnoll"
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED)
	tutorial = "You have proven yourself worthy to Graggar, and he's granted you his blessing most divine. Now you hunt for worthy opponents, seeking out those strong enough to make you bleed."
	min_pq = 0
	reset_stats = TRUE

	category_tags = list(CTAG_GNOLL_IMPURE)
	subclass_choices = list(
		/datum/class_choice/gnoll_pelt,
	)
	outfit = /datum/outfit/job/roguetown/gnoll_impure
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_UNLYCKERABLE, TRAIT_NOWW, TRAIT_UNCONVERTIBLE) // Surely this won't be broken.
	reset_stats = TRUE
	subclass_stats = list(
		STATKEY_STR = -1,
		STATKEY_CON = 5,
		STATKEY_WIL = 2,
		STATKEY_SPD = 2
	)
	// Despite being flavored as a blank slate, we do want them to be fun to fight
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/hunting = SKILL_LEVEL_APPRENTICE,
	)
	subclass_spells = list(
		/datum/action/cooldown/spell/gnoll/claws,
	)
	cmode_music = 'sound/music/combat_graggar.ogg'

/datum/outfit/job/roguetown/gnoll_impure
	name_role = "GNOLL"
	var/head_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/impure
	var/torso_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/impure
	var/arm_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/impure
	var/leg_pelt_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/impure
	var/underhide_type = /obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/impure

/datum/outfit/job/roguetown/gnoll_impure/pre_equip(mob/living/carbon/human/H)
	if(H.mind && !H.mind.has_antag_datum(/datum/antagonist/gnoll))
		var/datum/antagonist/new_antag = new /datum/antagonist/gnoll()
		H.mind.add_antag_datum(new_antag)
		add_verb(H, /mob/living/carbon/human/proc/gnoll_inspect_skin)
	H.set_species(/datum/species/gnoll)
	H.equip_gnoll_pelts(head_pelt_type, torso_pelt_type, arm_pelt_type, leg_pelt_type, underhide_type)
	don_pelt(H)
	if(H.mind)
		ask_class_choices(H, extra_defaults = list("Name" = "[pick(GLOB.wolf_prefixes)] [pick(GLOB.wolf_suffixes)]"))
		to_chat(H, span_notice("Your name is now [H.real_name]."))

/datum/outfit/job/roguetown/gnoll_impure/proc/don_pelt(mob/living/carbon/human/H)
	if(H.mind)
		H.set_blindness(0)
		H.set_patron(/datum/patron/inhumen/graggar)

		to_chat(H, span_bignotice("Born out of echoes of violence, I am no true champion of Graggar. But whoever summoned me is, even if they don't heed his call. They've bested his mightiest gnolls, ready to provide a worthy challenge. As long as they don't deny any honorable duels, I shall serve them."))
