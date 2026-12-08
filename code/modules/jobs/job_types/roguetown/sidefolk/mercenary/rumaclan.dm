/datum/advclass/mercenary/rumaclan
	name = "Ruma Clan Gun-in"
	tutorial = "A warrior from a band of Kazengite foreigners. The Ruma Clan were outcasts from the Xinyi Dynasty, believed to be associated with the rebels at the time. The clan departed to avoid repercussion. It is no organized group of soldiers, but rather a loose collection of experienced fighters."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_SMALL) //no dwarf sprites
	outfit = /datum/outfit/job/roguetown/mercenary/rumaclan
	subclass_languages = list(/datum/language/kazengunese)
	class_select_category = CLASS_CAT_KAZENGUN
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_VANGUARD)
	subclass_choices = list(
		/datum/class_choice/rumaclan_tattoos,
		/datum/class_choice/rumaclan_attire,
		/datum/class_choice/rumaclan_gunin_weapon,
	)
	traits_applied = list(TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_HONORBOUND)
	cmode_music = 'sound/music/combat_Kazengun_Runaway_Chariot.ogg' //'sound/music/combat_Kazengun_Overlord.ogg' also exists.
	subclass_stats = list(
		STATKEY_CON = 3,
		STATKEY_WIL = 3,
		STATKEY_STR = 2,
		STATKEY_PER = 1,
		STATKEY_SPD = -1
	)
	subclass_skills = list(
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/swords = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_APPRENTICE,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
	)
	extra_context = "This subclass is race-limited from: Dwarves."

/datum/outfit/job/roguetown/mercenary/rumaclan/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_warning("You are a warrior of the Clan, peerless with a blade. So long as the coin is good, you have no problem taking up most jobs on behalf of either yourself, your leading Seonjang, or the Clan as a whole."))
	belt = /obj/item/storage/belt/rogue/leather
	cloak = /obj/item/clothing/cloak/eastcloak1
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma //light brigadine.
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves2
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/lantern = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/roguekey/mercenary = 1,
		)
	H.merctype = 9

/datum/class_choice/rumaclan_tattoos
	name = "Tattoos"
	desc = "WHAT MARKS DO YOU CARRY?"
	options = list(
		"Defiant (Blacksteel, fragile)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/blacksteel, //200 blacksteel
		),
		"Harmonious (Plate, balanced)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma, //250 plate
		),
		"Enduring (Padded, durable)" = list(
			"armor" = /obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/padded, //300 padded
			"skills" = list(/datum/skill/misc/medicine = SKILL_LEVEL_NOVICE), //you're going to need it.
		),
	)

/datum/class_choice/rumaclan_attire
	name = "Attire"
	desc = "WHAT SILK SWATHES YOU?"
	slot = "l_hand"
	options = list(
		"White Foreign Shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt2,
		"Black Foreign Shirt" = /obj/item/clothing/suit/roguetown/shirt/undershirt/eastshirt1,
		"Foreign Robes" = /obj/item/clothing/suit/roguetown/shirt/dress/captainrobe,
	)

