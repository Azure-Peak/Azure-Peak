//** ARCHETYPES **//

/datum/npc_archetype/deepone
	name = "Deep One"
	job = "Deep One"
	category = FACTION_DEEPONE
	faction_tag = "deepones"
	threat_point = THREAT_MODERATE
	statpack = /datum/npc_statpack/line/t1
	tactics = NPC_TACTICS_BASIC
	melee = SKILL_LEVEL_APPRENTICE
	brawl = SKILL_LEVEL_APPRENTICE
	magic = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	traits = list(
		TRAIT_NOMOOD,
		TRAIT_NOHUNGER,
		TRAIT_BREADY,
		TRAIT_NPC_EXAMINE,
		TRAIT_LEECHIMMUNE,
		TRAIT_WATERBREATHING,
		TRAIT_ABYSSOR_SWIM,
		TRAIT_NODISMEMBER,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/weapon/deepone_spear = 25,
			/datum/npc_loadout/weapon/deepone_trident = 10,
			/datum/npc_loadout/weapon/deepone_club = 30,
			NPC_NOTHING = 35,
		),
	)

/datum/npc_archetype/deepone/arm
	threat_point = THREAT_HIGH
	statpack = /datum/npc_statpack/heavy/t2
	tactics = NPC_TACTICS_TRAINED
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_EXPERT
	loadouts = list(/datum/npc_loadout/kit/deepone_brawler)

/datum/npc_archetype/deepone/arm/boss
	name = "Muscular Deep One"
	job = "Muscular Deep One"
	threat_point = THREAT_DEADLY
	statpack = /datum/npc_statpack/heavy/t4
	melee = SKILL_LEVEL_EXPERT

/datum/npc_archetype/deepone/spit
	statpack = /datum/npc_statpack/marksman/t1
	loadouts = list(/datum/npc_loadout/kit/deepone_spitter)
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/deepone/wiz
	name = "Deep One Devout"
	job = "Deep One Devout"
	threat_point = THREAT_MODERATE + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t2
	melee = SKILL_LEVEL_JOURNEYMAN
	brawl = SKILL_LEVEL_JOURNEYMAN
	loadouts = list(/datum/npc_loadout/kit/deepone_devout)
	ai_controller = /datum/ai_controller/human_npc/caster

/datum/npc_archetype/deepone/wiz/boss
	name = "Deep One Boss Devout"
	threat_point = THREAT_DEADLY + THREAT_CASTER_PREMIUM
	statpack = /datum/npc_statpack/caster/t4
	tactics = NPC_TACTICS_TRAINED
	magic = SKILL_LEVEL_EXPERT
	loadouts = list(/datum/npc_loadout/kit/deepone_devout/boss)

//** GEAR **//

/datum/npc_loadout/weapon/deepone_spear
	r_hand = /obj/item/rogueweapon/spear/stone

/datum/npc_loadout/weapon/deepone_trident
	r_hand = /obj/item/rogueweapon/spear/trident

/datum/npc_loadout/weapon/deepone_club
	r_hand = /obj/item/rogueweapon/mace/woodclub

/datum/npc_loadout/kit/deepone_brawler
	traits = list(TRAIT_CIVILIZEDBARBARIAN)

/datum/npc_loadout/kit/deepone_spitter
	spells = list(/datum/action/cooldown/spell/projectile/deepone_spit)

/datum/npc_loadout/kit/deepone_devout
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_JOURNEYMAN)
	r_hand = /obj/item/rogueweapon/woodstaff/implement
	spells = list(
		/datum/action/cooldown/spell/projectile/frost_shards,
		/datum/action/cooldown/spell/projectile/rimecast,
	)

/datum/npc_loadout/kit/deepone_devout/boss
	skills = list(/datum/skill/combat/staves = SKILL_LEVEL_EXPERT)
	magic_aspects = list(
		/datum/magic_aspect/cryomancy,
	)
	spells = list(/datum/action/cooldown/spell/telegraphed_strike/dragons_breath/mob_ability/primordial/deluge)
