GLOBAL_LIST_EMPTY(fey_vessels)

/datum/virtue/utility/noble
	name = "Nobility"
	desc = "By birth, blade or brain, I am noble known to the royalty of these lands, and have all the benefits associated with it. I've cleverly stashed away a healthy amount of coinage, alongside a familial heirloom."
	ui_fa_icon = "crown"
	restricted = TRUE
	max_choices = 1
	races = list(/datum/species/construct, /datum/species/dullahan)
	added_traits = list(TRAIT_NOBLE, TRAIT_EXPERT_HUNTER)
	added_skills = list(list(/datum/skill/misc/reading, 1, 6))
	added_stashed_items = list("Hefty Coinpurse" = /obj/item/storage/belt/rogue/pouch/coins/virtuepouch)
	choice_costs = list(0)
	extra_choices = list(
		"Gold Ring" = /obj/item/clothing/ring/gold/triumph,										//Golden Ring, Ornate
		"Golden Circlet" = /obj/item/clothing/head/roguetown/circlet/triumph,						//Golden Circlet, Ornate
		"Heirloom Amulet" = /obj/item/clothing/neck/roguetown/ornateamulet/noble,					//Golden Amulet
		"Silver Scabbard" = /obj/item/rogueweapon/scabbard/sword/noble,							//Decorated Scabbard, Silver
		"Silver Sheath" = /obj/item/rogueweapon/scabbard/sheath/noble,								//Decorated Sheath, Silver
		"Golden Psycross" = /obj/item/clothing/neck/roguetown/psicross/g/triumph,					//Golden Psycross, Ornate
		"Golden Astratan Psycross" = /obj/item/clothing/neck/roguetown/psicross/astrata/g/triumph, //Golden Astratan Amulet, Ornate
		"Golden Signet Ring" = /obj/item/clothing/ring/signet/triumph,								//Golden Signet Ring, Ornate
		"Gilded Dress Shirt" = /obj/item/clothing/suit/roguetown/shirt/dress/royal/prince,			//Gilded Dress Shirt
		"Pristine Dress" = /obj/item/clothing/suit/roguetown/shirt/dress/royal/princess,			//Pristine Dress
		"Royal Sleeves" = /obj/item/clothing/wrists/roguetown/royalsleeves,						//Royal Sleeves
		"Golden Halfmask" = /obj/item/clothing/mask/rogue/lordmask/triumph,						//Golden Halfmask, Ornate
		"Golden Mask" = /obj/item/clothing/mask/rogue/facemask/goldmask/triumph,					//Golden Mask, Ornate
		"Crestless Golden Mask" = /obj/item/clothing/mask/rogue/facemask/goldmaskc/triumph,		//Crestless Golden Mask, Ornate
		"Lordly Cloak" = /obj/item/clothing/cloak/lordcloak,										//Lordly Cloak
		"Ladylike Cloak" = /obj/item/clothing/cloak/lordcloak/ladycloak,							//Ladylike Cloak
		"Golden Scabbard" = /obj/item/rogueweapon/scabbard/sword/royal,							//Decorated Scabbard, Golden
		"Golden Sheath" = /obj/item/rogueweapon/scabbard/sheath/royal,								//Decorated Sheath, Golden
		"Golden Dorpel Ring" = /obj/item/clothing/ring/diamond/triumph,								//Golden Dorpel Ring, Ornate
		"Jade Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/jade,					//Gem Circlets, same as noble adventurer
		"Amber Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/amber,
		"Shell Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/shell,
		"Rosestone Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/rose,
		"Cerulite Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/turq,
		"Onyxa Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/onyxa,
		"Heartstone Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/coral,
		"Opal Circlet"	= /obj/item/clothing/head/roguetown/circlet/carvedgem/opal
	)


/datum/virtue/utility/noble/apply_to_human(mob/living/carbon/human/recipient)
	for(var/choice in picked_choices)
		if(ispath(extra_choices[choice], /obj/item))
			recipient.mind?.special_items[choice] = extra_choices[choice]
	if(HAS_TRAIT(recipient, TRAIT_OUTLAW))
		return
	SSeconomy.register_estate(recipient, NOBLE_RANK_GENTRY)

#define NOTABLE_RESIDENCY "Residency"
#define NOTABLE_SHREWD "Shrewd Lyfestyle"

