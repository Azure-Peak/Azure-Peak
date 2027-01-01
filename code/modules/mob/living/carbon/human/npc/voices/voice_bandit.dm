/datum/npc_voice/bandit
	parent_voice = /datum/npc_voice/fighter
	engage = list(
		"Never should have come here!",
		"Your mammons or your life!",
		"Beware, stranger! Thou art being robbed!",
		"Tragedy befalls ye!",
		"Let's hope this one is more fun than the last!",
		"Ground, +NOW+!",
		"Start running!",
		"Time to pay thine highway tax, sire!",
		"This one looks like they've got something good!",
		"Let's see if you put up a better fight than the last fool!",
		"I'll make this quick!",
		"Stand and deliver!",
		"Avast ye mammons!",
		"Yer mammons or your lyfe!",
		"Give me yer mammons!",
		"Oh this one's going to be fun!",
		"Drop it or I'll drop you!",
		"*rage",
	)
	taunt = list(
		"Gonna cut your belly open like a blueblood's purse!",
		"Ahahahahaha!",
		"That's a nice head you have on your shoulders!",
		"I'm going to enjoy cutting you apart!",
		"BURN THE BUSHES! SALT THE FIELDS!",
		"WRETCH!",
		"MANGY CUR!",
		"HEDGEBORN!",
		"RAGAMUFFIN!",
		"SQUANDERER!",
		"SCOUNDREL!",
		"SCHNAUZE!",
		"FLIBBERGLIBBIBET!",
		"DOLT!",
		"KNAUSSER!",
		"BUFFOON!",
		"VARLET!",
		"ROGUE!",
		"OAF!",
		"EGGARD!",
		"*laugh",
		"*chuckle",
		"*giggle",
		"*grin",
	)
	call_help = list(
		"Get 'em, gang!",
		"Oi! Oi! Get em gang!",
	)
	target_fled = list(
		"THEY RAN PAST OUR BRIDGE TOLL!",
	)
	gave_up = list(
		"Run away! Cowards!",
		"Run and don't come back!",
		"Don't let the door hit you on the way out!",
		"Cur! Flee!",
		"Shameful Display!",
		"Scurry away, rat!",
		"Run home to your mother!",
	)
	wounded_target = list(
		"I wonder if you'll start bleeding mammon if I beat you enough!",
	)
	target_down = list(
		"LOOT THE BODY AND THROW THE CORPSE IN THE RIVER!",
		"DECAPISTRATE 'EM!",
		"DECAPITATE 'EM!",
	)
	ally_down = list(
		"I WANT THIS CARKER DEAD!",
	)
	death = list(
		"Ravox curse you!",
		"PSYDOOOOOOOOOOOOOOOOOOON!!",
		"I ought to have stayed a farmer...",
		"The coin was not worth this...",
		"Xylix curse thee!",
		"I knew I ought to have taken the other road...",
		"Was it worth it? Was the bounty worth thy soul?",
		"Thou think thyself righteous? Thou art no better than me.",
		"At least I die free.",
		"The Bog will remember what thou hast done here.",
		"I hope thou choke on my bounty!",
		"Thou wouldst not last a day in the Bog!",
		"May Necra take you slow!",
		"Pestra rot your bones!",
	)

/datum/npc_voice/bandit/duelist
	death_chance = NPC_BARK_ALWAYS
	engage = list(
		"En garde!",
		"Dance with me!",
		"Come, let us settle this.",
		"Lets dance!",
		"*nod",
	)
	taunt = list(
		"I've killed better than you.",
		"A dance wit' lyfe and death!",
		"*laugh",
		"*sigh",
	)
	target_down = list(
		"A shame. I expected more.",
	)
	defended = list(
		"You'll need to be faster than that.",
		"Your form is sloppy.",
		"Slow! Pitiful!",
		"Faster, faster!",
		"Way ahead of you!",
		"No no, please miss more. It makes bleeding you easier.",
	)
	hit_heavy = list(
		"*groan",
	)

/datum/npc_voice/bandit/ranger
	death_chance = NPC_BARK_ALWAYS
	engage = list(
		"Stay back if you value your life.",
	)
	taunt = list(
		"*laugh",
		"*shake",
	)
	found_target = list(
		"I see you.",
		"Nowhere to hide.",
	)
	target_fled = list(
		"You won't outrun my arrows.",
	)
	aim = list(
		"One shot is all I need.",
		"Slow is smooth, smooth is fast",
		"An arrow to your knee.",
		"Take aim... and..-",
	)
	wounded_target = list(
		"I don't miss.",
	)
	attack_evaded = list(
		"Missing isn't something I do",
		"That was a warning shot.",
	)

/datum/npc_voice/bandit/tank
	death_chance = NPC_BARK_ALWAYS
	engage = list(
		"I am the wall.",
		"Come. Shatter yourself upon me.",
	)
	taunt = list(
		"You will tire before I fall.",
		"*laugh",
		"*chuckle",
		"*grumble",
	)
	hit_heavy = list(
		"I have endured worse.",
	)
	armor_held = list(
		"You cannot break me.",
		"Hit harder. I dare you.",
		"Give up! You won't break me.",
		"You won't break me, I'll break YOU!",
		"I'm fucking invincible!",
		"Your blows mean nothing.",
	)

/datum/npc_voice/bandit/kazengunese
	language = ",k"

/datum/npc_voice/bandit/lingyuese
	language = ",l"

/datum/npc_voice/bandit/tank/kazengunese
	language = ",k"

/datum/npc_voice/bandit/aavnic
	language = ",a"

/datum/npc_voice/bandit/duelist/aavnic
	language = ",a"

/datum/npc_voice/bandit/ranger/aavnic
	language = ",a"

/datum/npc_voice/bandit/grenzelhoftian
	language = ",g"

/datum/npc_voice/bandit/otavan
	language = ",v"

/datum/npc_voice/bandit/duelist/otavan
	language = ",v"

/datum/npc_voice/bandit/etruscan
	language = ",u"

/datum/npc_voice/bandit/duelist/etruscan
	language = ",u"

/datum/npc_voice/bandit/ranger/etruscan
	language = ",u"

/datum/npc_voice/bandit/naledi
	language = ",c"

/datum/npc_voice/bandit/duelist/naledi
	language = ",c"

/datum/npc_voice/bandit/ranesheni
	language = ",j"

/datum/npc_voice/bandit/duelist/ranesheni
	language = ",j"
