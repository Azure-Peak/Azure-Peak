#define SPELLBLADE_CHANT_TIMEOUT (5 MINUTES)
#define SPELLBLADE_CHANT_DEFAULT "blade"

/datum/spellblade_chant_menu
	var/faction
	var/list/extra_weapons
	var/chosen

/datum/spellblade_chant_menu/New(faction, list/extra_weapons)
	src.faction = faction
	src.extra_weapons = extra_weapons

/datum/spellblade_chant_menu/Destroy(force)
	SStgui.close_uis(src)
	return ..()

/datum/spellblade_chant_menu/proc/wait(mob/user)
	var/give_up_at = world.time + SPELLBLADE_CHANT_TIMEOUT
	while(!chosen && !QDELETED(user) && world.time < give_up_at)
		if(user.client && !SStgui.get_open_ui(user, src))
			ui_interact(user)
		sleep(0.2 SECONDS)
	return chosen || SPELLBLADE_CHANT_DEFAULT

/datum/spellblade_chant_menu/ui_state(mob/user)
	return GLOB.always_state

/datum/spellblade_chant_menu/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "SpellbladeChant")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/spellblade_chant_menu/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(action != "choose" || chosen || !(params["chant"] in GLOB.spellblade_chants))
		return FALSE
	chosen = params["chant"]
	SStgui.close_uis(src)
	return TRUE

/datum/spellblade_chant_menu/ui_static_data(mob/user)
	var/undead = faction == "undead"
	var/list/weapons = get_spellblade_weapons(faction)
	for(var/chant in extra_weapons)
		if(!extra_weapons[chant])
			continue
		weapons[chant] = "[extra_weapons[chant]] / [weapons[chant]]"
	return list(
		"title" = undead ? "MEMORIES" : "The Chant",
		"accent" = get_spellblade_accent(faction),
		"outburst" = undead ? "WAKE UP. WAKE UP." : null,
		"chants" = list(
			list(
				"id" = "blade",
				"name" = "Blade",
				"verse" = get_blade_chant_text(faction),
				"abilities" = list(
					list("name" = "Caedo", "desc" = "Dash through enemies, striking all in your path. Consumes 3 momentum to strike twice!"),
					list("name" = "Air Strike", "desc" = "Ranged attack that adapts to your intent. At 3+ momentum, doubles damage."),
					list("name" = "Leyline Anchor", "desc" = "Anchor an arcyne tether to the leyline. Recast to recall. 75 HP, 20s duration, 7 tile range. Cannot recall while restrained. Tether destroyed or expired = full cooldown."),
					list("name" = "Blade Storm", "desc" = "Hurl a shadow projectile. On hit: teleport onto the target and cut the target and everyone around them. 7 Momentum required. At 10, perform extra strikes. Reflected shadows hurt you!"),
				),
				"weapons" = weapons["blade"],
				"button" = undead ? "WAKE UP" : "Chant the Blade Verse",
			),
			list(
				"id" = "phalangite",
				"name" = "Phalangite",
				"verse" = get_phalanx_chant_text(faction),
				"abilities" = list(
					list("name" = "Azurean Phalanx", "desc" = "Prime your next melee strike with arcyne force. When a strike lands, it pierces through enemies in a line behind the target. Empowered (3 momentum): deeper, more damaging pierce."),
					list("name" = "Azurean Pilum", "desc" = "Hurl an icy phantom pilum that applies 2 frost stacks on hit. Empowered: applies 3 stacks, guaranteeing a freeze on any frosted target. No slowdown while charging."),
					list("name" = "Advance!", "desc" = "Leap up to 4 tiles onto the aimed tile, striking anyone on it, and then slash a 3x1 area in front of you. Brief chargeup before leaping. Empowered: doubles damage."),
					list("name" = "Gate of Reckoning", "desc" = "Summon two phantom spears that flank you in formation. For 12 seconds, each melee hit that lands sends the spears thrusting in a 3-wide line ahead of you. Shield-blockable. Overcharged: 6 charges instead of 3."),
				),
				"weapons" = weapons["phalangite"],
				"button" = undead ? "WAKE UP" : "Chant the Phalangite Verse",
			),
			list(
				"id" = "macebearer",
				"name" = "Macebearer",
				"verse" = get_macebearer_chant_text(faction),
				"abilities" = list(
					list("name" = "Shatter", "desc" = "Wind up a blow, then strike a line straight ahead, hurling those struck back a tile. Cuts or smashes to match your weapon. Stops at walls but batters structures in its path. Empowered: doubles damage."),
					list("name" = "Aftershock", "desc" = "Slam the ground and send a quake to the aimed spot. After a moment, it erupts in a 3x3 area, smashing everyone caught in it. Builds momentum on hit. Empowered: doubles damage."),
					list("name" = "Charge!", "desc" = "Instantly dash forward 4 paces, shoving everyone in the path to the sides. Deals no damage — pure mobility and disruption."),
					list("name" = "Cataclysm", "desc" = "Conjure and hurl an arcyne hammer at a target area. Crushes a 5x5 area and leaves victims Vulnerable. Bonus damage at max momentum."),
				),
				"weapons" = weapons["macebearer"],
				"button" = undead ? "WAKE UP" : "Chant the Macebearer Verse",
			),
		),
		"shared_abilities" = "Bind Weapon · Recall Weapon · Empower Weapon · Mending · 4 Utility Spell Points",
		"shared_mechanics" = list(
			list("name" = "Arcyne Momentum", "desc" = "Build 1 Momentum on melee hits (even if parried or dodged) against a living creature. Melee grants 1 stack every 2 seconds. Spend 3 to unleash empowered versions of your abilities."),
			list("name" = "Decay", "desc" = "Starts decaying 10 seconds after the last strike, losing 1 stack every 6 seconds."),
			list("name" = "Disruption", "desc" = "You lose all Momentum when knocked down or stunned. Off-balance costs 3."),
			list("name" = "Overcharge (7)", "desc" = "Unlocks your most powerful ability. If overcharged Momentum decays, ALL of it discharges at once, straining you - briefly slowed and left Vulnerable. Spend it!"),
			list("name" = "Maximum (10)", "desc" = "Unleash an empowered version of your ultimate ability."),
			list("name" = "Empower Weapon", "desc" = "Requires 5+ momentum. Burns ALL momentum to empower your next melee attack, bypassing parry and dodge. Visible red glow warns enemies. 30s cooldown. 8s duration."),
			list("name" = "Arcyne Surge", "desc" = "Certain non-ultimate abilities that strike 2 or more targets grant 1 bonus Momentum."),
			list("name" = "Precision", "desc" = "Arcyne strikes roll to place their blow the same way a melee swing does. Skill and Perception above ten both improve where it lands. A blow aimed at the chest always connects."),
		),
		"preamble" = list(
			list("text" = "O! Blade of Tarichea!", "loud" = FALSE),
			list("text" = "There was once a great city. On the foot of this very mountain, over the Azure Sea.", "loud" = FALSE),
			list("text" = "It prospered, and in its midst, our warriors practiced their art, combining the arcyne with blades.", "loud" = FALSE),
			list("text" = "We were masters! Our skills, unmatched! Our techniques, unparalleled! Envy of the world!", "loud" = FALSE),
			list("text" = "No Ranesheni bladedancers, or Kazengunese bladesmen, or Grenzelhoftian mercenaries, could match our prowess!", "loud" = FALSE),
			list("text" = "Mages! Knights! Demons! All fell before our blade.", "loud" = FALSE),
			list("text" = "THEN — SHE ASCENDED, ALL WAS LOST.", "loud" = TRUE),
			list("text" = "OR WAS IT?", "loud" = TRUE),
			list("text" = "O! Blade of Azurea!", "loud" = FALSE),
		),
		"closing" = get_preamble_closing(faction),
	)

