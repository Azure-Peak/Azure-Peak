/datum/npc_archetype/infamous/wretch
	abstract_type = /datum/npc_archetype/infamous/wretch
	category = FACTION_BANDITS
	faction_tag = "bandits"

/datum/npc_archetype/infamous/wretch/outlaw
	name = "Outlaw"
	job = "Outlaw"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	stat_modifiers = list("speed" = 3, "willpower" = 2, "perception" = 1)
	player_statpack = /datum/statpack/agile/deft
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_outlaw,
		list(
			/datum/npc_loadout/weapon/wretch_outlaw/rapier = 1,
			/datum/npc_loadout/weapon/wretch_outlaw/whip = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/free_blade
	name = "Free Blade"
	job = "Free Blade"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	patron = /datum/patron/inhumen/matthios
	stat_modifiers = list("intelligence" = 3, "strength" = 2, "willpower" = 2, "perception" = 1, "constitution" = 1)
	player_statpack = /datum/statpack/mental/aware
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_FREEBLADE, TRAIT_FREEBLADEDEXTERITY)
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_free_blade,
		list(
			/datum/npc_loadout/weapon/wretch_free_blade/emancipator = 1,
			/datum/npc_loadout/weapon/wretch_free_blade/rapier = 1,
			/datum/npc_loadout/weapon/wretch_free_blade/sabre = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/deserter
	name = "Deserter"
	job = "Deserter"
	body = /datum/npc_body/northern_commoner/outlaw/battlemaster
	stat_modifiers = list("strength" = 2, "willpower" = 2, "intelligence" = 1, "constitution" = 1, "perception" = 1)
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_BOGWALKER)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_deserter,
		/datum/npc_loadout/weapon/wretch_deserter,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/disgraced_knight
	name = "Disgraced Knight"
	job = "Disgraced Knight"
	body = /datum/npc_body/northern_commoner/outlaw/tank
	stat_modifiers = list("willpower" = 3, "constitution" = 2, "strength" = 2, "perception" = 2)
	armor_training = ARMOR_CLASS_HEAVY
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	traits = list(TRAIT_BADTRAINER, TRAIT_BOGWALKER)
	skills = list(
		/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/maces = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/shields = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/heavy/wretch_disgraced_knight,
		/datum/npc_loadout/weapon/wretch_disgraced_knight,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/berserker
	name = "Berserker"
	job = "Berserker"
	body = /datum/npc_body/northern_commoner/outlaw/pugilist
	stat_modifiers = list("strength" = 3, "constitution" = 2, "willpower" = 1, "speed" = 1, "intelligence" = -2)
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_STRONGBITE, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_RAGE)
	skills = list(
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/maces = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_berserker = 1,
			/datum/npc_loadout/armor/light/wretch_berserker/bare_skin = 1,
		),
		list(
			/datum/npc_loadout/weapon/wretch_berserker/greatsword = 1,
			/datum/npc_loadout/weapon/wretch_berserker/battle_axe = 1,
			/datum/npc_loadout/weapon/wretch_berserker/grand_mace = 1,
			/datum/npc_loadout/weapon/wretch_berserker/falx = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/mistwalker
	abstract_type = /datum/npc_archetype/infamous/wretch/mistwalker
	name = "Mistwalker"
	job = "Mistwalker"
	body = /datum/npc_body/northern_commoner/outlaw/ruma
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_EXPERT
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/melee/abilities
	traits = list(TRAIT_BADTRAINER, TRAIT_NOPAINSTUN, TRAIT_BLOOD_RESISTANCE, TRAIT_JOURNEYS_END)
	skills = list(
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/axes = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/mixed
	variants = list(
		/datum/npc_archetype/infamous/wretch/mistwalker/greatblade = 2,
		/datum/npc_archetype/infamous/wretch/mistwalker/kanabo = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/naginata = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/hwando = 1,
		/datum/npc_archetype/infamous/wretch/mistwalker/kodachi = 1,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/greatblade
	stat_modifiers = list("constitution" = 3, "strength" = 2, "intelligence" = 2, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		list(
			/datum/npc_loadout/weapon/wretch_mistwalker/ssangsudo = 1,
			/datum/npc_loadout/weapon/wretch_mistwalker/nodachi = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/kanabo
	stat_modifiers = list("strength" = 3, "constitution" = 3, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/kanabo,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/naginata
	stat_modifiers = list("strength" = 2, "perception" = 2, "intelligence" = 2, "constitution" = 1, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/naginata,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/hwando
	stat_modifiers = list("strength" = 2, "intelligence" = 2, "constitution" = 1, "willpower" = 1, "speed" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/hwando,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/mistwalker/kodachi
	stat_modifiers = list("strength" = 2, "speed" = 2, "constitution" = 1, "willpower" = 1)
	loadouts = list(
		list(
			/datum/npc_loadout/armor/light/wretch_mistwalker = 1,
			/datum/npc_loadout/armor/light/wretch_mistwalker/inks = 1,
		),
		/datum/npc_loadout/weapon/wretch_mistwalker/kodachi,
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/poacher
	name = "Poacher"
	job = "Poacher"
	body = /datum/npc_body/northern_commoner/outlaw/ranger
	stat_modifiers = list("perception" = 3, "speed" = 2, "willpower" = 2, "constitution" = 1)
	player_statpack = /datum/statpack/mental/aware
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_APPRENTICE
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/archer
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT, TRAIT_AZURENATIVE)
	skills = list(
		/datum/skill/combat/bows = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/axes = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/maces = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_poacher,
		/datum/npc_loadout/weapon/wretch_poacher,
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/pariah
	abstract_type = /datum/npc_archetype/infamous/wretch/pariah
	name = "Black Oaken Pariah"
	job = "Black Oaken Pariah"
	body = /datum/npc_body/black_oak
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)

/datum/npc_archetype/infamous/wretch/pariah/mixed
	variants = list(
		/datum/npc_archetype/infamous/wretch/pariah/haste = 1,
		/datum/npc_archetype/infamous/wretch/pariah/heritage = 1,
	)

/datum/npc_archetype/infamous/wretch/pariah/haste
	stat_modifiers = list("speed" = 2, "intelligence" = 1, "perception" = 1, "constitution" = 1, "willpower" = 1)
	player_statpack = /datum/statpack/agile/deft
	traits = list(TRAIT_BADTRAINER, TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN, TRAIT_WOODWALKER, TRAIT_DODGEEXPERT)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_pariah,
		list(
			/datum/npc_loadout/weapon/blackoak_adept/phalangite = 2,
			/datum/npc_loadout/weapon/blackoak_adept/blade/curveblade = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/goden = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/pariah/heritage
	stat_modifiers = list("constitution" = 2, "willpower" = 2, "speed" = 1, "intelligence" = 1, "perception" = 1)
	player_statpack = /datum/statpack/physical/tactician
	armor_training = ARMOR_CLASS_MEDIUM
	traits = list(TRAIT_BADTRAINER, TRAIT_AZURENATIVE, TRAIT_OUTDOORSMAN, TRAIT_WOODWALKER)
	loadouts = list(
		/datum/npc_loadout/armor/medium/blackoak,
		list(
			/datum/npc_loadout/weapon/blackoak_adept/blade/longsword = 2,
			/datum/npc_loadout/weapon/blackoak_adept/blade/sabre = 2,
			/datum/npc_loadout/weapon/blackoak_adept/blade/curveblade = 2,
			/datum/npc_loadout/weapon/blackoak_adept/phalangite = 6,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/mace = 2,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/warhammer = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/goden = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/battle_axe = 1,
			/datum/npc_loadout/weapon/blackoak_adept/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/maestro
	abstract_type = /datum/npc_archetype/infamous/wretch/maestro
	name = "Maestro"
	job = "Maestro"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	stat_modifiers = list("willpower" = 2, "speed" = 2, "intelligence" = 1)
	player_statpack = /datum/statpack/agile/deft
	brawl = SKILL_LEVEL_APPRENTICE
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_DODGEEXPERT)
	skills = list(
		/datum/skill/misc/music = SKILL_LEVEL_MASTER,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/wretch/maestro/mixed
	variants = list(
		/datum/npc_archetype/infamous/wretch/maestro/busker = 1,
		/datum/npc_archetype/infamous/wretch/maestro/cacophonist = 1,
		/datum/npc_archetype/infamous/wretch/maestro/boomwhacker = 1,
	)

/datum/npc_archetype/infamous/wretch/maestro/busker
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_maestro,
		/datum/npc_loadout/weapon/wretch_maestro/busker,
		list(
			/datum/npc_loadout/kit/wretch_maestro_song/resolute_refrain = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/accelakathist = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/fervor = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/rejuvenation = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/maestro/cacophonist
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_maestro,
		/datum/npc_loadout/weapon/wretch_maestro/cacophonist,
		list(
			/datum/npc_loadout/kit/wretch_maestro_song/resolute_refrain = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/accelakathist = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/fervor = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/rejuvenation = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/maestro/boomwhacker
	stat_modifiers = list("willpower" = 2, "speed" = 2, "intelligence" = 1, "strength" = 1)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_maestro,
		/datum/npc_loadout/weapon/wretch_maestro/boomwhacker,
		list(
			/datum/npc_loadout/kit/wretch_maestro_song/resolute_refrain = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/accelakathist = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/fervor = 1,
			/datum/npc_loadout/kit/wretch_maestro_song/rejuvenation = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/heretic_azurcaephan
	abstract_type = /datum/npc_archetype/infamous/wretch/heretic_azurcaephan
	name = "Heretic Azurcaephan"
	job = "Heretic Azurcaephan"
	body = /datum/npc_body/northern_commoner/outlaw/paladin
	stat_modifiers = list("willpower" = 2, "strength" = 1, "intelligence" = 1, "perception" = 1, "constitution" = 1)
	player_statpack = /datum/statpack/physical/tactician
	armor_training = ARMOR_CLASS_MEDIUM
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER)
	skills = list(
		/datum/skill/combat/shields = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)

/datum/npc_archetype/infamous/wretch/heretic_azurcaephan/mixed
	variants = list(
		/datum/npc_archetype/infamous/wretch/heretic_azurcaephan/zizo = 1,
		/datum/npc_archetype/infamous/wretch/heretic_azurcaephan/noc = 1,
	)

/datum/npc_archetype/infamous/wretch/heretic_azurcaephan/zizo
	patron = /datum/patron/inhumen/zizo
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_heretic_azurcaephan,
		list(
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/avantyne = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/longsword = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/sabre = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/kriegmesser = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/greatsword = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/halberd = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/bardiche = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/dory = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/naginata = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/mace = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/warhammer = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/goden = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/battle_axe = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/heretic_azurcaephan/noc
	patron = /datum/patron/divine/noc
	loadouts = list(
		/datum/npc_loadout/armor/medium/wretch_heretic_azurcaephan/noc,
		list(
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/longsword = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/sabre = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/kriegmesser = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/greatsword = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/halberd = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/bardiche = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/dory = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/naginata = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/mace = 2,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/warhammer = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/goden = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/battle_axe = 1,
			/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/greataxe = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_archetype/infamous/wretch/heretic_spellfist
	name = "Heretic Spellfist"
	job = "Heretic Spellfist"
	body = /datum/npc_body/northern_commoner/outlaw/pugilist
	patron = list(
		/datum/patron/inhumen/zizo,
		/datum/patron/inhumen/graggar,
		/datum/patron/inhumen/matthios,
		/datum/patron/inhumen/baotha,
	)
	stat_modifiers = list("constitution" = 3, "strength" = 2, "willpower" = 2)
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_EXPERT
	magic = SKILL_LEVEL_APPRENTICE
	ai_controller = /datum/ai_controller/human_npc/caster/melee
	traits = list(TRAIT_BADTRAINER, TRAIT_CIVILIZEDBARBARIAN)
	skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/arcyne = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_heretic_spellfist,
		list(
			/datum/npc_loadout/weapon/pontifex/katar = 1,
			/datum/npc_loadout/weapon/pontifex/knuckles = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel/right,
	)

/datum/npc_archetype/infamous/wretch/rogue_mage
	name = "Rogue Mage"
	job = "Rogue Mage"
	body = /datum/npc_body/northern_commoner/outlaw/duelist
	stat_modifiers = list("intelligence" = 4, "perception" = 2, "willpower" = 1, "speed" = 1)
	player_statpack = /datum/statpack/mental/industrious
	brawl = SKILL_LEVEL_JOURNEYMAN
	survival = SKILL_LEVEL_JOURNEYMAN
	athletics = SKILL_LEVEL_JOURNEYMAN
	magic = SKILL_LEVEL_EXPERT
	ai_controller = /datum/ai_controller/human_npc/caster
	traits = list(TRAIT_BADTRAINER)
	skills = list(
		/datum/skill/combat/staves = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
	)
	loadouts = list(
		/datum/npc_loadout/armor/light/wretch_rogue_mage,
		list(
			/datum/npc_loadout/kit/wretch_rogue_mage/pyromancer = 1,
			/datum/npc_loadout/kit/wretch_rogue_mage/cryomancer = 1,
			/datum/npc_loadout/kit/wretch_rogue_mage/fulgurmancer = 1,
			/datum/npc_loadout/kit/wretch_rogue_mage/geomancer = 1,
			/datum/npc_loadout/kit/wretch_rogue_mage/telomancer = 1,
		),
		/datum/npc_loadout/kit/infamous_satchel,
	)

/datum/npc_loadout/armor/light/wretch_outlaw
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/stabard/dungeon
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/steel

/datum/npc_loadout/armor/medium/wretch_free_blade
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/grinning
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/grinning
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain/alloyed
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/plaquegold

/datum/npc_loadout/armor/medium/wretch_deserter
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored,
	)
	mask = /obj/item/clothing/head/roguetown/roguehood/bogman
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/stabard/bog
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/heavy/wretch_disgraced_knight
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket,
	)
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/tabard/black
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/steel/tasset

/datum/npc_loadout/armor/light/wretch_berserker
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/berserker
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/brown
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/rope/upgraded/dark

/datum/npc_loadout/armor/light/wretch_berserker/bare_skin
	armor = /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/berzerker
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/resting/body/berzerker

/datum/npc_loadout/armor/light/wretch_mistwalker
	head = /obj/item/clothing/head/roguetown/mentorhat
	mask = /obj/item/clothing/mask/rogue/facemask/steel/kazengun/full
	neck = /obj/item/clothing/neck/roguetown/gorget/steel/kazengun
	armor = /obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/black
	gloves = /obj/item/clothing/gloves/roguetown/plate/kote
	wrists = /obj/item/clothing/wrists/roguetown/bracers/black
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/wretch_mistwalker/inks
	traits = list(TRAIT_HONORBOUND)
	neck = /obj/item/clothing/neck/roguetown/leather
	armor = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/mistwalker
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/mistwalker
	gloves = /obj/item/clothing/gloves/roguetown/chain
	wrists = /obj/item/clothing/wrists/roguetown/bracers/jackchain
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan

/datum/npc_loadout/armor/light/wretch_poacher
	head = /obj/item/clothing/head/roguetown/helmet/kettle
	mask = /obj/item/clothing/mask/rogue/wildguard
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/raincloak/furcloak/darkgreen
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/wretch_pariah
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/elven_helm/light,
		/obj/item/clothing/head/roguetown/helmet/elvenbarbute/blackoak,
		/obj/item/clothing/head/roguetown/helmet/elvenbarbute/winged/blackoak,
	)
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	cloak = /obj/item/clothing/cloak/forrestercloak
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hatanga
	gloves = /obj/item/clothing/gloves/roguetown/elven_gloves
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/elven_boots
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/light/wretch_maestro
	head = /obj/item/clothing/head/roguetown/bardhat
	mask = /obj/item/clothing/mask/rogue/duelmask
	neck = /obj/item/clothing/neck/roguetown/bevor
	cloak = /obj/item/clothing/cloak/thief_cloak/yoruku
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/medium/wretch_heretic_azurcaephan
	miracle_tier = CLERIC_T1
	head = list(
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted,
		/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle,
		/obj/item/clothing/head/roguetown/helmet/heavy/volfplate,
	)
	neck = /obj/item/clothing/neck/roguetown/bevor
	id = NPC_PATRON_AMULET
	cloak = /obj/item/clothing/cloak/tabard/black
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/chainlegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather/black

/datum/npc_loadout/armor/medium/wretch_heretic_azurcaephan/noc
	head = list(
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/owl = 4,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/guard = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/bucket = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/armet/snouted = 1,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored = 1,
		/obj/item/clothing/head/roguetown/helmet/sallet/visored/snouted = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/etruscan = 1,
		/obj/item/clothing/head/roguetown/helmet/bascinet/pigface/hounskull = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/knight/skettle = 1,
		/obj/item/clothing/head/roguetown/helmet/heavy/volfplate = 1,
	)

/datum/npc_loadout/armor/light/wretch_heretic_spellfist
	miracle_tier = CLERIC_T1
	head = /obj/item/clothing/head/roguetown/headband/monk
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/gorget/steel
	id = NPC_PATRON_AMULET
	armor = /obj/item/clothing/suit/roguetown/armor/brigandine/light
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/plate
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/armor/light/wretch_rogue_mage
	head = /obj/item/clothing/head/roguetown/roguehood/black
	mask = /obj/item/clothing/mask/rogue/eyepatch
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full
	cloak = /obj/item/clothing/suit/roguetown/shirt/robe/black
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	gloves = /obj/item/clothing/gloves/roguetown/angle
	wrists = /obj/item/clothing/wrists/roguetown/bracers
	pants = /obj/item/clothing/under/roguetown/brigandinelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	belt = /obj/item/storage/belt/rogue/leather

/datum/npc_loadout/weapon/wretch_outlaw
	abstract_type = /datum/npc_loadout/weapon/wretch_outlaw
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special

/datum/npc_loadout/weapon/wretch_outlaw/rapier
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/rapier

/datum/npc_loadout/weapon/wretch_outlaw/whip
	skills = list(/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/whip

/datum/npc_loadout/weapon/wretch_free_blade
	abstract_type = /datum/npc_loadout/weapon/wretch_free_blade
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying

/datum/npc_loadout/weapon/wretch_free_blade/emancipator
	r_hand = /obj/item/rogueweapon/sword/long/matthios
	bound_weapons = list(/obj/item/rogueweapon/sword/long/matthios)

/datum/npc_loadout/weapon/wretch_free_blade/rapier
	r_hand = /obj/item/rogueweapon/sword/rapier/vaquero
	bound_weapons = list(/obj/item/rogueweapon/sword/rapier/vaquero)

/datum/npc_loadout/weapon/wretch_free_blade/sabre
	r_hand = /obj/item/rogueweapon/sword/sabre

/datum/npc_loadout/weapon/wretch_deserter
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/mace/cudgel
	weapons = list(
		list(/obj/item/rogueweapon/mace/warhammer/steel, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/sword/sabre, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/stoneaxe/woodcut/steel, /obj/item/rogueweapon/shield/heater),
		list(/obj/item/rogueweapon/spear/billhook),
		list(/obj/item/rogueweapon/greataxe/steel),
		list(/obj/item/rogueweapon/halberd),
	)

/datum/npc_loadout/weapon/wretch_disgraced_knight
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel/special
	weapons = list(
		list(/obj/item/rogueweapon/estoc),
		list(/obj/item/rogueweapon/sword/long, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/mace/steel, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/flail/sflail, /obj/item/rogueweapon/shield/tower/metal),
		list(/obj/item/rogueweapon/greataxe/steel/knight),
		list(/obj/item/rogueweapon/eaglebeak),
		list(/obj/item/rogueweapon/mace/goden/steel),
	)

/datum/npc_loadout/weapon/wretch_berserker
	abstract_type = /datum/npc_loadout/weapon/wretch_berserker
	spells = list(/datum/action/cooldown/spell/rage)
	beltl = /obj/item/rogueweapon/huntingknife/combat

/datum/npc_loadout/weapon/wretch_berserker/greatsword
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/greatsword/paalloy

/datum/npc_loadout/weapon/wretch_berserker/battle_axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/stoneaxe/battle

/datum/npc_loadout/weapon/wretch_berserker/grand_mace
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	backl = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/goden/steel

/datum/npc_loadout/weapon/wretch_berserker/falx
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/falx

/datum/npc_loadout/weapon/wretch_mistwalker
	abstract_type = /datum/npc_loadout/weapon/wretch_mistwalker
	spells = list(/datum/action/cooldown/spell/bloodlet)
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun

/datum/npc_loadout/weapon/wretch_mistwalker/ssangsudo
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo

/datum/npc_loadout/weapon/wretch_mistwalker/nodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap/nodachi
	r_hand = /obj/item/rogueweapon/greatsword/nodachi

/datum/npc_loadout/weapon/wretch_mistwalker/kanabo
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/mace/goden/steel/kanabo
	bound_weapons = list(/obj/item/rogueweapon/mace/goden/steel/kanabo)

/datum/npc_loadout/weapon/wretch_mistwalker/naginata
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)
	backr = /obj/item/rogueweapon/scabbard/gwstrap
	r_hand = /obj/item/rogueweapon/spear/naginata

/datum/npc_loadout/weapon/wretch_mistwalker/hwando
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	l_hand = /obj/item/rogueweapon/sword/sabre/mulyeog
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun

/datum/npc_loadout/weapon/wretch_mistwalker/kodachi
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)
	l_hand = /obj/item/rogueweapon/sword/short/kazengun
	r_hand = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi

/datum/npc_loadout/weapon/wretch_poacher
	backl = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow
	beltr = /obj/item/quiver/arrows
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	beltl = /obj/item/rogueweapon/scabbard/sheath

/datum/npc_loadout/weapon/wretch_maestro
	abstract_type = /datum/npc_loadout/weapon/wretch_maestro
	bard_tier = BARD_T2
	spells = list(
		/datum/action/cooldown/spell/projectile/vicious_mockery,
		/datum/action/cooldown/spell/rhythm/resonating,
		/datum/action/cooldown/spell/rhythm/regenerating,
	)
	r_hand = list(
		/obj/item/rogue/instrument/lute,
		/obj/item/rogue/instrument/harp,
		/obj/item/rogue/instrument/accord,
		/obj/item/rogue/instrument/guitar,
		/obj/item/rogue/instrument/hurdygurdy,
		/obj/item/rogue/instrument/viola,
		/obj/item/rogue/instrument/flute,
		/obj/item/rogue/instrument/drum,
		/obj/item/rogue/instrument/psyaltery,
	)
	beltl = /obj/item/rogueweapon/scabbard/sheath
	beltr = /obj/item/rogueweapon/huntingknife/idagger/steel

/datum/npc_loadout/weapon/wretch_maestro/busker
	traits = list(TRAIT_LIGHT_STEP)
	skills = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT)
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/parrying

/datum/npc_loadout/weapon/wretch_maestro/cacophonist
	skills = list(
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/whipsflails = SKILL_LEVEL_EXPERT,
	)
	spells = list(
		/datum/action/cooldown/spell/projectile/vicious_mockery,
		/datum/action/cooldown/spell/rhythm/resonating,
		/datum/action/cooldown/spell/rhythm/regenerating,
		/datum/action/cooldown/spell/rhythm/frigid,
	)
	l_hand = list(
		/obj/item/rogueweapon/sword,
		/obj/item/rogueweapon/whip/triumph,
	)
	beltl = /obj/item/rogueweapon/scabbard/sword

/datum/npc_loadout/weapon/wretch_maestro/boomwhacker
	traits = list(TRAIT_CIVILIZEDBARBARIAN)
	skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT,
	)
	l_hand = /obj/item/rogueweapon/katar

/datum/npc_loadout/kit/wretch_maestro_song
	abstract_type = /datum/npc_loadout/kit/wretch_maestro_song

/datum/npc_loadout/kit/wretch_maestro_song/resolute_refrain
	spells = list(/datum/action/cooldown/spell/song/resolute_refrain)

/datum/npc_loadout/kit/wretch_maestro_song/accelakathist
	spells = list(/datum/action/cooldown/spell/song/accelakathist)

/datum/npc_loadout/kit/wretch_maestro_song/fervor
	spells = list(/datum/action/cooldown/spell/song/fervor_song)

/datum/npc_loadout/kit/wretch_maestro_song/rejuvenation
	spells = list(/datum/action/cooldown/spell/song/rejuvenation_song)

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan
	abstract_type = /datum/npc_loadout/weapon/wretch_heretic_azurcaephan
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade
	abstract_type = /datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade
	spellblade_chant = "blade"
	skills = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/avantyne
	r_hand = /obj/item/rogueweapon/sword/zizo
	l_hand = /obj/item/rogueweapon/shield/heater
	bound_weapons = list(/obj/item/rogueweapon/sword/zizo)

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/longsword
	r_hand = /obj/item/rogueweapon/sword/long
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/sabre
	r_hand = /obj/item/rogueweapon/sword/sabre
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/kriegmesser
	r_hand = /obj/item/rogueweapon/sword/long/kriegmesser
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/blade/greatsword
	r_hand = /obj/item/rogueweapon/greatsword
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite
	abstract_type = /datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite
	spellblade_chant = "phalangite"
	skills = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/halberd
	r_hand = /obj/item/rogueweapon/halberd
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/bardiche
	r_hand = /obj/item/rogueweapon/halberd/bardiche
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/dory
	r_hand = /obj/item/rogueweapon/spear/spellblade
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/phalangite/naginata
	r_hand = /obj/item/rogueweapon/spear/naginata
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer
	abstract_type = /datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer
	spellblade_chant = "macebearer"
	skills = list(/datum/skill/combat/maces = SKILL_LEVEL_EXPERT)

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/mace
	r_hand = /obj/item/rogueweapon/mace/steel
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/warhammer
	r_hand = /obj/item/rogueweapon/mace/warhammer/steel
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/goden
	r_hand = /obj/item/rogueweapon/mace/goden/steel
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/battle_axe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/stoneaxe/battle
	l_hand = /obj/item/rogueweapon/shield/heater

/datum/npc_loadout/weapon/wretch_heretic_azurcaephan/macebearer/greataxe
	skills = list(/datum/skill/combat/axes = SKILL_LEVEL_EXPERT)
	r_hand = /obj/item/rogueweapon/greataxe/steel
	backr = /obj/item/rogueweapon/scabbard/gwstrap

/datum/npc_loadout/kit/wretch_rogue_mage
	abstract_type = /datum/npc_loadout/kit/wretch_rogue_mage
	r_hand = /obj/item/rogueweapon/woodstaff/implement/greater
	beltl = /obj/item/rogueweapon/huntingknife/idagger/steel

/datum/npc_loadout/kit/wretch_rogue_mage/pyromancer
	magic_aspects = list(/datum/magic_aspect/pyromancy)

/datum/npc_loadout/kit/wretch_rogue_mage/cryomancer
	magic_aspects = list(/datum/magic_aspect/cryomancy)

/datum/npc_loadout/kit/wretch_rogue_mage/fulgurmancer
	magic_aspects = list(/datum/magic_aspect/fulgurmancy)

/datum/npc_loadout/kit/wretch_rogue_mage/geomancer
	magic_aspects = list(/datum/magic_aspect/geomancy)

/datum/npc_loadout/kit/wretch_rogue_mage/telomancer
	magic_aspects = list(/datum/magic_aspect/telomancy)
