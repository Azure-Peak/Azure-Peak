/datum/advclass/mercenary/hornwulf
	name = "Hornwulf" // barbarian-like subclass with soft-nudist (no armor) and no Fast Reflexes, supposed to soak up damage with their con and skinarmor and chop shit up with class-exclusive axes
	tutorial = "You belong to a spiritual and martial tradition originating in Hammerhold; through acts \
	of incredible heroism and grandeur, you aspire to ascend to one of the seven constellations of divinity \
	within the Host of the Ten Thousand. With only your body, your wits, and dwarf-forged steel in hand, \
	you will propel yourself into the annals of history! Later generations will marvel at your deeds \
	and give libations to shrines bearing your image! Embody the values of your patron to numinous \
	perfection, achieve phenomenal things by the light of providence, or elsewise die in the attempt!"
	forbidden_races = list(RACES_GRUDGE)
	outfit = /datum/outfit/job/roguetown/mercenary/hornwulf
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_BULWARK)
	subclass_choices = list(
		/datum/class_choice/hornwulf_weapon,
	)
	class_select_category = CLASS_CAT_RACIAL
	cmode_music = 'sound/music/combat_dwarf.ogg'
	extra_context = "The Hornwulfs worship only the deities sanctioned by the Celestial Empire by the time of \
	its fall."

	traits_applied = list(TRAIT_BLOOD_RESISTANCE, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_NOPAINSTUN, TRAIT_RAGE, TRAIT_HONORBOUND, TRAIT_SHIRTLESS) //TRAIT_SHIRTLESS blocks equip in armor, shirt, and head slots.
	subclass_stats = list(
		STATKEY_STR = 3,
		STATKEY_CON = 5,
		STATKEY_WIL = 2,
		STATKEY_INT = -3, // Brain dented in an accident involving 2 squirrels and a drunk zizite.
		STATKEY_PER = -1
	)

	subclass_skills = list(
		/datum/skill/combat/axes = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/labor/butchering = SKILL_LEVEL_JOURNEYMAN, // Butcher trolls
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE, // Sew up the countless holes you will be receiving
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE, //bare minimum so they can use silverfaces and the like
	)

/datum/outfit/job/roguetown/mercenary/hornwulf
	allowed_patrons = ALL_DIVINE_PATRONS

/datum/outfit/job/roguetown/mercenary/hornwulf/pre_equip(mob/living/carbon/human/H)
	..()
	if(H.mind)
		to_chat(H, span_warning("You are a Hornwulf, an aspirant to divinity within Hammerholdian \
		religion. By acts of incredible heroism you will achieve your place in the hero cults \
		of your homeland, or you will die in the attempt."))
		H.mind.AddSpell(new /datum/action/cooldown/spell/rage/axedance)
		armor = /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/torso
		shirt = /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/underskin
		pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
		backr = /obj/item/storage/backpack/rogue/satchel
		belt = /obj/item/storage/belt/rogue/leather/hornwulf
		beltr = /obj/item/storage/hip/headhook
		backpack_contents = list(
			/obj/item/rogueweapon/huntingknife = 1,
			/obj/item/roguekey/mercenary = 1,
			/obj/item/rope/chain = 1
		)

/datum/outfit/job/roguetown/mercenary/hornwulf/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	if(visualsOnly || !H.mind)
		return
	if(!H.skin_armor)
		H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/extremities(H)
	var/obj/item/natural/head/troll/trophy = new(H)
	var/obj/item/hook = H.get_item_by_slot(SLOT_BELT_R)
	if(!hook || !SEND_SIGNAL(hook, COMSIG_TRY_STORAGE_INSERT, trophy, null, TRUE, TRUE))
		H.put_in_hands(trophy)

/datum/class_choice/hornwulf_weapon
	name = "Weapon"
	desc = "NAUGHT BUT A BATTERED AXE."
	options = list(
		"Hatchets" = list(
			"traits" = list(TRAIT_DUALWIELDER),
			"backl" = /obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf,
			"beltl" = /obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf,
		),
		"Greataxe" = list(
			"backl" = /obj/item/rogueweapon/stoneaxe/battle/hornwulf,
		),
	)

/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf
	name = "rough skin"
	desc = "Every Godhead wears a mundane skin. Perhaps this is one."
	allowed_race = list(
		/datum/species/dwarf,
		/datum/species/dwarf/mountain
		)
	armor = ARMOR_BRIGANDINE
	blade_dulling = DULLING_BASHCHOP

	repairmsg_end = "Your skin looks just as shiny as ever, like it might stop the blow of a fully grown troll once more."
	repairmsg_continue = "The thick skin cover starts to bulge and repair tears"

/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/obj_destruction()
	visible_message(span_bloody("The dwarf's skin splits, and they do not fall!"), vision_distance = 3) // visual que for breaking

/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/torso
	name = "rough torso skin"
	slot_flags = ITEM_SLOT_ARMOR
	body_parts_covered = COVERAGE_TORSO
	body_parts_inherent = COVERAGE_TORSO
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE - ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER

/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/extremities
	name = "rough head and limb skin"
	body_parts_covered = COVERAGE_HEAD | NECK | ARMS | HANDS | LEGS | FEET
	body_parts_inherent = COVERAGE_HEAD | NECK | ARMS | HANDS | LEGS | FEET
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_CHEST_MEDIUM_SCALE

