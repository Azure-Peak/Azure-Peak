GLOBAL_DATUM_INIT(church_devotion, /datum/church_devotion, new)
GLOBAL_LIST_EMPTY(church_relic_weapons)

// List containing unique "relic weapons" for each patron.
// Does not include daggers, as templars getting two separate silver weapons each felt excessive.
// Only exception is Necra, who's normal relic weapon (flail) is already silver.
GLOBAL_LIST_INIT(church_relic_patrons, list(
	/obj/item/rogueweapon/sword/long/exe/astrata = /datum/patron/divine/astrata,
	/obj/item/rogueweapon/sword/long/undivided/absolutio = /datum/patron/divine/astrata,
	/obj/item/rogueweapon/mace/steel/holyseemace/sunburst = /datum/patron/divine/astrata,
	/obj/item/rogueweapon/sword/sabre/nockhopesh = /datum/patron/divine/noc,
	/obj/item/rogueweapon/sword/long/kriegmesser/noc = /datum/patron/divine/noc,
	/obj/item/rogueweapon/stoneaxe/battle/abyssoraxe = /datum/patron/divine/abyssor,
	/obj/item/rogueweapon/halberd/bardiche/scythe = /datum/patron/divine/dendor,
	/obj/item/rogueweapon/sword/rapier/eora = /datum/patron/divine/eora,
	/obj/item/rogueweapon/greatsword/grenz/flamberge/malum = /datum/patron/divine/malum,
	/obj/item/rogueweapon/mace/maul/grand/malum = /datum/patron/divine/malum,
	/obj/item/rogueweapon/huntingknife/idagger/steel/necra_osteotome = /datum/patron/divine/necra,
	/obj/item/rogueweapon/halberd/pestran = /datum/patron/divine/pestra,
	/obj/item/rogueweapon/sword/long/kriegmesser/pestran = /datum/patron/divine/pestra,
	/obj/item/rogueweapon/mace/goden/steel/ravox = /datum/patron/divine/ravox,
	/obj/item/rogueweapon/greatsword/grenz/flamberge/ravox = /datum/patron/divine/ravox,
	/obj/item/rogueweapon/whip/xylix = /datum/patron/divine/xylix,
))

//List determines the color that relic weapons will glow dependent on patron.
GLOBAL_LIST_INIT(church_relic_colors, list(
	/datum/patron/divine/astrata = "#FFD700",
	/datum/patron/divine/noc = "#00FFFF",
	/datum/patron/divine/abyssor = "#2946BF",
	/datum/patron/divine/dendor = "#90EE90",
	/datum/patron/divine/eora = "#FF69B4",
	/datum/patron/divine/malum = "#FF8C00",
	/datum/patron/divine/necra = "#7A36A4",
	/datum/patron/divine/pestra = "#338B36",
	/datum/patron/divine/ravox = "#FF3030",
	/datum/patron/divine/xylix = "#FFFFFF",
))

// Timer variables for various altar-related functions.
#define CHURCH_GROUNDS_TRAIT "church_sacred_grounds"
#define CHURCH_SANCTUARY_DURATION (20 MINUTES)
#define CHURCH_FAITH_INFLUENCE_BONUS 40
#define CHURCH_FAITH_INFLUENCE_DURATION (20 MINUTES)
#define CHURCH_SHEPHERD_COOLDOWN (5 MINUTES)

// Church devotion paths. Currently, there are two paths - undivided and fragmented.
// If adding a new path, give your path a unique ID and list all desired upgrades for the path within upgrade_types.
// If you want to separate upgrades within that path into several separate tabs like with fragmented, use the groups list.
/datum/church_devotion_path
	var/id
	var/name
	var/description
	var/selection_message
	var/list/upgrade_types = list()
	var/list/upgrades = list()
	var/list/groups = list()

/datum/church_devotion_path/New()
	. = ..()
	for(var/upgrade_type in upgrade_types)
		var/datum/church_devotion_upgrade/upgrade = new upgrade_type
		upgrades[upgrade.id] = upgrade

/datum/church_devotion_path/Destroy()
	for(var/id in upgrades)
		qdel(upgrades[id])
	upgrades = null
	return ..()

//Undivided path. Minor boons for the church as a whole that encourage co-operation and teamwork.
/datum/church_devotion_path/undivided
	id = "undivided"
	name = "The Ten Undivided"
	description = "Embrace the Ten Undivided and the Holy See's vision of a united faith under one banner. Unity will bring the church together as one. Receive additional support from the Holy See and boons for the pantheon as a whole."
	selection_message = "The Church embraces the Ten Undivided. Under the Holy See's banner, the faithful shall stand together as one, in unity."
	upgrade_types = list(
		/datum/church_devotion_upgrade/voice_heavens,
		/datum/church_devotion_upgrade/requisitions,
		/datum/church_devotion_upgrade/sacred_grounds_1,
		/datum/church_devotion_upgrade/sunlight_1,
		/datum/church_devotion_upgrade/voice_shepherd,
		/datum/church_devotion_upgrade/concord,
		/datum/church_devotion_upgrade/sacred_grounds_2,
		/datum/church_devotion_upgrade/sunlight_2,
		/datum/church_devotion_upgrade/voice_dead,
		/datum/church_devotion_upgrade/armaments,
		/datum/church_devotion_upgrade/sanctuary,
		/datum/church_devotion_upgrade/let_there_be_light,
	)