/datum/class_choice/rumaclan_gunin_weapon
	name = "Weapon"
	desc = "WHEN STEEL MUST SPEAK..."
	options = list(
		"Ruma Hwando (Onehanded sabre)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/steel,
			"beltl" = /obj/item/rogueweapon/sword/sabre/mulyeog/rumahench,
		),
		"Samjeongdo" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/gold,
			"beltl" = /obj/item/rogueweapon/sword/sabre/mulyeog/rumacaptain,
		),
		"Ssangsudo (Heavy sword)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sword/kazengun/noparry,
			"beltl" = /obj/item/rogueweapon/sword/long/kriegmesser/ssangsudo,
		),
		"Nodachi (Two-Handed sword)" = list(
			"skills" = list(/datum/skill/combat/swords = SKILL_LEVEL_EXPERT),
			"r_hand" = /obj/item/rogueweapon/greatsword/nodachi,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap/nodachi,
		),
		"Naginata & Tanto (Polearm & dagger)" = list(
			"skills" = list(/datum/skill/combat/polearms = SKILL_LEVEL_EXPERT), //j-man suffices for the knife here.
			"r_hand" = /obj/item/rogueweapon/spear/naginata,
			"backl" = /obj/item/rogueweapon/scabbard/gwstrap,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Kodachi & Tanto (Shortsword & dagger)" = list(
			"skills" = list( //Gets two expert skills due to taking the weaker sword.
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Longbow & Kodachi" = list( //You lack the speed to skirmish, so engage with the bow and finish with the blade.
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_JOURNEYMAN, //Balancing for the hefty damage.
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow, //Note that you lack the perception to aim this well.
			"beltl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
		),
		"Longbow & Tanto" = list( //If you really want to lean into being a ranged combatant.
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT, //Still not as good as a sasu with a recurve.
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/longbow,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
	)

/datum/advclass/mercenary/rumaclan_sasu
	name = "Ruma Clan Sasu"
	tutorial = "A skirmisher from a band of Kazengite foreigners. The Ruma Clan were outcasts from the Xinyi Dynasty, believed to be associated with the rebels at the time. The clan departed to avoid repercussion. It is no organized group of soldiers, but rather a loose collection of experienced fighters."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_SMALL) //no dwarf sprites
	outfit = /datum/outfit/job/roguetown/mercenary/rumaclan_sasu
	subclass_languages = list(/datum/language/kazengunese)
	class_select_category = CLASS_CAT_KAZENGUN
	category_tags = list(CTAG_MERCENARY, CTAG_MERCPARTY_MARKSMAN)
	subclass_choices = list(
		/datum/class_choice/rumaclan_tattoos,
		/datum/class_choice/rumaclan_attire,
		/datum/class_choice/rumaclan_sasu_weapon,
	)
	traits_applied = list(TRAIT_BLOOD_RESISTANCE, TRAIT_NOPAINSTUN, TRAIT_HONORBOUND)
	subclass_stats = list(
		STATKEY_SPD = 4,
		STATKEY_PER = 2,
		STATKEY_WIL = 2,
		STATKEY_STR = -1,
		STATKEY_CON = -1
	)
	subclass_stashed_items = list(
		"Wax Putty I" = /obj/item/waxputty,
		"Wax Putty II" = /obj/item/waxputty,
	)
	subclass_skills = list(
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/sneaking = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/bows = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/swimming = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/reading = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/craft/carpentry = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/mercenary/rumaclan_sasu/pre_equip(mob/living/carbon/human/H)
	..()
	H.set_blindness(0)
	to_chat(H, span_warning("You are a skirmisher of the Clan, matchless with a bow. So long as the coin is good, you have no problem taking up most jobs on behalf of either yourself, your leading Seonjang, or the Clan as a whole."))
	belt = /obj/item/storage/belt/rogue/leather
	cloak = /obj/item/clothing/cloak/eastcloak1
	shirt = /obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma //light brigadine.
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2
	shoes = /obj/item/clothing/shoes/roguetown/armor/rumaclan
	gloves = /obj/item/clothing/gloves/roguetown/eastgloves2
	backr = /obj/item/storage/backpack/rogue/satchel
	backpack_contents = list(
		/obj/item/flashlight/flare/torch/lantern = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/roguekey/mercenary = 1,
		)
	H.merctype = 9

/datum/class_choice/rumaclan_sasu_weapon
	name = "Weapon"
	desc = "WHEN STEEL MUST SPEAK..."
	options = list(
		"Bow & Tanto" = list(
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_MASTER, //Dedicated bow user, best skill there.
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Bow & Kodachi" = list(
			"skills" = list(
				/datum/skill/combat/bows = SKILL_LEVEL_EXPERT, //bit more of a hybrid, so a touch less bow skill.
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/arrows,
			"backl" = /obj/item/gun/ballistic/revolver/grenadelauncher/bow,
			"beltl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
		),
		"Sling & Tanto" = list(
			"skills" = list(
				/datum/skill/combat/slings = SKILL_LEVEL_MASTER, //Dedicated sling user, best skill there.
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/sling/iron,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
			"backl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Sling & Kodachi" = list(
			"skills" = list(
				/datum/skill/combat/slings = SKILL_LEVEL_EXPERT, //Another hybrid.
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
			),
			"beltr" = /obj/item/quiver/sling/iron,
			"beltl" = /obj/item/gun/ballistic/revolver/grenadelauncher/sling,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
		),
		"Kodachi & Tanto" = list( //Melee versatility without sacrificing belt storage.
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Kodachi, Tanto, & Tossblades" = list( //Melee and a touch of ranged versatility, but not much spare belt-room.
			"skills" = list(
				/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
				/datum/skill/combat/knives = SKILL_LEVEL_EXPERT,
			),
			"belt" = /obj/item/storage/belt/rogue/leather/tossbelt/blade/black/kazengun, //uses iron throwing stars for now, no sprite for steel ones.
			"r_hand" = /obj/item/rogueweapon/sword/short/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sword/kazengun/kodachi,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Dual Tanto" = list( //Dual wield silliness, or simply to have a backup knife.
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"traits" = list(TRAIT_DUALWIELDER), //Expect ~25% parry chance vs equal skill, good luck.
			"r_hand" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
			"backl" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/steel/kazengun,
		),
		"Blacksteel Tanto" = list(
			"skills" = list(/datum/skill/combat/knives = SKILL_LEVEL_EXPERT),
			"beltr" = /obj/item/rogueweapon/scabbard/sheath/kazengun,
			"beltl" = /obj/item/rogueweapon/huntingknife/idagger/blacksteel/kazengun,
		),
	)