/datum/virtue/utility/notable
	name = "Well Off"
	desc = "Fate or effort had blessed my lyfe with spoils, natural or earned."
	ui_fa_icon = "coins"
	max_choices = 2
	choice_costs = list(0, 8)
	stackable = FALSE
	extra_choices = list(	//These are so individually bespoke it's not even worth assoc listing them, all are snowflaked in the application proc instead.
		NOTABLE_SHREWD,
		NOTABLE_RESIDENCY,
	)
	choice_tooltips = list(
		NOTABLE_SHREWD = "I've managed to secure a Meister account and a lump sum within it. Grants Secular Appraise -- a spell that allows you to tell how much wealth someone has on them, and in their Meister.",
		NOTABLE_RESIDENCY = "I am a Resident of Azure Peak, with access to one of its buildings all to myself.",
	)

/datum/virtue/utility/notable/apply_to_human(mob/living/carbon/human/recipient)
	if(!triumph_check(recipient))
		return
	for(var/choice in picked_choices)
		switch(choice)
			if(NOTABLE_SHREWD)
				ADD_TRAIT(recipient, TRAIT_SEEPRICES, TRAIT_VIRTUE)
				recipient.mind?.AddSpell(new /obj/effect/proc_holder/spell/invoked/appraise/secular)
				if(HAS_TRAIT(recipient, TRAIT_OUTLAW))
					recipient.mind?.special_items["Weighty Coinpurse"] = /obj/item/storage/belt/rogue/pouch/coins/virtuepouch
				else
					if(!SStreasury.has_account(recipient))
						SStreasury.create_bank_account(recipient)
					if(SStreasury.generate_money_account(rand(80, 120), recipient))
						record_round_statistic(STATS_MAMMONS_DEPOSITED, rand(80, 120))
			if(NOTABLE_RESIDENCY)
				ADD_TRAIT(recipient, TRAIT_RESIDENT, TRAIT_VIRTUE)
				ADD_TRAIT(recipient, TRAIT_WELLKNOWN, TRAIT_VIRTUE)
				if(recipient.mind)
					for(var/X in (GLOB.peasant_positions + GLOB.burgher_positions + GLOB.retinue_positions + GLOB.garrison_positions + GLOB.noble_positions + GLOB.inquisition_positions))
						for(var/datum/mind/MF in get_minds(X))
							recipient.mind.person_knows_me(MF)
							recipient.mind.i_know_person(MF)
					for(var/mob/living/carbon/human/H in GLOB.player_list)
						if(HAS_TRAIT(H, TRAIT_WELLKNOWN)) // if we're joining late, we need to make sure we check for virtue and quirk havers
							recipient.mind.person_knows_me(H)
							recipient.mind.i_know_person(H)

				if (!recipient.islatejoin)
					var/target_z = 0
					var/mapname = SSmapping.config.map_name
					if(mapname == "Dun World")
						target_z = 3
					else if(mapname == "Pilgrim")
						target_z = 4

					if(target_z && (recipient.mind?.assigned_role == "Adventurer"))
						var/list/possible_chairs = list()
						var/list/possible_spawns = list()

						for(var/area/A in world)
							if(!istype(A, /area/rogue/indoors/town/tavern))
								continue
							for(var/obj/structure/chair/C in A)
								var/turf/T = get_turf(C)
								if(T && T.z == target_z && C.type == /obj/structure/chair/wood/rogue && !T.density && !T.is_blocked_turf(FALSE))
									possible_chairs += C

						if(length(possible_chairs))
							var/obj/structure/chair/chosen_chair = pick(possible_chairs)
							recipient.forceMove(get_turf(chosen_chair))
							to_chat(recipient, span_notice("As a resident of Azure Peak, you find yourself seated at a chair in the local tavern."))
						else
							for(var/area/A in world)
								if(!istype(A, /area/rogue/indoors/town/tavern))
									continue
								for(var/turf/T in A)
									if(T.z == target_z && !T.density && !T.is_blocked_turf(FALSE))
										possible_spawns += T
							if(length(possible_spawns))
								var/turf/spawn_loc = pick(possible_spawns)
								recipient.forceMove(spawn_loc)
								to_chat(recipient, span_notice("As a resident of Azure Peak, you find yourself in the local tavern."))

#undef NOTABLE_RESIDENCY
#undef NOTABLE_SHREWD

#define SOCIALITE_BEAUTIFUL "Beautiful Trait"
#define SOCIALITE_MASSAGE "Massage Ability"
#define SOCIALITE_NUTCRACKER "Nutcracker Trait"
#define SOCIALITE_EMPATH "Empath Trait"
#define SOCIALITE_PERFORMER "Performer Trait"