//Fragmented path. 10 separate group trees for each deity, with individual miracle/relic weapon upgrades for each of the ten.
//These upgrades need to be purchased separately for each deity.
/datum/church_devotion_path/fragmented
	id = "fragmented"
	name = "The Old Ways"
	description = "Reject the Holy See's political ambitions and its doctrine of unity, instead clinging to the old ways of the pantheon fragmented in ten. Support from Grenzelhoft wavers, but the influence of each patron grows stronger."
	selection_message = "The Church embraces the Old Ways. The Ten shall be honored each in their own right, and the strength of every patron shall flourish."
	groups = list(
		"astrata" = "Astrata",
		"noc" = "Noc",
		"abyssor" = "Abyssor",
		"dendor" = "Dendor",
		"eora" = "Eora",
		"malum" = "Malum",
		"necra" = "Necra",
		"pestra" = "Pestra",
		"ravox" = "Ravox",
		"xylix" = "Xylix",
	)
	var/list/patron_types = list(
		"astrata" = /datum/patron/divine/astrata,
		"noc" = /datum/patron/divine/noc,
		"abyssor" = /datum/patron/divine/abyssor,
		"dendor" = /datum/patron/divine/dendor,
		"eora" = /datum/patron/divine/eora,
		"malum" = /datum/patron/divine/malum,
		"necra" = /datum/patron/divine/necra,
		"pestra" = /datum/patron/divine/pestra,
		"ravox" = /datum/patron/divine/ravox,
		"xylix" = /datum/patron/divine/xylix,
	)
	var/list/shared_upgrade_types = list(
		/datum/church_devotion_upgrade/fragmented/miracles,
		/datum/church_devotion_upgrade/fragmented/revival,
		/datum/church_devotion_upgrade/fragmented/faith,
		/datum/church_devotion_upgrade/fragmented/arms,
		/datum/church_devotion_upgrade/fragmented/miracles_2,
		/datum/church_devotion_upgrade/fragmented/revival_2,
		/datum/church_devotion_upgrade/fragmented/faith_2,
		/datum/church_devotion_upgrade/fragmented/arms_2,
		/datum/church_devotion_upgrade/fragmented/faith_3,
		/datum/church_devotion_upgrade/fragmented/arms_3,
	)

	//Unique upgrades can go here, as well as additional upgrades.
	//Astrata and Necra have unique upgrades, so we override the regular upgrade tree.

	var/list/group_upgrade_overrides = list(
		"astrata" = list(
			"revival" = /datum/church_devotion_upgrade/fragmented/revival/astrata,
			"revival_2" = /datum/church_devotion_upgrade/fragmented/revival_2/astrata,
		),
		"necra" = list(
			"revival" = /datum/church_devotion_upgrade/fragmented/revival/necra,
			"revival_2" = /datum/church_devotion_upgrade/fragmented/revival_2/necra,
			"arms_2" = /datum/church_devotion_upgrade/fragmented/arms_2/necra,
		),
	)
	var/list/group_extra_upgrade_types = list()

/datum/church_devotion_path/fragmented/New()
	. = ..()
	for(var/group_id in groups)
		var/list/overrides = group_upgrade_overrides[group_id]
		var/list/group_types = shared_upgrade_types.Copy()
		var/list/extra_types = group_extra_upgrade_types[group_id]
		if(extra_types)
			group_types += extra_types
		for(var/upgrade_type in group_types)
			var/datum/church_devotion_upgrade/upgrade = new upgrade_type
			if(overrides && overrides[upgrade.id])
				var/override_type = overrides[upgrade.id]
				qdel(upgrade)
				upgrade = new override_type
			upgrade.group_id = group_id
			upgrade.description = replacetext(upgrade.description, "%PATRON%", groups[group_id])
			upgrade.id = "[group_id]:[upgrade.id]"
			var/list/group_prerequisites = list()
			for(var/prerequisite in upgrade.prerequisites)
				group_prerequisites += "[group_id]:[prerequisite]"
			upgrade.prerequisites = group_prerequisites
			upgrades[upgrade.id] = upgrade

//Individual upgrades for each path are defined here.
//Each of these should have a unique ID.
//Use the branch variable to decide which upgrade tree it goes inside.
//%PATRON% can be used in descriptions - it gets replaced with the relevant patron's name.
//Prerequisites, tier, and cost are fairly self-explanatory.

/datum/church_devotion_upgrade
	var/id
	var/name
	var/description
	var/tier = 1
	var/cost = 0
	var/list/prerequisites = list()
	var/group_id
	var/branch

/datum/church_devotion_upgrade/fragmented/miracles
	id = "miracles"
	branch = "Miracles"
	name = "Miracles"
	description = "Doubles %PATRON%'s potential conditional healing bonus."
	cost = 50

/datum/church_devotion_upgrade/fragmented/faith
	id = "faith"
	branch = "Faith"
	name = "Faith"
	description = "Doubles the miracle cooldown reduction bonus brought on by dominant faith for %PATRON%'s followers."
	cost = 50

/datum/church_devotion_upgrade/fragmented/revival
	id = "revival"
	branch = "Revival"
	name = "Revival"
	description = "Revival from %PATRON% no longer comes with a unique debuff. Standard revival sickness still applies."
	cost = 100

/datum/church_devotion_upgrade/fragmented/revival/astrata
	description = "Sunblessed Anastasis no longer causes blindness."

/datum/church_devotion_upgrade/fragmented/revival/necra
	description = "The revived no longer gain stress from the Toll ritual."

/datum/church_devotion_upgrade/fragmented/arms
	id = "arms"
	branch = "Arms"
	name = "Arms"
	description = "%PATRON%'s relic weapons glow with a divine light, functioning like a lamptern."
	cost = 100

/datum/church_devotion_upgrade/fragmented/miracles_2
	id = "miracles_2"
	branch = "Miracles"
	name = "Miracles II"
	description = "Replaces Divine Bolt with Divine Blast for acolytes of %PATRON%."
	tier = 2
	cost = 100
	prerequisites = list("miracles")

/datum/church_devotion_upgrade/fragmented/faith_2
	id = "faith_2"
	branch = "Faith"
	name = "Faith II"
	description = "Increases passive devotion gain for all clerics of %PATRON%."
	tier = 2
	cost = 100
	prerequisites = list("faith")