/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/underskin
	name = "rough underskin"
	slot_flags = ITEM_SLOT_SHIRT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM

/obj/item/rogueweapon/stoneaxe/woodcut/steel/hornwulf
	name = "hornwulf's axe"
	desc = "It is by the strike of this axe, and the splendour of its wielder, that the Seven Godheads \
	will rumble with the introduction of an immortal hero."
	force = 26
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, /datum/intent/axe/bash)
	gripped_intents = null
	special = /datum/special_intent/hatchet_twirl
	icon_state = "slayer_axe"
	icon = 'icons/roguetown/weapons/melee/axes32.dmi'
	wlength = WLENGTH_NORMAL
	wbalance = WBALANCE_SWIFT
	thrown_bclass = BCLASS_CHOP
	throwforce = 30
	embedding = list("embedded_pain_multiplier" = 4, "embed_chance" = 35, "embedded_fall_chance" = 10)
	resistance_flags = FIRE_PROOF
	max_blade_int = 250
	minstr = 9
	wdefense = 4
	smeltresult = /obj/item/ingot/steel

/obj/item/rogueweapon/stoneaxe/battle/hornwulf
	name = "hornwulf's greataxe"
	desc = "It is possible to become a component of divinity, but it is by no means easy. \
	This is the axe of a dwarven hero - on occasion, a grand player in the annals of history, \
	but more frequently do these figures burn before they reach the heavens."
	force = 20
	force_wielded = 34 // Slightly weaker than the double bladed greataxe, but the edge doesn't dull quickly.
	possible_item_intents = list(/datum/intent/axe/cut, /datum/intent/axe/chop, SPEAR_BASH)
	gripped_intents = list(/datum/intent/axe/cut/long, /datum/intent/axe/chop/long, SPEAR_BASH)
	icon_state = "slayer"
	icon = 'icons/roguetown/weapons/melee/axes64.dmi'
	dropshrink = 0.6
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	bigboy = TRUE
	gripsprite = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	equip_delay_self = 1.5 SECONDS
	unequip_delay_self = 1.5 SECONDS
	wlength = WLENGTH_NORMAL
	resistance_flags = FIRE_PROOF
	max_blade_int = 350
	minstr = 11
	wdefense = 4

/obj/item/rogueweapon/stoneaxe/battle/hornwulf/getonmobprop(tag)
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.5,"sx" = -7,"sy" = 2,"nx" = 7,"ny" = 3,"wx" = -2,"wy" = 1,"ex" = 1,"ey" = 1,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -38,"sturn" = 37,"wturn" = 30,"eturn" = -30,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.5,"sx" = 5,"sy" = -3,"nx" = -5,"ny" = -2,"wx" = -5,"wy" = -1,"ex" = 3,"ey" = -2,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 7,"sturn" = -7,"wturn" = 16,"eturn" = -22,"nflip" = 8,"sflip" = 0,"wflip" = 8,"eflip" = 0)
			if("onback")
				return list("shrink" = 0.4,"sx" = -1,"sy" = 2,"nx" = 0,"ny" = 2,"wx" = 2,"wy" = 1,"ex" = 0,"ey" = 1,"nturn" = 0,"sturn" = 0,"wturn" = 70,"eturn" = 15,"nflip" = 1,"sflip" = 1,"wflip" = 1,"eflip" = 1,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)
	return ..()

/datum/action/cooldown/spell/rage/axedance
	source_aspect = /datum/magic_aspect/pseudo/hornwulf
	name = "Dance of the Axes"
	desc = "You channel your divine rage and turn into an unstoppable juggernaut of steel. The more you are hurt, and the more of your skin is broken, the greater your rage."
	button_icon_state = "axedance"
	sound = 'sound/magic/axedance.ogg'
	invocation_type = INVOCATION_SHOUT
	invocations = list(
		"TEN THOUSAND AND ONE MORE!!",
		"I WILL NOT BE FORGOTTEN!!",
		"ASPIRE TO DIVINITY!!",
	)
	spell_flags = SPELL_IGNORE_SPELLBLOCK
	rage_effect = /datum/status_effect/buff/rage/axedance

/datum/action/cooldown/spell/rage/axedance/get_rage_tier(mob/living/carbon/human/user)
	. = ..()
	for(var/obj/item/clothing/suit/roguetown/armor/manual/pushups/hornwulf/skin in list(user.skin_armor, user.wear_armor, user.wear_shirt))
		if(skin.obj_broken || skin.obj_integrity <= 0)
			.++
	return min(., 3)

/atom/movable/screen/alert/status_effect/buff/rage/axedance
	name = "Dance of the Axes"
	desc = span_bloody("I AM AN AVATAR OF DIVINE MIGHT")

/datum/status_effect/buff/rage/axedance
	alert_type = /atom/movable/screen/alert/status_effect/buff/rage/axedance
	outline_colour = "#EB4445"
	start_message = "I AM AN AVATAR OF DIVINE MIGHT!"
	end_message = "My rage subsides."

/obj/item/storage/belt/rogue/leather/hornwulf
	name = "rugged dwarven belt"
	desc = "Just as statues of the Gods are rendered in heroic nudity, \
	so too must a Hornwulf, an aspirant to their position, wade to battle \
	without armour, and without garb beyond what is necessary for decency."
	icon_state = "slayer"
	item_state = "slayer"
	sellprice = 50
	detail_tag = "_belt"
	sewrepair = FALSE