/datum/virtue/utility/socialite
	name = "Socialite"
	desc = "I thrive in social settings, easily reading the emotions of others and charming those around me. My presence is always felt at any gathering."
	ui_fa_icon = "people-arrows"
	added_traits = list(TRAIT_GOODLOVER)
	max_choices = 5
	choice_costs = list(0, 0, 0, 2, 4)
	extra_choices = list(
	SOCIALITE_BEAUTIFUL,
	SOCIALITE_MASSAGE,
	SOCIALITE_NUTCRACKER,
	SOCIALITE_EMPATH,
	SOCIALITE_PERFORMER,
	"Cookies" = /obj/item/reagent_containers/food/snacks/rogue/cookie,
	"Rosa Bouquet" = /obj/item/bouquet/rosa,
	"Salvia Bouquet" = /obj/item/bouquet/salvia,
	"Calendula Bouquet" = /obj/item/bouquet/calendula,
	"Matricaria Bouquet" = /obj/item/bouquet/matricaria,
	"Red Lipstick" = /obj/item/lipstick,
	"Purple Lipstick" = /obj/item/lipstick/purple,
	"Jade Lipstick" = /obj/item/lipstick/jade,
	"Black Lipstick" = /obj/item/lipstick/black,
	"Lavender Perfume" = /obj/item/perfume/lavender,
	"Cherry Perfume" = /obj/item/perfume/cherry,
	"Rose Perfume" = /obj/item/perfume/rose,
	"Jasmine Perfume" = /obj/item/perfume/jasmine,
	"Mint Perfume" = /obj/item/perfume/mint,
	"Vanilla Perfume" = /obj/item/perfume/vanilla,
	"Pear Perfume" = /obj/item/perfume/pear,
	"Strawberry Perfume" = /obj/item/perfume/strawberry,
	"Cinnamon Perfume" = /obj/item/perfume/cinnamon,
	"Guitar" = /obj/item/rogue/instrument/guitar,
	"Lute" = /obj/item/rogue/instrument/lute,
	"Hurdy Gurdy" = /obj/item/rogue/instrument/hurdygurdy,
	"Harp" = /obj/item/rogue/instrument/harp,
	"Flute" = /obj/item/rogue/instrument/flute,
	"Accordion" = /obj/item/rogue/instrument/accord,
	"Shamisen" = /obj/item/rogue/instrument/shamisen,
	"Drum" = /obj/item/rogue/instrument/drum,
	"Viola" = /obj/item/rogue/instrument/viola,
	"Vocal Talisman" = /obj/item/rogue/instrument/vocals,
	"Psyaltery" = /obj/item/rogue/instrument/psyaltery
	)

/datum/virtue/utility/socialite/apply_to_human(mob/living/carbon/human/recipient)
	..()
	for(var/choice in picked_choices)
		switch(choice)
			if(SOCIALITE_BEAUTIFUL)
				if(isdullahan(recipient))
					ADD_TRAIT(recipient, TRAIT_BEAUTIFUL_UNCANNY, TRAIT_VIRTUE)
				else
					ADD_TRAIT(recipient, TRAIT_BEAUTIFUL, TRAIT_VIRTUE)
				recipient.mind.special_items["Hand Mirror"] = /obj/item/handmirror
			if(SOCIALITE_NUTCRACKER)
				ADD_TRAIT(recipient, TRAIT_NUTCRACKER, TRAIT_VIRTUE)
			if(SOCIALITE_EMPATH)
				ADD_TRAIT(recipient, TRAIT_EMPATH, TRAIT_VIRTUE)
			if(SOCIALITE_PERFORMER)
				recipient.adjust_skillrank_up_to(/datum/skill/misc/music, SKILL_LEVEL_EXPERT, silent = TRUE)
			if(SOCIALITE_MASSAGE)
				if(recipient.mind)
					recipient.mind.AddSpell(new /obj/effect/proc_holder/spell/invoked/massage)
			else
				recipient.mind.special_items[choice] = extra_choices[choice]

#undef SOCIALITE_BEAUTIFUL
#undef SOCIALITE_NUTCRACKER
#undef SOCIALITE_EMPATH
#undef SOCIALITE_PERFORMER
#undef SOCIALITE_MASSAGE

/datum/virtue/utility/failed_squire
	name = "Failed Squire"
	desc = "I was once a squire in training, but failed to achieve knighthood. Though my dreams of glory were dashed, I retained my knowledge of equipment maintenance and repair, including how to polish arms and armor."
	ui_fa_icon = "toolbox"
	added_traits = list(TRAIT_SQUIRE_REPAIR)
	added_stashed_items = list(
		"Hammer" = /obj/item/rogueweapon/hammer/iron,
		"Polishing Cream" = /obj/item/polishing_cream,
		"Fine Brush" = /obj/item/armor_brush,
		"Armor Plates" = /obj/item/repair_kit/metal,
		"Sewing Kit" = /obj/item/repair_kit,
	)