/datum/church_devotion_upgrade/fragmented/revival_2
	id = "revival_2"
	branch = "Revival"
	name = "Revival II"
	description = "Revival from %PATRON% no longer requires any consumable resources."
	tier = 2
	cost = 250
	prerequisites = list("revival")

/datum/church_devotion_upgrade/fragmented/revival_2/astrata
	description = "Sunblessed Anastasis has its cooldown halved."

/datum/church_devotion_upgrade/fragmented/revival_2/necra
	description = "The Toll ritual no longer applies Rites Expended to its caster."

/datum/church_devotion_upgrade/fragmented/arms_2
	id = "arms_2"
	branch = "Arms"
	name = "Arms II"
	description = "%PATRON%'s relic weapons are gifted with the divine power of silver."
	tier = 2
	cost = 250
	prerequisites = list("arms")

/datum/church_devotion_upgrade/fragmented/arms_2/necra
	description = "Empowers Necra's unique relic dagger, Osteotome, with the blessing of silver."

/datum/church_devotion_upgrade/fragmented/faith_3
	id = "faith_3"
	branch = "Faith"
	name = "Faith III"
	description = "For the next dae, %PATRON% gains a huge influence boost. One time use."
	tier = 3
	cost = 500
	prerequisites = list("faith_2")

/datum/church_devotion_upgrade/fragmented/arms_3
	id = "arms_3"
	branch = "Arms"
	name = "Arms III"
	description = "%PATRON%'s relic weapons set alight any non-believers who touch them."
	tier = 3
	cost = 500
	prerequisites = list("arms_2")

/datum/church_devotion_upgrade/voice_heavens
	id = "voice_heavens"
	branch = "Communication"
	name = "Voice of the Heavens"
	description = "The clergy will be notified mentally when an item is stolen from the altar."
	cost = 250

/datum/church_devotion_upgrade/requisitions
	id = "requisitions"
	branch = "Provisions"
	name = "Divine Requisitions"
	description = "Unlocks imports and support from The Holy See. Exchange divine favor for additional equipment, shipped directly to the church."
	cost = 250

/datum/church_devotion_upgrade/sacred_grounds_1
	id = "sacred_grounds_1"
	branch = "Sanctuary"
	name = "Sacred Grounds I"
	description = "Templars are emboldened while inside the church."
	cost = 250

/datum/church_devotion_upgrade/sunlight_1
	id = "sunlight_1"
	branch = "Radiance"
	name = "Glorious Sunlight I"
	description = "During the day, all Tennite clerics receive a slight increase to passive devotion generation."
	cost = 250

/datum/church_devotion_upgrade/voice_shepherd
	id = "voice_shepherd"
	branch = "Communication"
	name = "Voice of the Shepherd"
	description = "Allows the Bishop or Vicar to send mental announcements to the entire clergy."
	tier = 2
	cost = 500
	prerequisites = list("voice_heavens")

/datum/church_devotion_upgrade/concord
	id = "concord"
	branch = "Provisions"
	name = "The Divine Concord"
	description = "Allows the church to import Rings of Communion, which grant access to the church's SCOMline."
	tier = 2
	cost = 500
	prerequisites = list("requisitions")

/datum/church_devotion_upgrade/sacred_grounds_2
	id = "sacred_grounds_2"
	branch = "Sanctuary"
	name = "Sacred Grounds II"
	description = "All church roles feel emboldened while inside the church."
	tier = 2
	cost = 500
	prerequisites = list("sacred_grounds_1")

/datum/church_devotion_upgrade/sunlight_2
	id = "sunlight_2"
	branch = "Radiance"
	name = "Glorious Sunlight II"
	description = "During the day, all Tennites feel safer beneath Astrata's sun, their mood lightened."
	tier = 2
	cost = 500
	prerequisites = list("sunlight_1")

/datum/church_devotion_upgrade/voice_dead
	id = "voice_dead"
	branch = "Communication"
	name = "Voice of the Dead"
	description = "When a member of the church dies, the entire clergy will be notified. No location attached."
	tier = 3
	cost = 750
	prerequisites = list("voice_shepherd")

/datum/church_devotion_upgrade/armaments
	id = "armaments"
	branch = "Provisions"
	name = "Divine Armaments"
	description = "Allows weapons and armor to be imported from Grenzelhoft in exchange for divine favor."
	tier = 3
	cost = 750
	prerequisites = list("concord")

/datum/church_devotion_upgrade/sanctuary
	id = "sanctuary"
	branch = "Sanctuary"
	name = "Declare Sanctuary"
	description = "For the next dae, the church's halls shall be sanctified against dark influences. Heretics shall find themselves greatly weakened within, and no inhumen miracle shall be permitted upon its grounds. One time use."
	tier = 3
	cost = 1000
	prerequisites = list("sacred_grounds_2")

/datum/church_devotion_upgrade/let_there_be_light
	id = "let_there_be_light"
	branch = "Radiance"
	name = "LET THERE BE LIGHT!"
	description = "Cast away the darkness and beckon Astrata's sun to rise. At night, immediately brings forth the next dawn and ends any forced night-time. One time use."
	tier = 3
	cost = 1000
	prerequisites = list("sunlight_2")

/datum/church_devotion
	var/list/paths = list()
	var/datum/church_devotion_path/selected_path
	var/list/purchased = list()
	var/list/sanctuary_affected = list()
	var/list/grounds_affected = list()
	var/sanctuary_until = 0
	var/sanctuary_timer
	var/list/faith_influence_storytellers = list()
	var/list/faith_influence_timers = list()

/datum/church_devotion/New()
	. = ..()
	for(var/path_type in subtypesof(/datum/church_devotion_path))
		var/datum/church_devotion_path/path = new path_type
		paths[path.id] = path

