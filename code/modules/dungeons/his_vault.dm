/datum/dungeon/his_vault
	name = "His Vault"
	threat_region = THREAT_REGION_TERRORBOG
	major = TRUE
	repopulates = FALSE
	drops_artifacts = FALSE
	area_types = list(/area/rogue/under/cave/his_vault)
	threat_bands_cleared = HIS_VAULT_THREAT_BANDS
	recommended_size = HIS_VAULT_FELLOWSHIP_SIZE
	garrison_weights = list(DUNGEON_GARRISON_HEAVY = 1)
	extra_bosses = list()
	ghost_extra_bosses = list()
	occupying_factions = list(
		/datum/dungeon_faction/vault_jailers = 1,
	)

/datum/dungeon_faction/vault_jailers
	name = "unknown"
	extra_boss_allowed = FALSE
	boss_types = list(
		/mob/living/carbon/human/species/lizardfolk/psy_vault_guard/caster = 1,
	)
