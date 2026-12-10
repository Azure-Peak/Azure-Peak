#define EQUALIZED_GLOW "equalizer glow"

/datum/action/cooldown/spell/matthios
	background_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	button_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	spell_color = PATRON_COLOR_MATTHIOS
	ignore_armor_penalty = TRUE
	attunement_school = null
	primary_resource_type = SPELL_COST_DEVOTION
	secondary_resource_type = SPELL_COST_STAMINA
	has_visual_effects = FALSE
	spell_impact_intensity = SPELL_IMPACT_NONE
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC
	associated_stat = null
	associated_skill = /datum/skill/magic/holy
	zizo_spell = TRUE
	spell_tier = 0
	point_cost = 0
	required_items = list(/obj/item/clothing/neck/roguetown/psicross)

	spell_flags = SPELL_PSYDON //He does not discriminate

//////////////////////////
// T0 - Freeman's Tools //
//////////////////////////
// This is a multi-tier miracle that at its base just provides Pocket Sand, a Bread potion and a worse Lesser Knock.

// It provides more and better tools the higher your Miracle tier skill is, all the way to Master/Legendary.

// Most of the things included here envision utility and non-combat applications, and dhe "alchemy" part offers the
// means to convert discarded adven trash and item clutter into useful things.

/datum/action/cooldown/spell/matthios/freemans_tools
	button_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	button_icon_state = "lockpick"
	name = "Freeman's Tools"
	desc = "A simple prayer to the Free-God Matthios, for tools of liberation or transaction.<br><br>His will manifests in three forms: gutter-born tricks of want, gilded tools of blessed liberation, or by granting the bases of Malchem, a form of primordial alchemy so impossible it is oft mistaken for sorcery."
	mechanics_desc = "Choose Rogue Arts, Gilded Tools, or Malchem Vials; only options at or below your Holy-skill rank appear. The options and their individual Devotion/cooldown costs are: Novice—Pocket Sand 10/60s, Gilded Lockpick 10/5s, Smuggling Pouch 100/10m, Firstlaw Vial 75/1m, Kingsfeast or Kingswine Base 25/2m; Apprentice—Smuggling Bag 200/one use, Muffled Boots 100/5m, Goodnite Base 50/2m; Journeyman—Dexterous Gloves 100/5m, Gilded Chains 200/10m, Warsmith Base 50/2m; Expert—Lockpicking Specs 200/one use, Lyfestruth Base 100/30m; no skill requirement—Gilded Amulet 50/1m. A completed cast spawns the chosen item and spends its Devotion. No effect scaling beyond skill-gated access."
	associated_skill = /datum/skill/magic/holy
	click_to_activate = FALSE
	self_cast_possible = TRUE
	primary_resource_type = SPELL_COST_STAMINA
	primary_resource_cost = SPELLCOST_CANTRIP
	charge_required = FALSE
	cooldown_time = 10 SECONDS
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z
	var/list/options = list(
		//a simple 'blinds u for 1 sec' throwable
		"Pocket Sand" = list(
			path = /obj/item/explosive/impact/pocketsand,
			m_cooldown = 60 SECONDS,
			m_devotion = 10,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Rogue Arts",
			lines = list("Dust to blind thee!", "A handful of freedom!", "A gift for thee!", "Mind yer eyes!", "This always works like a miracle!")
		),
		//basically just lesser knock
		"Gilded Lockpick" = list(
			path = /obj/item/melee/touch_attack/lesserknock/matthios,
			m_cooldown = 5 SECONDS,
			m_devotion = 10,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Gilded Tools",
			lines = list("#By thine hands...", "#No locks shall bar the free!", "#Thine tool shall bring liberation!", "#Matthios, shatter my locks!")
		),
		//rip the bag of bribery, say hello to pouch of smuggling
		"Pouch of Smuggling" = list(
			path = /obj/item/storage/belt/rogue/pouch/matthios,
			m_cooldown = 10 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Rogue Arts",
			lines = list("#Let me begin your work!", "#Matthios, protect my well-deserved goods!", "#Grant me protection against those tyrant knaves!", "#Matthios, ordain me your blessed storage!")
		),
		//like a pouch of smuggling, but smugglier
		"Bag of Smuggling" = list(
			path = /obj/item/storage/backpack/rogue/backpack/matthios,
			m_cooldown = -1,
			m_devotion = 200,
			m_rank = SKILL_LEVEL_APPRENTICE,
			category = "Rogue Arts",
			lines = list("#Let me begin your work!", "#Matthios, protect my well-deserved goods!", "#Grant me protection against those tyrant knaves!", "#Matthios, ordain me your blessed storage!")
		),
		//makes failed lockpicking attempts muffled
		"Gilded Dexterous Gloves" = list(
			path = /obj/item/clothing/gloves/roguetown/fingerless_leather/muffle_matthios,
			m_cooldown = 5 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Gilded Tools",
			lines = list("#Hands of trade, be silent.", "#Let fingers dance for thy amusement.", "#Dexterity bought in faith.")
		),
		//makes your footsteps muffled
		"Gilded Muffled Boots" = list(
			path = /obj/item/clothing/shoes/roguetown/boots/muffle_matthios,
			m_cooldown = 5 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_APPRENTICE,
			category = "Gilded Tools",
			lines = list("#Steps unheard, as I walk in thy shadow.", "#Silent as coin slipping, for thy hoard.", "#No sound, no chain, no better wisdom, O' Lord.")
		),
		//enables piss night vision and sets your lockpick timer to 1.5 secs, makes you insane over time and prolonged use and ofc, will burn you the fuck down, it will also not really increase success chance only pick speed, and if you break those? rip, no refunds, as HE ordained
		"Gilded Lockpicking Specs" = list(
			path = /obj/item/clothing/mask/rogue/spectacles/matthios,
			m_cooldown = -1, // this is too stronk, so only 1 allowed now
			m_devotion = 200,
			m_rank = SKILL_LEVEL_EXPERT,
			category = "Gilded Tools",
			lines = list("#Guide my sight, O' Matthios.","#Through pins and wards, thy Free eyes see.","#No door shall be between me and truth.")
		),
		//normal chains that bind nobility faster
		"Gilded Chains" = list(
			path = /obj/item/rope/chain/matthios,
			m_cooldown = 10 MINUTES,
			m_devotion = 200,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Gilded Tools",
			lines = list("Matthios! Chains for the tyrants!", "Matthios! Transact me thy chains!", "Lord of Freedom, chains for the unworthy!")
		),
		//enables thieves' cant when worn on neck
		"Gilded Amulet of Matthios" = list(
			path = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gilded,
			m_cooldown = 30 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_NONE,
			category = "Gilded Tools",
			lines = list("#Matthios, let thine will be done.", "#Lord of Exchange, my soul is yours.", "#God of the Stolen Fyre, thou will be done.")
		),
		//miralchemy mode on
		"Vial of Firstlaw" = list(
			path = /obj/item/matthios_canister/firstlaw,
			m_cooldown = 1 MINUTES,
			m_devotion = 75,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
		//turns 10 organic items into 1 rich food of choice (that will often be burned mess or bread if you're not starving to death)
		"Vial of Kingsfeast Base" = list(
			path = /obj/item/matthios_canister/kingsfeast,
			m_cooldown = 2 MINUTES,
			m_devotion = 25,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
		//basically turns water or fruits into wine, if used with blood or lux instead, becomes Kingsblood
		"Vial of Kingswine Base" = list(
			path = /obj/item/matthios_canister/kingswine,
			m_cooldown = 2 MINUTES,
			m_devotion = 25,
			m_rank = SKILL_LEVEL_NOVICE,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
		//makes you honk shoo mimimi, while restoring energy over time
		"Vial of Goodnite Base" = list(
			path = /obj/item/matthios_canister/goodnite,
			m_cooldown = 2 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_APPRENTICE,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
		//a 4 use vial of mending
		"Vial of Warsmith Base" = list(
			path = /obj/item/matthios_canister/warsmith,
			m_cooldown = 2 MINUTES,
			m_devotion = 50,
			m_rank = SKILL_LEVEL_JOURNEYMAN,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
		// a spicy, explosive, very, very difficult-to-make revive vial, uses all herbs in the world and 1 of any lux type
		"Vial of Lyfestruth Base" = list(
			path = /obj/item/matthios_canister/lyfestruth,
			m_cooldown = 30 MINUTES,
			m_devotion = 100,
			m_rank = SKILL_LEVEL_EXPERT,
			category = "Malchem Vials",
			lines = list("#Matthios, provide the base, I shall complete thy work!", "#Matthios! Deliver unto me the truth of alchemy!", "#Lord of Exchange, I shall finish thy work!")
		),
	)

	var/list/item_cooldowns = list()

/datum/action/cooldown/spell/matthios/freemans_tools/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	var/skill = H.get_skill_level(associated_skill)

	// FILTER VALID OPTIONS
	var/list/valid = list()
	for(var/name in options)
		var/list/entry = options[name]
		if(!islist(entry))
			continue
		if(skill >= entry["m_rank"])
			valid[name] = entry

	if(!valid.len)
		return FALSE

	// CATEGORY SELECTION
	var/list/categories = list(
		"Rogue Arts",
		"Gilded Tools",
		"Malchem Vials"
	)

	var/category = tgui_input_list(H, "Choose your path", "Freeman's Tools", categories)
	if(!category)
		return FALSE

	// BUILD DISPLAY LIST
	var/list/display = list()

	for(var/name in valid)
		var/list/entry = valid[name]

		if(entry["category"] != category)
			continue

		var/cd = item_cooldowns[name]
		var/display_name

		var/devotion_cost = entry["m_devotion"] || 0

		if(cd == -1)
			display_name = "[name] (UNAVAILABLE)"
		else
			var/time_left = cd ? max(0, cd - world.time) : 0
			if(time_left > 0)
				display_name = "[name] ([round(time_left/10, 1)]s | [devotion_cost] Devotion)"
			else
				display_name = "[name] ([devotion_cost] Devotion)"

		display[display_name] = name

	if(!display.len)
		to_chat(H, span_warning("Nothing available in this category."))
		return FALSE

	// CHOICE
	var/choice_display = tgui_input_list(H, "Choose your tool", "Freeman's Tools", display)
	if(!choice_display)
		return FALSE

	var/choice = display[choice_display]
	if(!choice)
		return FALSE

	var/list/entry = valid[choice]
	var/item_path = entry["path"]
	var/m_cd = entry["m_cooldown"]
	var/list/lines = entry["lines"]
	var/devotion_cost = entry["m_devotion"] || 0

	if(!item_path)
		return FALSE

	// COOLDOWN CHECK
	if(item_cooldowns[choice] == -1)
		to_chat(H, span_warning("[choice] cannot be used again."))
		return FALSE

	if(item_cooldowns[choice] && world.time < item_cooldowns[choice])
		to_chat(H, span_warning("[choice] is on cooldown for [round((item_cooldowns[choice] - world.time)/10, 1)] seconds."))
		return FALSE

	// DEVOTION CHECK
	if(devotion_cost > 0)
		src.devotion_cost = devotion_cost
		if(!H.devotion?.check_devotion(src))
			to_chat(H, span_warning("Your connection to the Free God is faint. Don't ask favors you cannot pay for."))
			return FALSE

	// SPAWN ITEM
	var/obj/item/I = new item_path(H.drop_location())
	if(!I)
		return FALSE

	H.put_in_hands(I)

	if(lines && lines.len)
		H.say(pick(lines), language = /datum/language/common)

	// APPLY DEVOTION COST
	if(devotion_cost > 0)
		H.devotion.update_devotion(-devotion_cost)

	// APPLY COOLDOWN
	if(m_cd == -1)
		item_cooldowns[choice] = -1
	else
		item_cooldowns[choice] = world.time + m_cd

	StartCooldown()
	return TRUE

///////////////////
//T1 - Mammonite //
///////////////////
//Uses up to 200 Mammon to deal damage with equivalent armor penetration on your next strike. Can't get simpler than that.
//if you toast more than 80 mammon (I.E, Strong stance), you have a chance to gib NPCs. Let's go gambling.

/datum/action/cooldown/spell/matthios/mammonite
	name = "Mammonite"
	desc = "Invoke Matthios's name and invest 10 to 200 mammon from your possessions and treasury into your next strike (based on your intent, min. 'Weak', max. 'Strong'). The attack penetrates armor equal to 75% of the mammon spent and grows stronger with the value of the offering. Offering over 80 mammon in one strike has a chance to obliterate the mindless."
	mechanics_desc = "In Combat Mode, randomly spends mammon from your inventory/treasury according to intent: Swift 10–20, Riposte 20–40, Feint 40–60, Aimed 60–80, or Strong 80–200. Your next melee hit within 20 seconds deals 3× the investment as bonus damage and gains armor penetration clamp(round(investment÷20), 0, PEN_BSTEEL), rather than the 75% stated in the basic description; targets without a mind take twice that strike damage. An investment of 80+ can gib a mindless target, with chance rising linearly from 20% at 80 to 100% at 100. Minded targets cannot be gibbed. The effect is consumed on a hit. No skill scaling."
	fluff_desc = "The faithful tell of a merchant cornered by death, bereft of allies, steel, and hope. With nothing left but his fortune and his faith in Matthios, he offered both in desperate prayer. The coins vanished, and in their place came strength enough to fell those who would have slain him. Thus Mammonite serves as a reminder that wealth is never truly powerless in the hands of the devoted. Through greed, you proliferate His ambition, His name."

	button_icon_state = "mammonite"
	glow_intensity = GLOW_INTENSITY_MEDIUM
	click_to_activate = FALSE
	self_cast_possible = TRUE

	primary_resource_cost = SPELLCOST_MIRACLE

	secondary_resource_cost = SPELLCOST_MIRACLE

	invocation_type = "shout"
	charge_required = FALSE
	cooldown_time = 25 SECONDS

	associated_skill = /datum/skill/magic/holy
	spell_tier = 0
	spell_requirements = SPELL_REQUIRES_NO_ANTIMAGIC | SPELL_REQUIRES_HUMAN

	var/min_mammon = 10
	var/max_mammon = 200

/datum/action/cooldown/spell/matthios/mammonite/cast(atom/cast_on)
	. = ..()

	var/mob/living/carbon/human/H = owner
	if(!istype(H))
		return FALSE

	if(!H.cmode)
		to_chat(H, span_warning("I need some adrenaline pumping for this, my good sire!"))
		return FALSE

	if(H.has_status_effect(/datum/status_effect/buff/mammonite))
		to_chat(H, span_warning("Matthios' truth already lays claim to my next strike."))
		return FALSE

	var/bank = 0
	if(SStreasury.has_account(H))
		bank = SStreasury.get_balance(H)

	var/onhand = get_mammons_in_atom(H)
	var/total = bank + onhand

	var/list/range = get_investment_range(H)
	var/min_invest = range[1]
	var/max_invest = range[2]

	if(total < min_invest)
		to_chat(H, span_warning("I lack the wealth to invoke Matthios' favor... ([min_invest] mammon needed for [H.rmb_intent.name] stance.)"))
		return FALSE

	var/mammon_used = rand(min_invest, max_invest)
	mammon_used = min(mammon_used, total)

	var/list/invocations = list(
		"Gold to glory, guide my hand!",
		"Wealth be spent, and power be gained!",
		"My hoard bleeds for strength!",
		"A king's ransom for a single blow!",
		"Grant the weight of mine greed!",
	)

	H.say(pick(invocations), forced = invocation_type)

	var/remaining = mammon_used

	var/from_inventory = 0
	var/from_bank = 0

	var/drained_onhand = min(onhand, remaining)
	if(drained_onhand > 0)
		from_inventory = remove_mammons_from_atom(H, drained_onhand)
		remaining -= from_inventory

	if(remaining > 0 && SStreasury.has_account(H))
		from_bank = min(remaining, SStreasury.get_balance(H))

		if(from_bank > 0)
			SStreasury.burn(SStreasury.get_account(H), from_bank, "Meister reports the Mammon is missing. Is this true?")

		remaining -= from_bank

	var/datum/status_effect/buff/mammonite/E = H.apply_status_effect(/datum/status_effect/buff/mammonite)
	if(E)
		E.bonus_damage = round(mammon_used * 3)
		E.cap = max_mammon

	var/source_text = ""

	if(from_inventory > 0 && from_bank > 0)
		source_text = "MATTHIOS claims [from_inventory] from my possessions and [from_bank] from my treasury!"
	else if(from_inventory > 0)
		source_text = "MATTHIOS claims [from_inventory] from my possessions!"
	else if(from_bank > 0)
		source_text = "MATTHIOS claims [from_bank] from my treasury!"

	H.visible_message(span_danger("[H]'s weapon gleams with a greedy golden light!"), span_notice("I invest [mammon_used] mammon into my next strike. [source_text]"))

	playsound(get_turf(H), 'sound/magic/antimagic.ogg', 60, TRUE)

	return TRUE

///////////////////
// T2 - Transact //
///////////////////

/datum/action/cooldown/spell/matthios/transact
	name = "Transact"
	desc = "Convert the value of an item in your hand into healing over time, leaving the item worthless and ruining its quality."
	mechanics_desc = "Requires an adjacent living target and a held non-coin item worth at least 10 mammons. A carbon target receives a 10-second healing effect with healing_on_tick = item value÷2; a non-carbon target instead takes that amount of brute and fire damage. The item is irreversibly ruined and reduced to sell price 1. No skill scaling."
	fluff_desc = "To Matthios, value is never truly lost, only exchanged. The faithful learn to see beyond the material form of their possessions, drawing forth their worth and bargaining it into vitality. What remains may be worthless, but the wealth within it has found a finer purpose."
	button_icon_state = "transact"
	sound = 'sound/effects/hood_ignite.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR
	secondary_resource_cost = SPELLCOST_MIRACLE

	invocation_type = INVOCATION_SHOUT
	invocations = list("Transaction for a lyfe!")

	charge_required = FALSE
	cooldown_time = 45 SECONDS

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/matthios/transact/cast(atom/cast_on)
	. = ..()
	var/obj/item/held_item = owner.get_active_held_item()
	if(!held_item)
		to_chat(owner, span_info("I need something of value to make a transaction..."))
		return FALSE
	if(istype(held_item, /obj/item/roguecoin))
		to_chat(owner, span_info("Coins are already in a form of value. Your greed disgusts me."))
		return FALSE
	if(held_item.GetComponent(/datum/component/holster))
		var/datum/component/holster/SC = held_item.GetComponent(/datum/component/holster)
		if(SC.sheathed)
			to_chat(owner, span_warning("I should empty it, first."))
			return FALSE
	var/helditemvalue = held_item.get_real_price()
	if(helditemvalue < 10)
		to_chat(owner, span_info("There's no value to extract from this at all."))
		return FALSE
	if(isliving(cast_on))
		var/mob/living/target = cast_on
		to_chat(owner, span_notice("You are bathed in gilded light, as your wounds close steadily!"))
		if(iscarbon(target))
			var/mob/living/carbon/C = target
			var/datum/status_effect/buff/healing/heal_effect = C.apply_status_effect(/datum/status_effect/buff/healing)
			if(heal_effect)
				heal_effect.healing_on_tick = helditemvalue / 2
		else
			target.adjustBruteLoss(helditemvalue / 2)
			target.adjustFireLoss(helditemvalue / 2)
		playsound(owner, 'sound/combat/hits/burn (2).ogg', 100, TRUE)
		owner.visible_message(span_yellow("[held_item] is consumed by gilded flames, its worth burned away until nothing of value remains."))
		held_item.sellprice = 1
		held_item.blade_int = 0
		held_item.obj_break(TRUE)
		held_item.item_quality = ITEM_QUALITY_RUINED
		held_item.smeltresult = /obj/item/ingot/aaslag
		held_item.name = "ruined [held_item.name]"
		return TRUE
	return FALSE

/////////////////
// T2 - Barter //
/////////////////

/datum/action/cooldown/spell/matthios/barter
	name = "Barter"
	desc = "Offer the targeted item to your patron in exchange for mammon. Matthios takes His cut from the offering, and His generosity depends upon its quality."
	mechanics_desc = "Barters an accepted adjacent item after 3 seconds. Its appraisal is round(real price × item-quality multiplier); the cut is randomly rolled from 10% to the code's upper bound, 90 − 20×associated_skill. The code uses the associated_skill path directly rather than reading a skill level, so no numeric skill-based upper bound can be determined from this implementation. Quality above Standard halves the cut; reward is round(appraised value × (1 − cut/100)). Quality below Rough raises Matthios's patience counter; after it reaches 3, another below-Rough offering causes 150 brute and fire damage plus ignition. A Fine-or-better offering resets the counter. No Holy-skill scaling."
	fluff_desc = "Barter is a rite reserved for Matthios's most devoted followers, born from the ancient custom of honoring Him through worthy exchange. The faithful surrender an offering to His Hoard, and in return He grants a portion of His wealth. Yet the bargain is sacred: a worthy offering honors the god, while a poor one risks His displeasure."
	button_icon_state = "barter"
	sound = null

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT

	primary_resource_cost = SPELLCOST_MIRACLE
	secondary_resource_cost = SPELLCOST_MIRACLE + 20

	invocation_type = INVOCATION_NONE

	charge_required = TRUE
	charge_time = 2 SECONDS
	charge_sound = 'sound/magic/chargingold.ogg'
	cooldown_time = 15 SECONDS

	spell_requirements = SPELL_REQUIRES_SAME_Z

	var/testing_his_patience // 3 strikes and ur out!!! only way to regain his favor is with a fine item or more

/datum/action/cooldown/spell/matthios/barter/cast(atom/cast_on)
	. = ..()

	if(!istype(cast_on, /obj/item))
		to_chat(owner, span_warning("This is not a suitable item to Barter with."))
		return FALSE

	var/obj/item/I = cast_on

	if(!validate_matthios_item(I, owner))
		return FALSE

	if(I.GetComponent(/datum/component/holster))
		var/datum/component/holster/SC = I.GetComponent(/datum/component/holster)
		if(SC.sheathed)
			to_chat(owner, span_warning("I should empty it, first."))
			return FALSE

	if(!I.Adjacent(owner))
		return TRUE

	var/item_value = I.get_real_price()
	var/quality_multiplier = I.has_item_quality ? ITEM_QUALITY_MULT(I.item_quality) : 1
	var/final_value = round(item_value * quality_multiplier)
	var/god_favor = 90 - (20 * owner.get_skill_level(associated_skill))
	var/matthios_cut = rand(10, god_favor)
	if(I.has_item_quality && I.item_quality > ITEM_QUALITY_STANDARD)
		matthios_cut *= 0.5
	var/mammonreward = round(final_value * (1 - (matthios_cut / 100)))

	if(!do_after(owner, 3 SECONDS))
		return TRUE

	if(!I || QDELETED(I) || !I.Adjacent(owner))
		return TRUE

	if(I.has_item_quality && I.item_quality < ITEM_QUALITY_ROUGH)
		if(testing_his_patience >= 3)
			var/mob/living/carbon/human/H = owner
			to_chat(owner, span_danger("Matthios has ENDURED enough of your insults. He will suffer your jests no longer!"))
			H.emote("superagony")
			H.adjustFireLoss(150)
			H.adjustBruteLoss(150)
			var/turf/target_turf = get_turf(H)
			new /obj/effect/temp_visual/thunderstrike_actual(target_turf)
			playsound(target_turf, 'sound/magic/lightning.ogg', 50)
			H.adjust_fire_stacks(10)
			H.ignite_mob()
			return TRUE

		testing_his_patience++

	else if(I.has_item_quality && I.item_quality >= ITEM_QUALITY_FINE)
		testing_his_patience = 0

	to_chat(owner, span_notice("You offer the item to Matthios. In the silence of prayer, He names its worth: [item_value] mammons."))

	if(!I.has_item_quality || I.item_quality == ITEM_QUALITY_STANDARD || I.item_quality == ITEM_QUALITY_ROUGH)
		to_chat(owner, span_warning("<font color='#fffb00'>Matthios regards the offering with indifference. The appraisal stands at [final_value] mammons."))
	else if(I.item_quality < ITEM_QUALITY_ROUGH)
		to_chat(owner, span_danger("Matthios accepts the offering, though His patience wears thin... The appraisal stands at [final_value] mammons."))
	else
		to_chat(owner, span_warning("<font color='#fffb00'>You feel Matthios's delight at the quality of the offering. Its worth is settled at [final_value] mammons.</font>"))

	if(mammonreward > 0)
		to_chat(owner, span_warning("A bargain is struck. Matthios claims [matthios_cut]% of the value for His divine attention."))
		to_chat(owner, span_yellow("The remainder, [mammonreward] mammons, is granted back to you."))
	else
		to_chat(owner, span_warning("Matthios claims the entire value of the offering. Nothing is granted back to you."))
		to_chat(owner, span_yellow("Matthios grants you nothing in return. What did you expect?"))

	if(I.GetComponent(/datum/component/storage))
		var/datum/component/storage/ST = I.GetComponent(/datum/component/storage)
		if(!ST.do_quick_empty(get_turf(I)))
			return FALSE

	var/turf/T = get_turf(I)
	new /obj/effect/temp_visual/barter_fx(T)
	qdel(I)

	addtimer(CALLBACK(src, PROC_REF(process_barter), mammonreward, owner, T), 0.3 SECONDS)
	return TRUE

/datum/action/cooldown/spell/matthios/barter/proc/process_barter(mammon, mob/user, turf/target_turf)
	playsound(target_turf, 'sound/effects/matth_barter.ogg', 100, TRUE)
	budget2change(mammon, user, putinhands = FALSE, custom_turf = target_turf)

/datum/action/cooldown/spell/matthios/barter_secular
	name = "Secular Barter" //rebased, mostly copypasta but with some differences
	desc = "Your contacts allow you to find a buyer for most items, though it at a lesser rate than reputable merchants"
	background_icon = 'icons/mob/actions/antiquarianspells.dmi'
	button_icon = 'icons/mob/actions/antiquarianspells.dmi'
	button_icon_state = "secularbarter"
	sound = null
	associated_skill = /datum/skill/misc/reading

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_ADJACENT


	primary_resource_type = SPELL_COST_ENERGY
	primary_resource_cost = SPELLCOST_MIRACLE

	secondary_resource_type = SPELL_COST_STAMINA
	secondary_resource_cost = SPELLCOST_MIRACLE

	invocation_type = INVOCATION_NONE

	charge_required = FALSE
	cooldown_time = 35 SECONDS

	spell_requirements = SPELL_REQUIRES_SAME_Z
	required_items = null

	var/static/list/barter_whitelist = list(
		/obj/item/clothing/ring,
		/obj/item/clothing/ring/gold,
		/obj/item/clothing/ring/blacksteel,
		/obj/item/clothing/ring/coral,
		/obj/item/clothing/ring/opal,
		/obj/item/clothing/ring/jade,
		/obj/item/clothing/ring/aalloy,
		/obj/item/clothing/ring/amber,
		/obj/item/clothing/ring/band,
		/obj/item/clothing/ring/bronze,
		/obj/item/clothing/ring/diamond,
		/obj/item/clothing/ring/diamonds,
		/obj/item/clothing/ring/diamondbs,
		/obj/item/clothing/ring/dragon_ring,
		/obj/item/clothing/ring/emerald,
		/obj/item/clothing/ring/emeraldbs,
		/obj/item/clothing/ring/emeralds,
		/obj/item/clothing/ring/signet,
		/obj/item/clothing/ring/signet/silver,
	)

/datum/action/cooldown/spell/matthios/barter_secular/cast(atom/cast_on)
	. = ..()
	if(!istype(cast_on, /obj/item))
		to_chat(owner, span_warning("This is not a suitable item to Barter with."))
		return FALSE
	var/obj/item/I = cast_on
	var/item_value = I.get_real_price()
	if(item_value < 2)
		to_chat(owner, span_warning("This thing is worthless."))
		return FALSE
	if(I.override_state)	//-some- reskinned triumph kit weapons / -some- donor weapons, active martyr weapon
		to_chat(owner, span_warning("This thing has been glamoured or changed -- its value is too unclear."))
		return FALSE
	if(I.GetComponent(/datum/component/holster))
		var/datum/component/holster/SC = I.GetComponent(/datum/component/holster)
		if(SC.sheathed)
			to_chat(owner, span_warning("I should empty it, first."))
			return FALSE
	if((istype(I, /obj/item/rogueweapon) || istype(I, /obj/item/clothing)))
		if(!(I.type in barter_whitelist))
			to_chat(owner, span_warning("Arms and armor are too difficult to fence on the market, best stick to valuables."))
			return FALSE
	if(!SStreasury.has_account(owner))
		to_chat(owner, span_warning("Your contacts can't pay you without a registered treasury account. Visit a Meister."))
		return FALSE

	var/delay = 1 SECONDS
	delay += round((item_value / 50) SECONDS)
	if(I.Adjacent(owner))
		if(do_after(owner, delay))
			if(I.Adjacent(owner))	//We make sure it didnt' get yoinked after the delay.
				var/ratio = 0.4 + ((owner.get_skill_level(associated_skill)) * 0.05)
				var/mammonreward = round(item_value * ratio)
				var/turf/T = get_turf(I)
				new /obj/effect/temp_visual/barter_fx(T)
				addtimer(CALLBACK(src, PROC_REF(process_secularbarter), mammonreward, owner, T), 0.3 SECONDS)	//fluffy delay to make it sync up with the barter_fx.
				if(I.GetComponent(/datum/component/storage))
					var/datum/component/storage/ST = I.GetComponent(/datum/component/storage)
					if(!ST.do_quick_empty(T))
						return FALSE
				qdel(I)
				owner.visible_message(span_info("[owner] markets [I] off to [owner.p_their()] contacts."), span_danger("Fencing off [I] to your contacts, [mammonreward] mammons are transferred to your account."))
				var/datum/fund/account = SStreasury.get_account(owner)
				SStreasury.mint(account, mammonreward, "interstate mammon transfer")

/datum/action/cooldown/spell/matthios/barter_secular/proc/process_secularbarter(mammon, mob/user, turf/target_turf)
	playsound(target_turf, 'sound/effects/secularbarter.ogg', 100, TRUE)


///////////////////
// T3 - Equalize //
///////////////////

/datum/action/cooldown/spell/matthios/equalize
	name = "Equalize"
	desc = "Create equality, with a thumb on the scales, with your target. Siphon strength, speed, and constitution from them."
	mechanics_desc = "Targets a living being within the 4-tile aura for 3 minutes. You gain Strength +2, Speed +2, and Luck +3; the target loses Strength −2, Speed −2, and Luck −3, or −3/−3/−6 respectively if Noble. Spell guard can block the effect. No skill scaling."
	button_icon_state = "equalize"
	sound = 'sound/magic/swap.ogg'

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_AURA
	self_cast_possible = FALSE

	primary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	secondary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	invocation_type = INVOCATION_SHOUT
	invocations = list("Transaction for a lyfe!")

	charge_required = TRUE
	charge_time = 4 SECONDS
	charge_sound = 'sound/magic/chargingold.ogg'
	cooldown_time = 6 MINUTES

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/matthios/equalize/cast(atom/cast_on)
	. = ..()
	var/mob/living/carbon/human/user = owner
	var/mob/living/target = cast_on
	if(isliving(cast_on))
		if(spell_guard_check(cast_on, TRUE))
			cast_on.visible_message(span_warning("[cast_on] resists EQUALITY!"))
			return TRUE
		if(HAS_TRAIT(target, TRAIT_NOBLE))
			target.apply_status_effect(/datum/status_effect/debuff/equalizedebuff_noble)
			user.apply_status_effect(/datum/status_effect/buff/equalizebuff)//Same buff but they get punished harder
			return TRUE
		else
			target.apply_status_effect(/datum/status_effect/debuff/equalizedebuff)
			user.apply_status_effect(/datum/status_effect/buff/equalizebuff)
			return TRUE
	return FALSE

// buff
/datum/status_effect/buff/equalizebuff
	id = "equalize"
	alert_type = /atom/movable/screen/alert/status_effect/buff/equalized
	effectedstats = list(STATKEY_STR = 2, STATKEY_SPD = 2, STATKEY_LCK = 3)
	duration = 3 MINUTES
	var/outline_colour = "#FFD700"


/atom/movable/screen/alert/status_effect/buff/equalized
	name = "Equalized"
	desc = "I've stolen my opponent's fyre."
	icon_state = "equalize_buff"

/datum/status_effect/buff/equalizebuff/on_apply()
	. = ..()
	owner.add_filter(EQUALIZED_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))

/datum/status_effect/buff/equalizebuff/on_remove()
	. = ..()
	owner.remove_filter(EQUALIZED_GLOW)
	to_chat(owner, "<font color='yellow'>The link wears off, and the stolen fyre returns to them.</font>")


// debuff
/datum/status_effect/debuff/equalizedebuff
	id = "equalize"
	alert_type = /atom/movable/screen/alert/status_effect/buff/equalized
	effectedstats = list(STATKEY_STR = -2, STATKEY_SPD = -2, STATKEY_LCK = -3)
	duration = 3 MINUTES
	var/outline_colour = "#FFD700"

/atom/movable/screen/alert/status_effect/debuff/equalized
	name = "Equalized"
	desc = "My fire has been stolen from me!"
	icon_state = "equalize_debuff"

/datum/status_effect/debuff/equalizedebuff/on_apply()
	. = ..()
	owner.add_filter(EQUALIZED_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))

/datum/status_effect/debuff/equalizedebuff/on_remove()
	. = ..()
	owner.remove_filter(EQUALIZED_GLOW)
	to_chat(owner, "<font color='yellow'>My fire returns!</font>")

// debuff - noble
/datum/status_effect/debuff/equalizedebuff_noble
	id = "equalize"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/equalized_noble
	effectedstats = list(STATKEY_STR = -3, STATKEY_SPD = -3, , STATKEY_LCK = -6)
	duration = 3 MINUTES
	var/outline_colour = "#FFD700"

/atom/movable/screen/alert/status_effect/debuff/equalized_noble
	name = "Equalized"
	desc = "My fire has been stolen from me!"
	icon_state = "equalize_debuff"

/datum/status_effect/debuff/equalizedebuff_noble/on_apply()
	. = ..()
	owner.add_filter(EQUALIZED_GLOW, 2, list("type" = "outline", "color" = outline_colour, "alpha" = 200, "size" = 1))

/datum/status_effect/debuff/equalizedebuff_noble/on_remove()
	. = ..()
	owner.remove_filter(EQUALIZED_GLOW)
	to_chat(owner, "<font color='yellow'>My fire returns!</font>")

#undef EQUALIZED_GLOW

////////////////////////
// T4 - Churn Wealthy //
////////////////////////

/datum/action/cooldown/spell/matthios/churn
	name = "Churn Wealthy"
	desc = "Attacks the target by weight of their greed, dealing increased damage and effects depending on how wealthy they are."
	mechanics_desc = "Targets a human within the 4-tile aura. Wealth is on-hand mammons + treasury balance, +101 for Nobles and −50 for Freemen. Totals 0–10 do nothing; 11–30 deal 30 fire damage, 31–60 deal 60, 61–100 deal 80 plus 2-second stun, 101–200 deal 100 plus 7 fire stacks, ignition, and 2-second stun, 201–500 deal 120 plus 9 stacks, ignition, and 4-second stun, and 500–2500 deal 140 plus 9 stacks, ignition, 6-second stun, and a 1-tile fire/light explosion (the ranges overlap at 500 in the code). At 2501–9,999,999, deals 50 fire damage, stuns for 8 seconds, explodes, then after 8 seconds kills the target, drops coins/gems, and removes 1–4 limbs. No skill scaling."
	button_icon_state = "churnwealthy"
	sound = null //Handled on cast

	click_to_activate = TRUE
	cast_range = SPELL_RANGE_AURA
	self_cast_possible = FALSE

	primary_resource_cost = SPELLCOST_MIRACLE_LEGENDARY

	secondary_resource_cost = SPELLCOST_MIRACLE_MAJOR

	invocation_type = INVOCATION_NONE //Handled on cast
	invocations = null

	charge_required = TRUE
	charge_time = 5 SECONDS
	charge_slowdown = 2
	charge_sound = 'sound/magic/chargingold.ogg'
	cooldown_time = 10 MINUTES

	spell_requirements = SPELL_REQUIRES_HUMAN | SPELL_REQUIRES_SAME_Z

/datum/action/cooldown/spell/matthios/churn/cast(atom/cast_on)
	. = ..()
	if(ishuman(cast_on))
		var/mob/living/carbon/human/target = cast_on

		if(spell_guard_check(target, TRUE))
			target.visible_message(span_warning("[target] resists the weight of their greed!"))
			return TRUE
		var/mammonsonperson = get_mammons_in_atom(target)
		var/mammonsinbank = SStreasury.get_balance(target)
		var/totalvalue = mammonsinbank + mammonsonperson
		if(HAS_TRAIT(target, TRAIT_NOBLE))
			totalvalue += 101 // We're ALWAYS going to do a medium level smite minimum to nobles.
		if(HAS_TRAIT(target, TRAIT_FREEMAN))
			totalvalue -= 50 // We do little bit less damage to other Matthiosites
		switch(totalvalue)
			if(0 to 10)
				to_chat(owner, "<font color='yellow'>[target] one has no wealth to hold against them.</font>")
				return FALSE
			if(11 to 30)
				owner.say("Wealth becomes woe!")
				target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
				target.adjustFireLoss(30)
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
			if(31 to 60)
				owner.say("Wealth becomes woe!")
				target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
				target.adjustFireLoss(60)
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
			if(61 to 100)
				owner.say("Wealth becomes woe!")
				target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth burning at my soul!"))
				target.adjustFireLoss(80)
				target.Stun(20)
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
			if(101 to 200)
				owner.say("The Free-God rebukes!")
				target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth tearing at my soul!"))
				target.adjustFireLoss(100)
				target.adjust_fire_stacks(7, /datum/status_effect/fire_handler/fire_stacks/divine)
				target.Stun(20)
				target.ignite_mob()
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
			if(201 to 500)
				owner.say("The Free-God rebukes!")
				target.visible_message(span_danger("[target] is burned by holy light!"), span_userdanger("I feel the weight of my wealth tearing at my soul!"))
				target.adjustFireLoss(120)
				target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
				target.ignite_mob()
				target.Stun(40)
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
			if(500 to 2500)
				target.visible_message(span_danger("[target] is smited with holy light!"), span_userdanger("I feel the weight of my wealth rend my soul apart!"))
				owner.say("Your final transaction! The Free-God rebukes!!")
				target.Stun(60)
				target.emote("agony")
				target.adjustFireLoss(140)
				target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
				target.ignite_mob()
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
				explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
			if(2501 to 9999999) //THE POWER OF MY STAND: 'EXPLODE AND DIE INSTANTLY'
				target.visible_message(span_danger("[target]'s skin begins to SLOUGH AND BURN HORRIFICALLY, glowing like molten metal!"), span_userdanger("MY LIMBS BURN IN AGONY..."))
				owner.say("Wealth beyond measure- YOUR FINAL TRANSACTION!!")
				target.Stun(80)
				target.emote("agony")
				target.adjustFireLoss(50)
				target.adjust_fire_stacks(9, /datum/status_effect/fire_handler/fire_stacks/divine)
				target.ignite_mob()
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
				explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
				sleep(80)

				target.visible_message(span_danger("[target]'s limbs REND into coin and gem!"), span_userdanger("WEALTH. POWER. THE FINAL SIGHT UPON MYNE EYE IS A DRAGON'S MAW TEARING ME IN TWAIN. MY ENTRAILS ARE OF GOLD AND SILVER."))			//this one's actually pretty good. i like this
				playsound(owner, 'sound/magic/churn.ogg', 100, TRUE)
				playsound(owner, 'sound/magic/whiteflame.ogg', 100, TRUE)
				explosion(get_turf(target), light_impact_range = 1, flame_range = 1, smoke = FALSE)
				new /obj/item/roguecoin/silver/pile(target.loc)
				new /obj/item/roguecoin/gold/pile(target.loc)
				new /obj/item/roguegem/random(target.loc)
				new /obj/item/roguegem/random(target.loc)

				var/list/possible_limbs = list()
				for(var/zone in list(BODY_ZONE_R_ARM, BODY_ZONE_L_ARM, BODY_ZONE_R_LEG, BODY_ZONE_L_LEG))
					var/obj/item/bodypart/limb = target.get_bodypart(zone)
					if(limb)
						possible_limbs += limb
					var/limbs_to_gib = min(rand(1, 4), possible_limbs.len)
					for(var/i in 1 to limbs_to_gib)
						var/obj/item/bodypart/selected_limb = pick(possible_limbs)
						possible_limbs -= selected_limb
						if(selected_limb?.drop_limb())
							var/turf/limb_turf = get_turf(selected_limb) || get_turf(target) || target.drop_location()
							if(limb_turf)
								new /obj/effect/decal/cleanable/blood/gibs/limb(limb_turf)

				target.death()
		return TRUE

///////////////////
// T? - Appraise //
///////////////////
//Unused besides the secular part

/obj/effect/proc_holder/spell/invoked/appraise
	name = "Appraise"
	desc = "Tells you how many mammons someone has on them and in the meister."
	action_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	overlay_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	overlay_state = "appraise"
	miracle = TRUE
	devotion_cost = 5
	releasedrain = 10
	chargedrain = 0
	chargetime = 0
	range = 4
	warnie = "sydwarning"
	movement_interrupt = FALSE
	invocation_type = "none"
	associated_skill = /datum/skill/magic/holy
	antimagic_allowed = TRUE
	recharge_time = 5 SECONDS

/obj/effect/proc_holder/spell/invoked/appraise/secular
	name = "Secular Appraise"
	range = 2
	associated_skill = /datum/skill/misc/reading
	action_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	overlay_icon = 'icons/mob/actions/matthiosmiracles.dmi'
	miracle = FALSE
	devotion_cost = 0 //Merchants are not clerics

/obj/effect/proc_holder/spell/invoked/appraise/cast(list/targets, mob/living/user)
	if(ishuman(targets[1]))
		var/mob/living/carbon/human/target = targets[1]
		if(HAS_TRAIT(target, TRAIT_DECEIVING_MEEKNESS) && target != user)
			to_chat(user, "<font color='yellow'>I cannot tell...</font>")
			if(prob(50 + ((target.STAPER - 10) * 10)))
				to_chat(target, span_warning("A pair of prying eyes were laid on me..."))
			return
		var/mammonsonperson = get_mammons_in_atom(target)
		var/mammonsinbank = SStreasury.get_balance(target)
		var/totalvalue = mammonsinbank + mammonsonperson
		to_chat(user, ("<font color='yellow'>[target] has [mammonsonperson] mammons on them, [mammonsinbank] in their meister, for a total of [totalvalue] mammons.</font>"))


///////////////
// T? - Raze //
///////////////
//Meant for specific roles rather than generally be avaiable, dragon aspect or smthing.

/datum/action/cooldown/spell/matthios/raze // Shamelessly steals Wither's cool code / Originally from Racial Perk PR for drakians
	name = "Raze"
	desc = "Exhale a cone of stolen fyre before you, scorching enemies and igniting the ground. Damage increases with Holy Skill. These flames are also strong enough to turn unworthy corpses into ashes and dust."
	fluff_desc = "Some legends claim Matthios to be the origin of dragonkind itself. Whether innate gift or Malchem synthesis, most worshippers of the Free God can naturally give voice to His stolen fyre. A gentle puff of a whisper to some, a roaring inferno to others."
	button_icon_state = "breath"
	sound = 'sound/misc/bamf.ogg'
	charge_sound = 'sound/magic/charging_fire.ogg'
	cooldown_time = 2 MINUTES
	charge_required = TRUE
	charge_slowdown = CHARGING_SLOWDOWN_SMALL
	charge_time = 1 SECONDS
	primary_resource_type = SPELL_COST_ENERGY//So lirvans can use it
	primary_resource_cost = SPELLCOST_MIRACLE
	secondary_resource_cost = SPELLCOST_MIRACLE_MINOR

	associated_skill = /datum/skill/magic/holy
	var/delay = 12
	var/strike_delay = 2
	var/damage = 20
	var/cone_range = 3
	var/familiar = FALSE

/datum/action/cooldown/spell/matthios/raze/cast(atom/cast_on)
	. = ..()
	var/mob/living/user = owner
	if(!istype(user))
		return FALSE
	var/turf/T = get_turf(cast_on)
	if(!T)
		return FALSE
	var/turf/source_turf = get_turf(user)

	if(T.z != user.z)
		return FALSE

	var/direction = get_dir(source_turf, T)

	for(var/distance = 1, distance <= cone_range, distance++)
		var/list/current_wave = list()
		var/turf/center = source_turf

		for(var/i = 1, i <= distance, i++)
			center = get_step(center, direction)

		if(!center)
			continue

		current_wave += center

		var/width = distance - 1

		var/left_dir
		var/right_dir

		switch(direction)
			if(NORTH, SOUTH)
				left_dir = WEST
				right_dir = EAST
			if(EAST, WEST)
				left_dir = NORTH
				right_dir = SOUTH
			if(NORTHEAST, SOUTHWEST)
				left_dir = NORTHWEST
				right_dir = SOUTHEAST
			if(NORTHWEST, SOUTHEAST)
				left_dir = NORTHEAST
				right_dir = SOUTHWEST

		for(var/offset = 1, offset <= width, offset++)
			var/turf/L = center
			var/turf/R = center

			for(var/j = 1, j <= offset, j++)
				L = get_step(L, left_dir)
				R = get_step(R, right_dir)

			if(L)
				current_wave |= L
			if(R)
				current_wave |= R

		var/tile_delay = delay + (strike_delay * (distance - 1))

		for(var/turf/affected_turf in current_wave)
			if(!(affected_turf in view(source_turf)))
				continue

			new /obj/effect/temp_visual/telegraph/firebreath(affected_turf, tile_delay)
			addtimer(CALLBACK(src, PROC_REF(ignite), affected_turf), tile_delay)

	user.visible_message(span_yellow("[user] sharply exhales, breathing out a cloud of fyre!"))
	user.Immobilize(15)

	return TRUE

/datum/action/cooldown/spell/matthios/raze/proc/ignite(turf/damage_turf)
	new /obj/effect/temp_visual/firebreath_actual(damage_turf)
	playsound(damage_turf, 'sound/magic/fireball.ogg', 50, TRUE)

	for(var/mob/living/L in damage_turf)
		if(L == usr)
			continue
		var/total_damage = (damage + (usr.get_skill_level(associated_skill, 15)))
		L.adjustFireLoss(total_damage) // Just straight damage, no firestacks or ignite
		to_chat(L, span_userdanger("You're scorched by flames!"))

		// Vaporize dead NPC / departed player corpses
		if(L.stat == DEAD)
			if(!L.mind || (!L.key && !L.get_ghost(FALSE, TRUE)))
				addtimer(CALLBACK(L, TYPE_PROC_REF(/mob/living, dust)), 2 SECONDS)

	new /obj/effect/hotspot(damage_turf) // This is the actual scary part

/obj/effect/temp_visual/telegraph/firebreath
	icon = 'icons/effects/effects.dmi'
	icon_state = "impact_bullet"
	duration = 10 SECONDS
	layer = MASSIVE_OBJ_LAYER
	plane = GAME_PLANE

/obj/effect/temp_visual/firebreath_actual
	icon = 'icons/effects/fire.dmi'
	icon_state = "2"
	light_outer_range = 2
	light_color = "#FF6A00"
	duration = 1 SECONDS