/datum/church_devotion/Destroy()
	UnregisterSignal(SSdcs, list(COMSIG_GLOB_MOB_DEATH, COMSIG_GLOB_ROLE_CONVERTED))
	if(sanctuary_timer)
		deltimer(sanctuary_timer)
	for(var/group_id in faith_influence_storytellers.Copy())
		end_faith_influence(group_id)
	for(var/mob/living/affected as anything in sanctuary_affected)
		if(!QDELETED(affected))
			affected.remove_status_effect(/datum/status_effect/debuff/church_sanctuary)
	sanctuary_affected = null
	for(var/mob/living/member as anything in grounds_affected)
		if(!QDELETED(member))
			REMOVE_TRAIT(member, TRAIT_SACRED_GROUNDS, CHURCH_GROUNDS_TRAIT)
			member.remove_status_effect(/datum/status_effect/buff/sacred_grounds)
	grounds_affected = null
	for(var/id in paths)
		qdel(paths[id])
	paths = null
	selected_path = null
	return ..()

/datum/church_devotion/proc/select_path(path_id, mob/user)
	if(!istext(path_id))
		to_chat(user, span_warning("That path cannot be chosen."))
		return FALSE
	var/datum/church_devotion_path/path = paths[path_id]
	if(selected_path || !path)
		to_chat(user, span_warning("That path cannot be chosen. The Church's choice is permanent."))
		return FALSE
	selected_path = path
	if(path.selection_message)
		var/list/recipients = list()
		for(var/mob/living/carbon/human/member in GLOB.human_list)
			if(is_church_member(member))
				recipients += member
		notify_church_upgrade(recipients, path.selection_message)
	return TRUE

/datum/church_devotion/proc/purchase(upgrade_id, mob/user)
	if(!istext(upgrade_id))
		to_chat(user, span_warning("That upgrade is unavailable."))
		return FALSE
	var/datum/church_devotion_upgrade/upgrade = selected_path?.upgrades[upgrade_id]
	if(!upgrade || (upgrade_id in purchased))
		to_chat(user, span_warning("That upgrade is unavailable."))
		return FALSE
	for(var/prerequisite in upgrade.prerequisites)
		if(!(prerequisite in purchased))
			to_chat(user, span_warning("The prerequisites for this upgrade have not been met."))
			return FALSE
	if(upgrade_id == "let_there_be_light" && selected_path.id == "undivided" && GLOB.tod != "night")
		to_chat(user, span_warning("The sun can only be raised during the night."))
		return FALSE
	var/datum/patron/fragmented_patron
	var/datum/storyteller/faith_storyteller
	var/is_arms_upgrade = istype(upgrade, /datum/church_devotion_upgrade/fragmented/arms) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/arms_2) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/arms_3)
	var/is_revival_upgrade = istype(upgrade, /datum/church_devotion_upgrade/fragmented/revival) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/revival_2)
	var/is_miracles_upgrade = istype(upgrade, /datum/church_devotion_upgrade/fragmented/miracles) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/miracles_2)
	if(selected_path.id == "fragmented" && (is_arms_upgrade || is_revival_upgrade || is_miracles_upgrade || istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith_2) || istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith_3)))
		var/datum/church_devotion_path/fragmented/fragmented_path = selected_path
		fragmented_patron = GLOB.patronlist[fragmented_path.patron_types[upgrade.group_id]]
		if(!fragmented_patron)
			to_chat(user, span_warning("This patron's devotion is unavailable."))
			return FALSE
		if(istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith_3))
			faith_storyteller = SSgamemode.storytellers[fragmented_patron.storyteller]
			if(!faith_storyteller || QDELETED(faith_storyteller))
				to_chat(user, span_warning("This patron's influence is unavailable."))
				return FALSE
	if(!GLOB.church_favor.spend(upgrade.cost))
		to_chat(user, span_warning("The Church does not have enough divine favor."))
		return FALSE
	purchased += upgrade_id
	if(is_arms_upgrade)
		for(var/obj/item/rogueweapon/relic as anything in GLOB.church_relic_weapons)
			if(relic.church_relic_patron == fragmented_patron.type)
				update_relic(relic)
	if(istype(upgrade, /datum/church_devotion_upgrade/fragmented/miracles_2))
		for(var/mob/living/carbon/human/acolyte in get_patron_role_recipients(fragmented_patron, "Acolyte"))
			update_acolyte_divine_spell(acolyte)
	if(fragmented_patron && (is_miracles_upgrade || is_revival_upgrade || istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith)))
		for(var/mob/living/carbon/human/member in GLOB.human_list)
			if(member.patron?.type == fragmented_patron.type)
				member.update_mob_action_buttons(UPDATE_BUTTON_NAME)
	if(selected_path.id == "undivided")
		switch(upgrade_id)
			if("voice_shepherd")
				for(var/mob/living/carbon/human/bishop in GLOB.human_list)
					if(bishop.job == "Bishop")
						grant_shepherd_verb(bishop)
				grant_shepherd_verb(GLOB.church_election.vicar_body)
			if("voice_dead")
				if(!sanctuary_until)
					RegisterSignal(SSdcs, COMSIG_GLOB_MOB_DEATH, PROC_REF(on_church_member_death))
			if("sacred_grounds_1", "sacred_grounds_2")
				if(upgrade_id == "sacred_grounds_1")
					RegisterSignal(SSdcs, COMSIG_GLOB_ROLE_CONVERTED, PROC_REF(on_sacred_grounds_role_converted))
				for(var/mob/living/carbon/human/member as anything in GLOB.human_list)
					update_sacred_grounds_member(member)
			if("sanctuary")
				sanctuary_until = world.time + CHURCH_SANCTUARY_DURATION
				sanctuary_timer = addtimer(CALLBACK(src, PROC_REF(end_sanctuary)), CHURCH_SANCTUARY_DURATION, TIMER_STOPPABLE)
				if(!has_undivided_upgrade("voice_dead"))
					RegisterSignal(SSdcs, COMSIG_GLOB_MOB_DEATH, PROC_REF(on_church_member_death))
				update_sanctuary_mobs()
				priority_announce(
					"The Church of the Ten has been declared a holy sanctuary, beyond the reach of the Ascendant's corruption. Let its halls be a place of refuge from their wicked influence, where their followers are weakened and the powers of their false gods are denied.",
					"The Church Declares Sanctuary",
					'sound/misc/bell.ogg',
				)
			if("let_there_be_light")
				raise_the_sun()
		notify_undivided_upgrade(upgrade_id)
	else if(fragmented_patron)
		if(is_arms_upgrade)
			switch(upgrade.tier)
				if(1)
					notify_patron_role(fragmented_patron, "Templar", "The relic weapons of [fragmented_patron.name] now shine with divine light.")
				if(2)
					notify_patron_role(fragmented_patron, "Templar", "The relic weapons of [fragmented_patron.name] now take on the power of silver.")
				if(3)
					notify_patron_role(fragmented_patron, "Templar", "The relic weapons of [fragmented_patron.name] will now reject those who do not share your faith.")
		else if(is_revival_upgrade)
			if(fragmented_patron.type == /datum/patron/divine/astrata)
				var/message = upgrade.tier == 1 ? "Astrata's Sunblessed Anastasis no longer causes blindness." : "Astrata's Sunblessed Anastasis can be called upon twice as often."
				notify_patron_followers(fragmented_patron, message)
			else if(fragmented_patron.type == /datum/patron/divine/necra)
				var/message = upgrade.tier == 1 ? "The revived no longer gain stress from Necra's Toll." : "Necra's Toll no longer applies Rites Expended to its caster."
				notify_patron_role(fragmented_patron, "Acolyte", message)
			else if(upgrade.tier == 1)
				notify_patron_role(fragmented_patron, "Acolyte", "Your devotion to [fragmented_patron.name] strengthens. Revivals are much less taxxing on the subject.")
			else
				notify_patron_role(fragmented_patron, "Acolyte", "Your devotion to [fragmented_patron.name] strengthens. Your revival miracles no longer require any consumable resources.")
		else if(is_miracles_upgrade)
			if(upgrade.tier == 1)
				notify_patron_clerics(fragmented_patron, "Your healing miracles draw greater strength from the blessings of [fragmented_patron.name].")
			else
				var/message = "Acolytes devoted to [fragmented_patron.name] can now call upon Divine Blast in place of Divine Bolt."
				notify_patron_role(fragmented_patron, "Acolyte", message)
				notify_patron_role(fragmented_patron, "Bishop", message)
		else if(istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith_3))
			faith_storyteller.bonus_points += CHURCH_FAITH_INFLUENCE_BONUS
			faith_influence_storytellers[upgrade.group_id] = faith_storyteller
			faith_influence_timers[upgrade.group_id] = addtimer(CALLBACK(src, PROC_REF(end_faith_influence), upgrade.group_id), CHURCH_FAITH_INFLUENCE_DURATION, TIMER_STOPPABLE)
			notify_church_upgrade(GLOB.clients, "Something unfamiliar stirs. [fragmented_patron.name]'s influence in the realm grows.")
		else if(istype(upgrade, /datum/church_devotion_upgrade/fragmented/faith_2))
			notify_patron_clerics(fragmented_patron, "Your devotion to [fragmented_patron.name] flows more freely.")
		else
			notify_patron_clerics(fragmented_patron, "Your connection to [fragmented_patron.name] strengthens when your faith is dominant.")
	return TRUE