/datum/virtue/utility/failed_squire/apply_to_human(mob/living/carbon/human/recipient)
	to_chat(recipient, span_notice("Though you failed to become a knight, your training in equipment maintenance and repair remains useful."))
	to_chat(recipient, span_notice("You can retrieve your hammer and polishing tools from a tree, statue, or clock."))

/datum/virtue/utility/intellectual
	name = "Intellectual"
	desc = "I've spent my life surrounded by various books or sophisticated foreigners, be it through travel or other fortunes beset on my life. I've picked up several tongues and wits, and keep a journal close-by. I can tell people's exact prowess."
	ui_fa_icon = "book"
	custom_text = "Maximizes Assess benefits with a bonus of the target's Stats. Allows the choice of up to 6 languages to learn."
	added_traits = list(TRAIT_INTELLECTUAL)
	added_skills = list(list(/datum/skill/misc/reading, 3, 6))
	added_stashed_items = list(
		"Quill" = /obj/item/natural/feather,
		"Scroll #1" = /obj/item/paper/scroll,
		"Scroll #2" = /obj/item/paper/scroll,
		"Book Crafting Kit" = /obj/item/book_crafting_kit,
		"Unfinished Skillbook" = /obj/item/skillbook/unfinished
	)
	max_choices = 6
	choice_costs = list(0, 0, 0, 2, 3, 4)
	extra_choices = list(
		"Elvish" = /datum/language/elvish,
		"Dwarvish" = /datum/language/dwarvish,
		"Orcish" = /datum/language/orcish,
		"Infernal" = /datum/language/hellspeak,
		"Draconic" = /datum/language/draconic,
		"Celestial" = /datum/language/celestial,
		"Ranesheni" = /datum/language/raneshi,
		"Grenzelhoftian" = /datum/language/grenzelhoftian,
		"Kazengunese" = /datum/language/kazengunese,
		"Lingyuese" = /datum/language/lingyuese,
		"Undercommon" = /datum/language/undercommon,
		"Otavan" = /datum/language/otavan,
		"Etruscan" = /datum/language/etruscan,
		"Gronnic" = /datum/language/gronnic,
		"Aavnic" = /datum/language/aavnic
	)

/datum/virtue/utility/intellectual/apply_to_human(mob/living/carbon/human/recipient)
	addtimer(CALLBACK(src, PROC_REF(linguist_apply), recipient), 50)

/datum/virtue/utility/intellectual/proc/linguist_apply(mob/living/carbon/human/recipient)
	if(check_triumphs(recipient))
		for(var/lang in picked_choices)
			recipient.grant_language(extra_choices[lang])

/datum/virtue/utility/hollow
	name = "Hollow"
	desc = "Some fell magick has rendered me inwardly unliving - I do not hunger, and I do not breathe."
	custom_text = "Grants a unique verb called 'suicide prayer' which allows you to immediately end your feeble lyfe."
	ui_fa_icon = "lungs"
	added_traits = list(TRAIT_NOHUNGER, TRAIT_NOBREATH)

/datum/virtue/utility/hollow/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	add_verb(recipient, /mob/living/carbon/human/proc/praysuicide)

/datum/virtue/utility/hollow/handle_traits(mob/living/carbon/human/recipient)
	..()
	if(HAS_TRAIT(recipient, TRAIT_HEMOPHAGE))
		to_chat(recipient, "My reliance on lyfeblood cannot be severed!")
		REMOVE_TRAIT(recipient, TRAIT_NOHUNGER, TRAIT_VIRTUE)

/datum/virtue/utility/deadened
	name = "Deadened"
	desc = "Some terrible incident colours my past, and now, I feel nothing."
	ui_fa_icon = "face-meh-o"
	added_traits = list(TRAIT_NOMOOD, TRAIT_DETACHED)

/datum/virtue/utility/feral_appetite
	name = "Feral Appetite"
	desc = "Raw, toxic or spoiled food doesn't bother my superior digestive system."
	ui_fa_icon = "drumstick-bite"
	added_traits = list(TRAIT_NASTY_EATER)

/datum/virtue/utility/feral_appetite/handle_traits(mob/living/carbon/human/recipient)
	..()
	if(HAS_TRAIT(recipient, TRAIT_HEMOPHAGE))
		to_chat(recipient, "My reliance on lyfeblood cannot be severed!")
		REMOVE_TRAIT(recipient, TRAIT_NASTY_EATER, TRAIT_VIRTUE)