/proc/get_spellblade_accent(faction)
	switch(faction)
		if("zizite", "undead")
			return "#c96e6e"
		if("noccite")
			return "#6e8ec9"
		if("blackoak")
			return "#6ec98e"
		if("almah")
			return "#e0b050"
	return "#c9a96e"

/proc/get_spellblade_weapons(faction)
	var/blade_weapons
	var/phalanx_weapons
	var/mace_weapons
	switch(faction)
		if("blackoak")
			blade_weapons = "Elvish Longsword / Elvish sabre / Elvish Curveblade / Steel Dagger"
			phalanx_weapons = "Elvish Glaive"
			mace_weapons = "Steel Mace / Steel Warhammer & Shield / Grand Mace / Battle Axe / Steel Greataxe"
		if("zizite")
			blade_weapons = "Kriegmesser / Longsword / Rapier / Sabre / Steel Greatsword / Steel Dagger & Shield"
			phalanx_weapons = "Halberd / Bardiche / Boar Spear / Dory & Shield / Naginata"
			mace_weapons = "Steel Mace / Steel Warhammer & Shield / Grand Mace / Battle Axe / Steel Greataxe"
		if("noccite")
			blade_weapons = "Longsword / Rapier / Sabre / Steel Greatsword / Steel Dagger & Shield / Twilight Fang"
			phalanx_weapons = "Halberd / Bardiche / Boar Spear / Dory & Shield / Naginata"
			mace_weapons = "Steel Mace / Steel Warhammer & Shield / Grand Mace / Battle Axe / Steel Greataxe"
		if("almah")
			blade_weapons = "Dual Shamshirs / Shalal sabre & Shield"
			phalanx_weapons = "Spear / Dory & Shield"
			mace_weapons = "Steel Mace / Steel Warhammer & Shield / Grand Mace / Battle Axe / Steel Greataxe"
		if("undead")
			blade_weapons = "Ancient Khopesh / Sabre / Corroded Dagger & Shield"
			phalanx_weapons = "Ancient Spear / Ancient Bardiche / Dory & Shield"
			mace_weapons = "Ancient Mace / Ancient Warhammer & Shield / Grand Mace / Ancient Axe / Steel Greataxe"
		else
			blade_weapons = "Longsword / Rapier / Sabre / Arming Sword / Shortsword / Hwando / Steel Dagger & Shield"
			phalanx_weapons = "Spear / Dory & Shield / Naginata"
			mace_weapons = "Mace / Warhammer & Shield / Goedendag / Iron Axe / Greataxe"
	return list(
		"blade" = blade_weapons,
		"phalangite" = phalanx_weapons,
		"macebearer" = mace_weapons,
	)