/datum/church_devotion/proc/notify_undivided_upgrade(upgrade_id)
	var/message
	switch(upgrade_id)
		if("requisitions")
			message = "The clergy can now import goods from the Holy See."
		if("concord")
			message = "The clergy can now import Rings of Communion from the Holy See."
		if("armaments")
			message = "The clergy can now import armor and weapons from the Holy See."
		if("sacred_grounds_1")
			message = "A divine blessing has been cast upon the church. You feel emboldened within the Church's walls."
		if("sacred_grounds_2")
			message = "A divine blessing has been cast upon the church. The entire clergy is emboldened within the Church's walls."
		if("sunlight_1")
			message = "Your devotion feels stronger beneath the light of the sun."
	if(!message)
		return

	var/list/recipients = list()
	for(var/mob/living/carbon/human/member in GLOB.human_list)
		if(!member.client)
			continue
		if(upgrade_id == "sunlight_1")
			if(!member.devotion || !istype(member.devotion.patron, /datum/patron/divine))
				continue
		else if(upgrade_id == "sacred_grounds_1")
			if(member.job != "Templar")
				continue
		else if(!is_church_member(member))
			continue
		recipients += member
	notify_church_upgrade(recipients, message)

/datum/church_devotion/proc/end_faith_influence(group_id)
	if(!(group_id in faith_influence_storytellers))
		return
	var/datum/storyteller/storyteller = faith_influence_storytellers[group_id]
	if(storyteller && !QDELETED(storyteller))
		storyteller.bonus_points -= CHURCH_FAITH_INFLUENCE_BONUS
	if(faith_influence_timers[group_id])
		deltimer(faith_influence_timers[group_id])
	faith_influence_timers -= group_id
	faith_influence_storytellers -= group_id

/datum/church_devotion/proc/notify_patron_clerics(datum/patron/patron, message)
	var/list/recipients = list()
	for(var/mob/living/carbon/human/member in GLOB.human_list)
		if(member.devotion && member.patron?.type == patron.type)
			recipients += member
	notify_church_upgrade(recipients, message)