/datum/virtue/utility/prowler
	name = "Prowler"
	desc = "I've learned to stalk the shadows, light of step. My hands had also been honed to be deft."
	ui_fa_icon = "moon"
	max_choices = 3	//Tentative, feels more fun to limit yourself to a set out of these rather than all of them. (Used to be 6)
	choice_costs = list(0, 0, 0)
	stackable = TRUE	//It's OK to take Virtuous and get everything here.
	choice_tooltips = list(
		"Light Steps" = "My steps are light and swift. I make less noise while sneaking and wearing armor, and can sneak much quicker. I can toggle this in the Virtue tab.",
		"Alter Ego" = "I am me, yet I crave to be someone else. I can adjust my voice and physical posture at will - though the latter will need me to cover myself. (RoleUnique tab)."
	)
	extra_choices = list(
		"Light Steps" = TRAIT_LIGHT_STEP,
		"Stashed Lockpick Ring" = /obj/item/lockpickring/mundane,
		"Sneak Skill (+2, Up to Legendary)" = /datum/skill/misc/sneaking,
		"Lockpick Skill (+3, Up to Legendary)" = /datum/skill/misc/lockpicking,
		"Alter Ego"
		)

/datum/virtue/utility/prowler/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	if(triumph_check(recipient))
		for(var/choice in picked_choices)
			if(extra_choices[choice] in GLOB.roguetraits)
				ADD_TRAIT(recipient, extra_choices[choice], TRAIT_VIRTUE)
				if(extra_choices[choice] == TRAIT_LIGHT_STEP)
					add_verb(recipient, /mob/living/carbon/human/proc/toggle_light_steps)
			else if(ispath(extra_choices[choice], /datum/skill))
				if(extra_choices[choice] == /datum/skill/misc/sneaking)
					recipient.adjust_skillrank(extra_choices[choice], SKILL_LEVEL_APPRENTICE, silent = TRUE)
				else if(extra_choices[choice] == /datum/skill/misc/lockpicking)
					recipient.adjust_skillrank(extra_choices[choice], SKILL_LEVEL_JOURNEYMAN, silent = TRUE)
			else if(ispath(extra_choices[choice], /obj/item))
				var/obj/item/I = extra_choices[choice]
				recipient.mind?.special_items[capitalize(I::name)] = extra_choices[choice]
			else if(choice == "Alter Ego")
				add_verb(recipient, /mob/living/carbon/human/proc/alterego_color)
				add_verb(recipient, /mob/living/carbon/human/proc/alterego_voice)
				add_verb(recipient, /mob/living/carbon/human/proc/alterego_bark)
				add_verb(recipient, /mob/living/carbon/human/proc/alterego_looks)
				add_verb(recipient, /mob/living/carbon/human/proc/alterego_swap)
				recipient.AddComponent(/datum/component/alter_ego)

/datum/virtue/utility/nighteye
	name = "Night Eye"
	desc = "My eyes are able to see through cloying darkness."
	custom_text = "Grants a verb to enhance your darksight at the cost of seeing colors, but if you have Colorblindness as a vice, you cannot toggle this off."
	ui_fa_icon = "eye"
	added_traits = list(TRAIT_DARKVISION)

/datum/virtue/utility/nighteye/apply_to_human(mob/living/carbon/human/recipient)
	if(recipient.has_flaw(/datum/charflaw/colorblind))
		to_chat(recipient, "Your eyes have become permanently colorblind.")
		ADD_TRAIT(recipient, TRAIT_NITEVISION, "monochrome_sight")
	else if(recipient.charflaws.len)
		add_verb(recipient, /mob/living/carbon/human/proc/toggle_nitesight)

// Grim fandango
/datum/virtue/utility/granary
	name = "Cunning Provisioner"
	added_traits = list(TRAIT_HOMESTEAD_EXPERT)
	desc = "You've worked in or around the docks enough to steal away a sack of supplies that no one would surely miss, just in case. You've picked up on some cooking and fishing tips in your spare time, as well."
	ui_fa_icon = "fish-fins"
	added_stashed_items = list("Bag of Food" = /obj/item/storage/roguebag/food)
	added_skills = list(list(/datum/skill/craft/cooking, 3, 6),
						list(/datum/skill/labor/fishing, 2, 6))

/datum/virtue/utility/performer/apply_to_human(mob/living/carbon/human/recipient)
	if(triumph_check(recipient))
		for(var/choice in picked_choices)
			if(ispath(extra_choices[choice], /obj/item))
				recipient.mind?.special_items[choice] = extra_choices[choice]