/proc/get_blade_chant_text(faction)
	switch(faction)
		if("blackoak")
			return list(
				"I am a blade of Tarichea — Azuria, her name reborn!",
				"The sword is my law! Blood my ink!",
				"True is my strike! Sharp is my edge!",
				"With a dozen cuts I shall defend our home.",
				"Five hundred yils, unbowed!",
				"By blood and steel, five hundred more!",
			)
		if("zizite")
			return list(
				"I am a blade of progress.",
				"The lady my patron, and knowledge my gift.",
				"No knowledge forbidden, no truth unpursued.",
				"With a single cut I shall sever ignorance.",
				"Stagnation is death - and I refuse to die.",
				"Her word is progress, and I am her herald.",
			)
		if("noccite")
			return list(
				"I, blade of Noc! Forever illuminated.",
				"Wisdom is my guide, and knowledge my weapon.",
				"No truth unglimpsed, no mystery untouched.",
				"With a dozen cuts I shall hew ignorance.",
				"My blade sharp, and my mind sharper!",
				"His word is wisdom, and I am his chosen.",
			)
		if("almah")
			return list(
				"I am a blade of Raneshen.",
				"The sword my needle, my foes my tapestry.",
				"Swift are my moves and sharp is my blade.",
				"With a hundred cuts I shall unravel my foes.",
				"Unfazed! Unstopped! Unmatched!",
				"By sword and sorcery! My will be done!",
			)
		if("undead")
			return list(
				"Some speak of Kazengun! And others of Etrusca!",
				"But there are none that can compare to the blades of Tarichea!",
				"Indomitable! Indivisible! Invincible!",
				"With a hundred cuts, all shall be laid low!",
				"Not even the gods shall stop us!",
				"In Tarichea's name, we are unshea—",
			)
	return list(
		"I am a blade of Azuria.",
		"The sword is my voice, and war my verse.",
		"True is my strike and sharp is my edge.",
		"With a hundred cuts I shall cleanse our land of its foes.",
		"My body a weapon, and mastery my destination.",
		"By her grace, I am unsheathed.",
	)

/proc/get_phalanx_chant_text(faction)
	switch(faction)
		if("blackoak")
			return list(
				"I am a blade of Tarichea — Azuria, her name reborn!",
				"The glaive is my law! Blood my ink!",
				"Swift is my strike! Sharp is my edge!",
				"With a dozen cuts I shall hew our foe.",
				"Five hundred yils, unbowed!",
				"By blood and steel, five hundred more!",
			)
		if("zizite")
			return list(
				"I am a shield of progress.",
				"The lady my patron, and knowledge my gift.",
				"No knowledge forbidden, no truth unpursued.",
				"With a single thrust I shall pierce stagnation.",
				"Stagnation is death - and I refuse to die.",
				"Her word is progress, and I am her herald.",
			)
		if("noccite")
			return list(
				"I, spear of Noc! Forever illuminated.",
				"Wisdom is my guide, and knowledge my weapon.",
				"No truth unglimpsed, no mystery untouched.",
				"With a dozen thrusts I shall pierce ignorance.",
				"My spear fast, and my wits quicker!",
				"His word is wisdom, and I am his chosen.",
			)
		if("almah")
			return list(
				"I am a spear of Raneshen.",
				"The spear my thread, the battlefield my loom.",
				"Swift are my moves and sharp is my spear.",
				"With a hundred thrusts my foes will be laid low.",
				"Unfazed! Unstopped! Unmatched!",
				"By spear and sorcery! My will be done!",
			)
		if("undead")
			return list(
				"Some speak of Chorodiaki! And others of Vrdaqnan!",
				"But there are none that can compare to the phalanx of Tarichea!",
				"Indomitable! Immovable! Impenetrable!",
				"With a hundred thrusts, all shall be pierced!",
				"Not even the gods shall stop us!",
				"In Tarichea's name, we march for—",
			)
	return list(
		"I am a shield of Azuria.",
		"The spear is my reach, and duty my anchor.",
		"True is my strike and long is my reach.",
		"With a hundred thrusts I shall hold our foe at bay.",
		"My body a weapon, and mastery my destination.",
		"By her grace, I stand unbroken.",
	)