/datum/church_devotion/proc/notify_patron_followers(datum/patron/patron, message)
	var/list/recipients = list()
	for(var/mob/living/member in GLOB.mob_list)
		if(member.patron?.type == patron.type)
			recipients += member
	notify_church_upgrade(recipients, message)

/datum/church_devotion/proc/get_patron_role_recipients(datum/patron/patron, role)
	var/list/recipients = list()
	for(var/mob/living/carbon/human/member in GLOB.human_list)
		if(member.job == role && member.patron?.type == patron.type)
			recipients += member
	return recipients

/datum/church_devotion/proc/notify_patron_role(datum/patron/patron, role, message)
	notify_church_upgrade(get_patron_role_recipients(patron, role), message)

/datum/church_devotion/proc/notify_church_upgrade(list/recipients, message)
	to_chat(recipients, span_honeyyellow(message))
	for(var/recipient as anything in recipients)
		play_church_chime(recipient)

/datum/church_devotion/proc/play_church_chime(recipient)
	var/client/player = CLIENT_FROM_VAR(recipient)
	if(!player)
		return
	var/volume = 75
	if(player.prefs)
		volume *= player.prefs.mastervol * 0.01
	SEND_SOUND(player, sound('sound/magic/chime.ogg', volume = volume))

/datum/church_devotion/proc/raise_the_sun()
	GLOB.todoverride = null
	var/dawn_time = SSnightshift.nightshift_dawn_start + 1
	SSticker.gametime_offset += (dawn_time - station_time() + 24 HOURS) % (24 HOURS)
	settod()
	SSnightshift.current_tod = GLOB.tod
	SSnightshift.update_nightshift()
	SSoutdoor_effects.get_time_of_day()
	for(var/atom/movable/screen/fullscreen/lighting_backdrop/sunlight/sunlight in SSoutdoor_effects.sunlighting_planes)
		animate(sunlight, color = SSoutdoor_effects.picked_color, time = 0)
	priority_announce(
		"By the will of the Ten, the darkness shall recede and Astrata's sun shall once more rise. Bask in Her glorious light, and let Her presence stand firm against the evils of this realm.",
		"Let There Be Light",
		'sound/misc/bell.ogg',
	)

/datum/church_devotion/proc/end_sanctuary()
	sanctuary_until = 0
	if(!has_undivided_upgrade("voice_dead"))
		UnregisterSignal(SSdcs, COMSIG_GLOB_MOB_DEATH)
	if(sanctuary_timer)
		deltimer(sanctuary_timer)
		sanctuary_timer = null
	for(var/mob/living/affected as anything in sanctuary_affected.Copy())
		if(!QDELETED(affected))
			update_sanctuary_mob(affected, get_area(affected))
		else
			sanctuary_affected -= affected
	priority_announce(
		"The divine ward upon the Church of the Ten fades, and its sanctuary is no more. The halls once shielded from the Ascendant's corruption are once again made vulnerable.",
		"The Church's Sanctuary Ends",
		'sound/misc/bell.ogg',
	)

/datum/church_devotion/proc/update_sanctuary_mobs()
	for(var/mob/living/affected as anything in sanctuary_affected.Copy())
		if(QDELETED(affected))
			sanctuary_affected -= affected
	for(var/mob/living/living_mob as anything in GLOB.mob_living_list)
		var/area/current_area = get_area(living_mob)
		if(istype(current_area, /area/rogue/indoors/town/church) || (living_mob in sanctuary_affected))
			update_sanctuary_mob(living_mob, current_area)

/datum/church_devotion/proc/update_sanctuary_movable(atom/movable/moving, area/new_area)
	if(!has_undivided_upgrade("sacred_grounds_1") || (!isliving(moving) && !length(moving.contents)))
		return
	for(var/mob/living/living_mob as anything in moving.GetAllContents(/mob/living))
		update_sanctuary_mob(living_mob, new_area)

/datum/church_devotion/proc/on_sacred_grounds_role_converted(datum/source, mob/living/carbon/human/recruiter, mob/living/carbon/human/recruit, new_role)
	SIGNAL_HANDLER
	update_sacred_grounds_member(recruit)
	if(sanctuary_until)
		update_sanctuary_mob(recruit, get_area(recruit))

/datum/church_devotion/proc/update_sacred_grounds_member(mob/living/carbon/human/member)
	if((member.job == "Templar" && has_undivided_upgrade("sacred_grounds_1")) || (is_church_member(member) && has_undivided_upgrade("sacred_grounds_2")))
		ADD_TRAIT(member, TRAIT_SACRED_GROUNDS, CHURCH_GROUNDS_TRAIT)
	else
		REMOVE_TRAIT(member, TRAIT_SACRED_GROUNDS, CHURCH_GROUNDS_TRAIT)
	update_sacred_grounds(member, get_area(member))

/datum/church_devotion/proc/update_sacred_grounds(mob/living/living_mob, area/current_area)
	var/grounds_tier = 0
	if(living_mob.stat != DEAD && istype(current_area, /area/rogue/indoors/town/church) && HAS_TRAIT(living_mob, TRAIT_SACRED_GROUNDS) && has_undivided_upgrade("sacred_grounds_1"))
		grounds_tier = has_undivided_upgrade("sacred_grounds_2") ? 2 : 1
	var/datum/status_effect/buff/sacred_grounds/grounds = living_mob.has_status_effect(/datum/status_effect/buff/sacred_grounds)
	if(grounds && grounds.tier != grounds_tier)
		living_mob.remove_status_effect(/datum/status_effect/buff/sacred_grounds)
		grounds = null
	if(grounds_tier && !grounds)
		living_mob.apply_status_effect(/datum/status_effect/buff/sacred_grounds, grounds_tier)
	if(grounds_tier || HAS_TRAIT_FROM(living_mob, TRAIT_SACRED_GROUNDS, CHURCH_GROUNDS_TRAIT))
		grounds_affected |= living_mob
	else
		grounds_affected -= living_mob

