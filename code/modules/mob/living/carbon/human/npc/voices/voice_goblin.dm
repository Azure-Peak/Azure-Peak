/datum/npc_voice/goblin
	parent_voice = /datum/npc_voice/goblinoid
	engage = list(
		"I'M GONNA MUG YOU!!!",
		"GIVE ME YOUR STUFF!!!",
		"ME TAKE YOUR SHINIES!!!",
		"WHY YOU SO BIG?! NO MATTER, YOU DIE!",
		"NO MOVE! THIS ROBBERY!",
		"EMPTY YOUR POCKETS!!",
		"YOU DROP SHINIES OR WE DROP YOU!",
		"TAKE YOUR POUCH!!",
		"TAKE YOUR SATCHEL!!",
	)
	taunt = list(
		"BEATING YOU WITH STICK!!",
		"GOBLIN STRONG! YOU WEAK!",
		"I'M GOING TO EAT YOU! OM NOM NOM!!",
		"DROWN YOU IN MURK!!",
	)
	weakpoint_by_part = list(
		"legs" = list("GONNA BITE YOUR KNEES!!"),
		"hands" = list("GONNA EAT YOUR FINGERS!!"),
		"feet" = list("BITE YOUR ANKLES!!"),
	)
	throw_item = list(
		"ATTACK YOU WITH ROCK!!",
	)
	kick = list(
		"TRIP THE BIG ONE! TRIP THE BIG ONE!",
	)
	target_down = list(
		"I BEAT YOU! YOU GIVE MUMMONS!",
	)
	dodged_shot = list(
		"HEHE! NO HIT GOBLIN!",
	)
	last_standing = list(
		"ME DROP SHINIES! TAKE SHINIES! JUST NO KILL!",
	)
	death = list(
		"YOU BIG BULLY!",
		"THIS NOT FAIR! YOU TOO BIG!",
		"ME BEST GOBLIN... EVER...",
		"SHOULD HAVE STAYED IN CAVE!",
	)
	death_allies_up = list(
		"TELL GOBLIN KING... ME TRIED...",
		"GOBLINS REMEMBER THIS!",
	)

/datum/npc_voice/goblin/large
	engage = list(
		"ME BIGGEST GOBLIN!",
		"GOBLIN KING SEND ME!",
	)
	taunt = list(
		"CRUSH TINY HUMAN!",
		"YOU SMALL! ME BIG!",
		"ME SMASH!",
		"BIG GOBLIN EAT YOU!",
		"ME NOT LIKE OTHER GOBLIN! ME BETTER!",
	)

/datum/npc_voice/goblin/pyromancer
	throw_item = list(
		"SFERA IGNA!",
		"EVOMOO FLAMAS!",
		"IGNA EERAY!",
		"VELUM... VELAM... FIRE CURTAIN THING!",
		"MAYA SFERA IGNA!",
		"IGNA SFERA BOMBADA!",
	)

/datum/npc_voice/goblin/brickomancer
	cast = list(
		"VALTAREM!",
		"VALTA... BRICK!",
		"BRICK!",
		"MAGIC BRICK!",
		"ME WIZARD!",
		"EAT BRICK!",
	)

/datum/npc_voice/goblin/knifomancer
	cast = list(
		"DESPERTA FERRO!",
		"DESPERTA... KNIFE!",
		"BRICK IS FOR STUPID!",
		"ME SMART WIZARD!",
		"MAGIC KNIFE!",
		"CATCH KNIFE!",
	)

/datum/npc_voice/goblin/magos
	cast = list(
		"MAGICAE SAGITTA!",
		"MAGICAY SAGEETA!",
		"SAGITTA! SAGITTA! SAGITTA!",
		"ONE SPELL RULE WORLD!",
		"YOU PRACTICE BLADE! ME PRACTICE BOLT!",
		"BOLT!",
	)