/proc/get_macebearer_chant_text(faction)
	switch(faction)
		if("blackoak")
			return list(
				"I am a mace of Tarichea — Azuria, her name reborn!",
				"The hammer is my law! Blood my ink!",
				"Never bowed! Never stopped!",
				"With a dozen blows I shall crush all who threaten our home.",
				"Five hundred yils, unbowed!",
				"By blood and steel, five hundred more!",
			)
		if("zizite")
			return list(
				"I am a mace of progress.",
				"The lady my patron, and knowledge my gift.",
				"No wall unbroken, no barrier unshattered.",
				"With a single blow I shall crack open stagnation.",
				"Stagnation is death - and I refuse to die.",
				"Her word is progress, and I am her hammer.",
			)
		if("noccite")
			return list(
				"I, hammer of Noc! Forever illuminated.",
				"Wisdom is my guide, and knowledge my weapon.",
				"No truth unglimpsed, no mystery untouched.",
				"With a dozen blows I shall crush ignorance.",
				"My hammer strong, and my will stronger!",
				"His word is wisdom, and I am his chosen.",
			)
		if("almah")
			return list(
				"I am a mace of Raneshen.",
				"The mace my chisel, my foes my monument.",
				"Sure are my moves and heavy is my mace.",
				"With a hundred strikes my foes will be laid low.",
				"Unfazed! Unstopped! Unmatched!",
				"By mace and sorcery! My will be done!",
			)
		if("undead")
			return list(
				"Some speak of Hammerhold! And others of Gronn!",
				"But there are none that can compare to the warriors of Tarichea!",
				"Unstoppable! Unbreakable! Unyielding!",
				"With a hundred blows, all shall be crushed!",
				"Not even the gods shall stop us!",
				"In Tarichea's name, we charge for—",
			)
	return list(
		"I am a mace of Azuria.",
		"The hammer is my word, and ruin my punctuation.",
		"Never bowed! Never stopped!",
		"With a hundred blows I shall shatter our foes to dust.",
		"My body a weapon, and conquest my destination.",
		"By her grace, I conquer!",
	)

/proc/get_preamble_closing(faction)
	switch(faction)
		if("blackoak")
			return "Hone the tradition of your people! Though the snow elves are gone, your heritage is not! As the most excellent, most long-lived of all races, it is up to you to carry on the legacy of a spellblade! Five hundred yils of martial and arcyne excellence, five hundred yils more!"
		if("zizite")
			return "Hone the knowledge of your patron! With her ascension, the ignorant cling to the old way, your goddess lies imprisoned. Her teachings are all that remains. Her followers — corrupted, seeking undeath and bones, forgetting that she, too, is the mistress of progress. With your very blade, you shall cut open the wound of the world, cauterize it, and let her light shine through! You are her herald."
		if("noccite")
			return "Hone the wisdom of your patron! With his gift, you have glimpsed the truth of the world. The old city is gone, his teachings are not. Noc has granted you the power to seize destiny into your own hands - miracles to heal the wounded, sight to see the unseen, and magicks to strike down your foes. With your blade, you shall carve a new path forward, and let his light guide the way! You are his chosen."
		if("almah")
			return "Hone the art of your people! Show the locals the fearsome reputation of the Almah. Wield your blade for coins or mastery. The end goals need not matter, only that you enjoy every bit of your dance and your foes lay dead in the end."
		if("undead")
			return "You were a blade of Tarichea. You awaken to... what? There is no archdevil, no Celestial Empire. What do you fight for? Why do you wield the blade? Every move, every cut, every thrust. Ingrained into those old bones of yours. Hands that once wielded weapons, now naught but bare bone. Why do you fight? Have you been awakened by an ancient evyl, or did you just wake up, lost, dead, yet somehow retaining your will? Why do you fight? Why do you fight? Why do you fight?"
	return "Hone the tradition of five centuries! Let not the art die with the fall of the old city! Wield your blade for justice, for profit, or for mastery! There is no wrong path, except to stray into heresy!"

#undef SPELLBLADE_CHANT_TIMEOUT
#undef SPELLBLADE_CHANT_DEFAULT