/datum/church_devotion/proc/update_sanctuary_mob(mob/living/living_mob, area/current_area)
	var/in_church = istype(current_area, /area/rogue/indoors/town/church) && living_mob.stat != DEAD
	update_sacred_grounds(living_mob, current_area)
	var/sanctuary_active = sanctuary_until && world.time < sanctuary_until
	var/is_inhumen_worshipper = istype(living_mob.patron, /datum/patron/inhumen)
	var/is_excommunicated = GLOB.excommunicated_players.Find(living_mob.real_name) != 0
	var/affected_by_sanctuary = in_church && sanctuary_active && (is_inhumen_worshipper || is_excommunicated)
	if(affected_by_sanctuary)
		if(!living_mob.has_status_effect(/datum/status_effect/debuff/church_sanctuary))
			living_mob.apply_status_effect(/datum/status_effect/debuff/church_sanctuary)
		sanctuary_affected |= living_mob
	else
		living_mob.remove_status_effect(/datum/status_effect/debuff/church_sanctuary)
		sanctuary_affected -= living_mob

/datum/church_devotion/proc/blocks_inhumen_miracles(mob/living/caster)
	if(!caster || !sanctuary_until || world.time >= sanctuary_until)
		return FALSE
	if(!istype(get_area(caster), /area/rogue/indoors/town/church))
		return FALSE
	return istype(caster.patron, /datum/patron/inhumen)

/datum/church_devotion/proc/is_inhumen_patron_miracle(spell_type)
	var/list/inhumen_patrons = GLOB.patrons_by_faith[/datum/faith/inhumen]
	for(var/patron_type in inhumen_patrons)
		var/datum/patron/patron = inhumen_patrons[patron_type]
		if(spell_type in patron.miracles)
			return TRUE
	return FALSE

/area/rogue/indoors/town/church/Entered(atom/movable/arrived, atom/oldloc)
	. = ..()
	GLOB.church_devotion?.update_sanctuary_movable(arrived, src)

/area/rogue/indoors/town/church/Exited(atom/movable/gone, atom/newloc)
	. = ..()
	GLOB.church_devotion?.update_sanctuary_movable(gone, get_area(newloc))

/datum/church_devotion/proc/has_undivided_upgrade(upgrade_id)
	return selected_path?.id == "undivided" && (upgrade_id in purchased)

/datum/church_devotion/proc/has_fragmented_upgrade(datum/patron/patron, upgrade_id)
	if(!patron || selected_path?.id != "fragmented")
		return FALSE
	var/datum/church_devotion_path/fragmented/fragmented_path = selected_path
	for(var/group_id in fragmented_path.patron_types)
		if(fragmented_path.patron_types[group_id] == patron.type)
			return "[group_id]:[upgrade_id]" in purchased
	return FALSE

/datum/church_devotion/proc/update_acolyte_divine_spell(mob/living/carbon/human/acolyte)
	if(acolyte.job != "Acolyte" || !acolyte.mind)
		return
	var/datum/mind/mind = acolyte.mind
	var/datum/action/cooldown/spell/projectile/divine_bolt/bolt = mind.get_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)
	var/datum/action/cooldown/spell/projectile/divine_blast/blast = mind.get_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)
	var/upgrade_active = has_fragmented_upgrade(acolyte.patron, "miracles_2")
	var/datum/action/cooldown/spell/old_spell
	var/datum/action/cooldown/spell/new_spell
	if(upgrade_active && bolt)
		old_spell = bolt
		if(!blast)
			blast = new
			blast.church_replaces_divine_bolt = TRUE
			new_spell = blast
	else if(!upgrade_active && blast && blast.church_replaces_divine_bolt)
		old_spell = blast
		if(!bolt)
			new_spell = new /datum/action/cooldown/spell/projectile/divine_bolt
	if(!old_spell)
		return
	mind.sync_spell_list_to_actions()
	var/old_index = mind.spell_list.Find(old_spell)
	var/remaining_cooldown = max(old_spell.next_use_time - world.time, 0)
	if(new_spell)
		new_spell.next_use_time = old_spell.next_use_time
	mind.RemoveSpell(old_spell)
	if(new_spell)
		mind.AddSpell(new_spell)
		if(new_spell in mind.spell_list)
			if(remaining_cooldown)
				new_spell.StartCooldownSelf(remaining_cooldown)
			mind.spell_list -= new_spell
			mind.spell_list.Insert(old_index, new_spell)
			mind.rebuild_action_order()

/datum/church_devotion/proc/update_relic(obj/item/rogueweapon/relic)
	var/datum/patron/patron = GLOB.patronlist[relic.church_relic_patron]
	if(!patron)
		return
	if(has_fragmented_upgrade(patron, "arms") && !relic.church_relic_light)
		var/relic_color = "[GLOB.church_relic_colors[patron.type]]CC"
		relic.add_filter("church_relic_outline", 2, list("type" = "outline", "color" = relic_color, "size" = 1))
		relic.church_relic_light = new(relic.loc, relic_color, 3, 1)
		relic.RegisterSignal(relic, COMSIG_MOVABLE_MOVED, TYPE_PROC_REF(/obj/item/rogueweapon, move_church_relic_light))
		relic.move_church_relic_light()
	if(has_fragmented_upgrade(patron, "arms_2"))
		relic.is_silver = TRUE
		var/datum/component/silverbless/blessing = relic.GetComponent(/datum/component/silverbless)
		if(blessing)
			blessing.silver_type |= SILVER_TENNITE
		else
			relic.AddComponent(/datum/component/silverbless, BLESSING_NONE, SILVER_TENNITE)
	if(has_fragmented_upgrade(patron, "arms_3") && !relic.church_relic_guarded)
		relic.RegisterSignal(relic, COMSIG_ITEM_EQUIPPED, TYPE_PROC_REF(/obj/item/rogueweapon, on_church_relic_equipped))
		relic.church_relic_guarded = TRUE
		if(isliving(relic.loc))
			var/mob/living/holder = relic.loc
			if(holder.is_holding(relic))
				relic.reject_church_relic_holder(holder)