/datum/virtue/utility/homesteader
	name = "Pilgrim (-3 TRI)"
	added_traits = list(TRAIT_HOMESTEAD_EXPERT)
	softcap = TRUE
	hardcapped_skills = list(/datum/skill/misc/athletics, /datum/skill/combat/knives)
	desc= "As they say, 'hearth is where the heart is'. You are intimately familiar with the labors of lyfe, and have stowed away everything necessary to start anew: a hunting dagger, your trusty hoe, and a sack of assorted supplies."
	ui_fa_icon = "house-fire"
	triumph_cost = 3
	added_stashed_items = list(
		"Hoe" = /obj/item/rogueweapon/hoe,
		"Bag of Food" = /obj/item/storage/roguebag/food,
		"Hunting Knife" = /obj/item/rogueweapon/huntingknife
	)
	added_skills = list(list(/datum/skill/craft/cooking, 2, 2),
						list(/datum/skill/misc/athletics, 2, 2),
						list(/datum/skill/labor/farming, 2, 2),
						list(/datum/skill/labor/fishing, 2, 2),
						list(/datum/skill/labor/lumberjacking, 2, 2),
						list(/datum/skill/combat/knives, 2, 2)
	)

// in the future, we're going to want to *apply the virtue* instead of applying the straight TRAIT_KEENEARS so we can toggle them on/off
/datum/virtue/utility/keenears
	name = "Keen Ears"
	desc = "Cowering from authorities, loved ones or by a generous gift of the gods, you've adapted a keen sense of hearing, and can identify the speakers even when they are out of sight, their whispers ringing louder."
	ui_fa_icon = "ear-listen"
	added_traits = list(TRAIT_KEENEARS)
	custom_text = "You can identify known people who speak even when they are out of sight. You can hear people speaking normally above and below you, regardless of obstacles in the way. You can hear whispers from one tile further."

/datum/virtue/utility/keenears/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	add_verb(recipient, /mob/living/carbon/human/proc/toggle_keenears)

/datum/virtue/utility/tracker
	name = "Perfect Tracker"
	desc = "You realised long ago that the ability to find a man is as helpful to aid the law as it is to evade it."
	ui_fa_icon = "binoculars"
	added_skills = list(list(/datum/skill/misc/tracking, 2, 6))
	added_traits = list(TRAIT_PERFECT_TRACKER)
	custom_text = "- Upon right clicking a track, you will Mark the person who made them <i>(Expert skill required, not exclusive to this Virtue)</i>.\n- Further tracks found will be automatically highlighted as theirs, along with the person themselves, if they are not sneaking or invisible at the time.\n- Reduces the cooldown for tracking, allows track examining right away, and movement no longer cancels tracking."

/datum/virtue/utility/bronzelimbs
	name = "Bronze Limbs"
	desc = "Through connections or wealth, my limb had been replaced by one of bronze and gears, that can grip and hold onto things. I've learned just a bit of Engineering as a result."
	ui_fa_icon = "robot"
	custom_text = "Replaces your chosen limbs with prosthetic bronze ones."
	added_skills = list(list(/datum/skill/craft/engineering, 1, 6))
	max_choices = 4
	stackable = TRUE //We're OK with this, it's fairly innocuous
	choice_costs = list(0, 0, 1, 2)
	extra_choices = list(
		"Right Arm",
		"Left Arm",
		"Right Leg",
		"Left Leg"
	)

/datum/virtue/utility/bronzelimbs/apply_to_human(mob/living/carbon/human/recipient)
	. = ..()
	if(!triumph_check(recipient))
		to_chat(recipient, span_warning("Sorry Ser, we don't \"give\" credit. Come back when you're a little, mmmmm... TRIUMPHant."))
		return
	for(var/choice in picked_choices)
		var/to_attach = null
		var/zone = null
		switch(choice)
			if("Right Arm")
				to_attach = /obj/item/bodypart/r_arm/prosthetic/bronzeright
				zone = BODY_ZONE_R_ARM
			if("Left Arm")
				to_attach = /obj/item/bodypart/l_arm/prosthetic/bronzeleft
				zone = BODY_ZONE_L_ARM
			if("Right Leg")
				to_attach = /obj/item/bodypart/r_leg/prosthetic/bronzeright
				zone = BODY_ZONE_R_LEG
			if("Left Leg")
				to_attach = /obj/item/bodypart/l_leg/prosthetic/bronzeleft
				zone = BODY_ZONE_L_LEG
		if(!to_attach || !zone)
			continue
		var/obj/item/bodypart/old_limb = recipient.get_bodypart(zone)
		if(old_limb)
			old_limb.drop_limb()
			qdel(old_limb)
		var/obj/item/bodypart/new_limb = new to_attach()
		new_limb.attach_limb(recipient)

