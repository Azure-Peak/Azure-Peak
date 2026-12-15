/datum/npc_voice/skeleton
	language = ",w"
	engage = list(
		",w Enemy...",
		"*rage",
		"*rage",
	)
	lost_target = list(
		",w Run...?",
		",w Who...?",
		",w Where...?",
		",w What...?",
		",w Nothing...?",
	)
	taunt = list(
		",w Kill...",
		",w Fight...",
		",w Destroy...",
		"*laugh",
		"*laugh",
	)
	call_help = list(
		",w To... Arms!",
		",w Rise... To arms!",
	)

/datum/npc_voice/skeleton/smart
	engage = list(
		"Your death... Will be swift...",
		"Prepare... Thyself...",
		"Prepare to... +Die+...",
		"*rage",
		"*rage",
	)
	target_down = list(
		"%Theyre... down!",
		"Look at %them... Worthless!",
		"Let %their... Corpse Rise!",
	)
	//Specifics
	saw_caster = list(
		"Wyzard... Caster!",
		"Focus, Rgggh... Kill the Wyzard!",
		"Mage! Kill the... Hhhrr... Mage!",
		",w Magos! Kill... Them!",
	)
	saw_priest = list(
		"Cleric... Kill!",
		"Kill... Rgghh... Priest!",
		"They've a... Cleric Kill... first!",
		",w Cleric! Kill... First!",
	)
	saw_archer = list(
		"Archer! Rush... Kill!",
		"Bow! Close the... Hhhh... gap!",
		"Kill... Rgghh... Archer!",
		",w Archer! Close... in!",
	)
	//Aggro + hunting
	found_target = list(
		"There!",
		"There... Savage... Found you!",
		"Found 'em!",
	)
	call_help = list(
		",w To... Arms!",
		",w Rise... To arms!",
		",w Legion... Assemble!",
	)
	gave_up = list(
		"Keep... Running",
		"Good... Coward.",
		"Gone... Hhghhh...",
		",w No sign of them...",
		",w Lost them...",
	)
	//Reactions
	dodged_shot = list(
		"Missed... This tyme!",
		"Slow... Hghhh... You are decrepit!",
		"*slowclap",
		"*laugh",
	)
	weakpoint = list(
		"Strike... %their %part!",
		"Swing... At %their %part!",
	)
	wounded_target = list(
		",w %Theyre... Wounded!",
		",w %Theyre... Crippled!",
		"The quicker... You die, ghhhh... the sooner this ends!",
	)
	defended = list(
		"Rggghh... Hah...!",
		"Oh no... You Rggh... Don't!",
		"I will... Not fall!",
	)
	outplayed = list(
		"FUCK!",
		"RGGGHGH?!",
		"HRGGH?!",
	)
	hit_heavy = list(
		"RGGGHGH?!",
		"HRGGH?!",
	)
	attack_evaded = list(
		"Hrgggh! Rggghh! Stop... Moving... Die!",
		"Keep... Moving... Kill you faster!",
	)
	kick = list(
		"Stay... Down!",
		"Rrrrgghhh! Down!",
		"Hrrggh! Into the wall!",
	)
	//Regulars
	taunt = list(
		",w Slay... The ignorant!",
		",w Slay the... Living!",
		",w Death to... The living!",
		",w No cost... Too great!",
		",w Another to... Remake in her name!",
		",w Kill them... In her name!",
		",w Slay these... Ignorant savages!",
		",w Slay... Them all!",
		",w Spill their blood... Oil the way forwards!",
		"You will... Hhh... Die!",
		"Hhhhh... Die... Die...",
		"You... Will die for... +Her+...",
		"+Death+ to... The ignorant...",
		"Slay the... +Ignorant+...",
		"Die!",
		"Perish!",
		"Worthless... Hrrghh... Savage!",
		"Backwards... Hhhh... Fool!",
		"Zizo! Zizo! Zizo!",
		"In her name!",
		"Insolence!",
		"Pathetic!",
		"Worthless!",
		"You will... Die for... Hhhh... +Zizo+...",
		"Time to... Hhhh... +Die+...",
		"Kill them... Rrrghhh... All!",
		"For Zizo!",
		"Be slain... In her name!",
		"Die in.. hhh... +Her+ name!",
		"You do not... Stand a chance!",
		"*laugh",
		"*laugh",
		"*laugh",
	)
	special = list(
		"RRRGGGHHHH!",
		"DIE! RRGGHH... DIE!",
		"RRRGGH!",
	)
	grabbed = list(
		"Get... Off!",
		"Rgggh... Get... Off!"
	)
	ally_down = list(
		"Rrrrggh! No!",
		"Hrgrhh... No! no!",
	)
	last_standing = list(
		",w No surrender... Only... Forwards!",
	)