/obj/effect/dummy/lighting_obj/church_relic
	light_flags = LIGHT_ATTACHED

/datum/church_devotion/proc/grant_shepherd_verb(mob/living/carbon/human/head)
	var/verb_path = /mob/living/carbon/human/proc/voice_of_the_shepherd
	if(!head || !has_undivided_upgrade("voice_shepherd") || !has_church_head_authority(head) || (verb_path in head.verbs))
		return
	add_verb(head, verb_path)
	if(GLOB.church_election.is_vicar(head))
		GLOB.church_election.granted_verbs += verb_path

/proc/is_church_member(mob/member)
	return ishuman(member) && (member.job in GLOB.church_positions)

/datum/church_devotion/proc/notify_clergy(message)
	for(var/mob/living/carbon/human/member in GLOB.human_list)
		if(member.stat != DEAD && is_church_member(member))
			to_chat(member, span_honeyyellow(message))
			if(member.client)
				var/volume = 75
				if(member.client.prefs)
					volume *= member.client.prefs.mastervol * 0.01
				SEND_SOUND(member, sound('sound/magic/mindlink.ogg', volume = volume))

/datum/church_devotion/proc/on_church_member_death(datum/source, mob/living/deceased, gibbed)
	SIGNAL_HANDLER
	if(sanctuary_until && (deceased in sanctuary_affected))
		update_sanctuary_mob(deceased, get_area(deceased))
	if(!has_undivided_upgrade("voice_dead") || !is_church_member(deceased) || !deceased.mind)
		return
	notify_clergy("You can feel the life force of [html_encode(deceased.real_name)] fade away...")

/datum/church_devotion/proc/can_use_shepherd(mob/living/carbon/human/user)
	if(!user || user.stat != CONSCIOUS || !user.mind || !has_undivided_upgrade("voice_shepherd") || !has_church_head_authority(user) || !(/mob/living/carbon/human/proc/voice_of_the_shepherd in user.verbs))
		if(user)
			to_chat(user, span_warning("You no longer have authority to do this."))
		return FALSE
	if(!COOLDOWN_FINISHED(user, church_shepherd))
		to_chat(user, span_warning("You must wait before using the Voice of the Shepherd again."))
		return FALSE
	return TRUE

/datum/church_devotion/proc/send_shepherd_message(mob/living/carbon/human/user, message)
	if(!can_use_shepherd(user) || !istext(message))
		return FALSE
	var/sanitized_message = trim(copytext(sanitize(message), 1, MAX_MESSAGE_LEN))
	if(!sanitized_message)
		return FALSE
	COOLDOWN_START(user, church_shepherd, CHURCH_SHEPHERD_COOLDOWN)
	user.log_talk(sanitized_message, LOG_SAY, tag="Voice of the Shepherd")
	notify_clergy("The voice of the shepherd echos through your mind: [sanitized_message]")
	return TRUE

/mob/living/carbon/human/proc/voice_of_the_shepherd()
	set name = "Voice of the Shepherd"
	set category = "RoleUnique.Priest"

	if(!GLOB.church_devotion.can_use_shepherd(src))
		return
	visible_message(span_cult("[src] whispers a divine chant beneath their breath."))
	var/message = input(src, "Send a message to the clergy.", "Voice of the Shepherd") as text|null
	if(!isnull(message))
		GLOB.church_devotion.send_shepherd_message(src, message)

/datum/church_devotion/proc/get_ui_data()
	var/list/path_data = list()
	for(var/id in paths)
		var/datum/church_devotion_path/path = paths[id]
		path_data += list(list("id" = path.id, "name" = path.name, "description" = path.description))
	var/list/upgrade_data = list()
	var/list/group_data = list()
	if(selected_path)
		for(var/group_id in selected_path.groups)
			group_data += list(list("id" = group_id, "name" = selected_path.groups[group_id]))
		for(var/id in selected_path.upgrades)
			var/datum/church_devotion_upgrade/upgrade = selected_path.upgrades[id]
			var/list/requirements = list()
			var/unlocked = TRUE
			for(var/prerequisite in upgrade.prerequisites)
				var/datum/church_devotion_upgrade/required = selected_path.upgrades[prerequisite]
				requirements += required ? required.name : prerequisite
				if(!(prerequisite in purchased))
					unlocked = FALSE
			upgrade_data += list(list(
				"id" = upgrade.id,
				"group_id" = upgrade.group_id,
				"branch" = upgrade.branch,
				"name" = upgrade.name,
				"description" = upgrade.description,
				"tier" = upgrade.tier,
				"cost" = upgrade.cost,
				"requirements" = requirements,
				"prerequisite_ids" = upgrade.prerequisites,
				"unlocked" = unlocked,
				"purchased" = (upgrade.id in purchased),
			))
	return list(
		"paths" = path_data,
		"selected_path" = selected_path?.id,
		"selected_name" = selected_path?.name,
		"groups" = group_data,
		"upgrades" = upgrade_data,
	)

#undef CHURCH_GROUNDS_TRAIT
#undef CHURCH_SANCTUARY_DURATION
#undef CHURCH_FAITH_INFLUENCE_BONUS
#undef CHURCH_FAITH_INFLUENCE_DURATION
#undef CHURCH_SHEPHERD_COOLDOWN