/datum/virtue/utility/woodwalker
	name = "Woodwalker"
	desc = "After years of training in the wilds, I've learned to traverse the woods confidently, without breaking any twigs. I can even step lightly on leaves without falling."
	ui_fa_icon = "tree"
	added_traits = list(TRAIT_WOODWALKER, TRAIT_OUTDOORSMAN)

/datum/virtue/utility/zchurch_keyholder
	name = "Defiled Keyholder"
	desc = "The 'Holy' See has their blood-stained grounds, and so does the conclave. Underneath their noses, prayers and ritual are afoot. I have been initiated; secrecy is paramount. I won't risk entering their grounds observed, if I don't swear allegiance to the Four. The local safe-houses are open to me."
	ui_fa_icon = "mask"
	added_traits = list(TRAIT_ZURCH)

/datum/virtue/utility/zchurch_keyholder/apply_to_human(mob/living/carbon/human/recipient)
	..()
	// Non-Ascendant followers can only walk the secret paths unobserved.
	if(!istype(recipient.patron, /datum/patron/inhumen))
		ADD_TRAIT(recipient, TRAIT_CAREFULTRIP, TRAIT_VIRTUE)

/datum/virtue/utility/zchurch_keyholder/restricts_job(datum/job/job, datum/preferences/prefs)
	if(istype(prefs.selected_patron, /datum/patron/inhumen))
		return null
	if(length(job.allowed_patrons) || (job.department_flag & (COURTIERS | RETINUE | GARRISON | CHURCHMEN | INQUISITION)))
		return "non-Ascendant"

// AUTHOR NOTE - Probably remove this from court, leader and inquisition roles later since the barrier to roleplaying this correctly as those roles is extremely high.
// Mostly meant as a virtue for strange fey creatures, or people roleplaying as if they have been influenced by hags positively in the past, following an active pact to avoid vengeance.
// Hags don't get a boon on this person, that's perhaps a choice to add later.
// DEVOTION NOTE - it'll be touching this later to add a bit more to it to justify the statnuke n its presence as a virtue over the quirk form. do not remove
/datum/virtue/utility/feytouched
	name = "Feybound"
	desc = "A vessel or creation of the Mossmother, or perhaps a puppet of the past. You are sympathetic to the hag's cause. Your connection to the fey allows you to offer lux or bloated leechticks and traverse the roots, or pure lux to gain the bog's blessing, though your mortal form is frail (-1 INT, -2 STR). The hag is aware of you; your lux is corrupted. You may know of old events, but as the decades lengthen, so does your recollection of them fade. Choice between Pactbound (can receive 30 points of boons; not choosable by certain antags like lyckers) or Vessel (the hag can possess you; use the verb in the RoleUnique tab to toggle)."
	ui_fa_icon = "ghost"
	added_stats = list(STATKEY_INT = -1, STATKEY_STR = -2)
	added_traits = list(TRAIT_FEYBOUND)
	added_skills = list(list(/datum/skill/misc/medicine, 1, 4),
						list(/datum/skill/craft/alchemy, 1, 4)
	)
	added_stashed_items = list("Bag of Leechbait" = /obj/item/storage/roguebag/leechbait)

/datum/virtue/utility/feytouched/apply_to_human(mob/living/carbon/human/recipient)
	..() // Apply traits, stats, and languages first
	if(!recipient.mind)
		return
	var/list/choices = list(
		"Pactbound" = "In exchange for your service, you've received some of the hag's power. You gain a 30 point budget and can be given boons - but not cursed.",
		"Vessel" = "Shirking personal power, you are bound much more tightly to service. The hag can possess you at will, allowing them to speak and act through you."
		)
	var/force_vessel = FALSE
	var/cannot_apply = FALSE
	if(recipient.mind)
		if(recipient.mind.has_antag_datum(/datum/antagonist/vampire))
			force_vessel = TRUE
			cannot_apply = TRUE
		if(recipient.mind.has_antag_datum(/datum/antagonist/werewolf))
			force_vessel = TRUE
			cannot_apply = TRUE
		if(recipient.mind.has_antag_datum(/datum/antagonist/dreamwalker))
			force_vessel = TRUE
			cannot_apply = TRUE
		if(recipient.mind.has_antag_datum(/datum/antagonist/gnoll))
			force_vessel = TRUE
		if(recipient.mind.has_antag_datum(/datum/antagonist/hag))
			force_vessel = TRUE
		if(recipient.mind.has_antag_datum(/datum/antagonist/skeleton))
			force_vessel = TRUE
			cannot_apply = TRUE
	var/choice = (force_vessel ? "Vessel" : tgui_input_list(recipient, "What nature do you bear?", "FEY NATURE", choices, descriptions = choices))
	var/hag_message
	if(!cannot_apply)
		if(choice == "Vessel")
			GLOB.fey_vessels[recipient] = TRUE
			hag_message = "A familiar rhythm pulses in the roots... [recipient.real_name], a vessel, is walking the lands this week."
			add_verb(recipient, /mob/living/carbon/human/proc/toggle_vessel)
		else
			recipient.extra_boon_budget = 30
			hag_message = "A familiar rhythm pulses in the roots... [recipient.real_name], a pactbound, is walking the lands this week."
	else
		hag_message = "A familiar rhythm pulses in the roots... [recipient.real_name] is walking the lands this week."

	for(var/mob/living/hag_mob in GLOB.active_hags)
		var/datum/mind/hag_mind = hag_mob.mind
		if(!hag_mind)
			continue
		hag_mind.i_know_person(recipient)
		recipient.mind.i_know_person(hag_mind)
		if(hag_mind.current)
			to_chat(hag_mind.current, span_boldnotice(hag_message))
	to_chat(recipient, span_boldnotice("The Mossmother's gaze lingers upon you. You are recognized by her daughters."))

/mob/living/carbon/human/proc/toggle_vessel()
	set name = "Toggle Vessel Status"
	set category = "RoleUnique.Virtue"
	set desc = "Changes whether the hag is able to possess you; by default, they can." // so the hag doesn't possess someone mid scene

	if(!(src in GLOB.fey_vessels)) // you shouldn't have this verb
		remove_verb(src, /mob/living/carbon/human/proc/toggle_vessel)

	GLOB.fey_vessels[src] = !(GLOB.fey_vessels[src])
	to_chat(src, span_warning("You are now [GLOB.fey_vessels[src]?"":"un"]able to be possessed."))

// used for antag datum gains
/proc/disable_vessel(mob/living/carbon/human/H)
	if(H in GLOB.fey_vessels)
		GLOB.fey_vessels[H] = FALSE
		remove_verb(H, /mob/living/carbon/human/proc/toggle_vessel)

//Virtue to skip roundstart grind, but gives nothing unique on its own. Should never raise any skill caps, and should always have minimal monetary value.
//Could add lumberjacking, fishing, engineering, ceramics down the line if a boost is desired.
//Should never have combat skills or 'niche protected' skills like hunting, arcyne, miracles.
/datum/virtue/utility/preperation
	name = "Handily Prepared"
	desc = "I've dabbled in the basics of many skills and trades, and make sure to always keep some improvised tools at hand."
	ui_fa_icon = "hammer"
	added_stashed_items = list(
		"Whetstone" = /obj/item/natural/whetstone,
		"Thorn Needle" = /obj/item/needle/thorn,
		"Sack" = /obj/item/storage/roguebag,
		"Stone Hammer" = /obj/item/rogueweapon/hammer/stone,
		"Stone Knife" = /obj/item/rogueweapon/huntingknife/stoneknife,
		"Stone Axe" = /obj/item/rogueweapon/stoneaxe,
		"Stone Hoe" = /obj/item/rogueweapon/hoe/stone,
		"Wood Spade" = /obj/item/rogueweapon/shovel/small
		)
	added_skills = list(list(/datum/skill/craft/crafting, 1, 1),
						list(/datum/skill/craft/carpentry, 1, 1),
						list(/datum/skill/craft/masonry, 1, 1),
						list(/datum/skill/craft/sewing, 1, 1),
						list(/datum/skill/craft/tanning, 1, 1),
						list(/datum/skill/craft/blacksmithing, 1, 1),
						list(/datum/skill/craft/weaponsmithing, 1, 1),
						list(/datum/skill/craft/armorsmithing, 1, 1),
						list(/datum/skill/craft/cooking, 1, 1),
						list(/datum/skill/labor/butchering, 1, 1),
						list(/datum/skill/misc/medicine, 1, 1),
						list(/datum/skill/misc/athletics, 1, 1),
						list(/datum/skill/misc/climbing, 1, 1),
						list(/datum/skill/misc/swimming, 1, 1)
	)
