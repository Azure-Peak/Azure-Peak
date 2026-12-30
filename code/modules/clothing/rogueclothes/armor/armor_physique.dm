// Physical Armor, Regenerating.
	// Think of a certain lean, green fighting machine's energy shields for reference.
/obj/item/clothing/suit/roguetown/armor/regenerating
	name = "regenerating armour"
	desc = "Abstract parent. Contact developer if you see this."
	icon_state = null
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	unenchantable = TRUE

	/// Feedback messages
	var/repairmsg_begin = "My armour begins to slowly mend its abuse.."
	var/repairmsg_continue = "My armour mends some of its abuse.."
	var/repairmsg_stop = "My armour stops mending from the onslaught!"
	var/repairmsg_end = "My armour has become taut with newfound vigor!"

	/// Time taken for regeneration
	var/repair_time
	/// Holder for timer
	var/reptimer

	/// Holder for disruption timer
	var/disrupttimer

	/// To make repairs relative or not.
	/// In other words, if you use relative repairing then it will use a different repair interval.
	/// Repair_time becomes how long it will take on average for the armor to fully repair itself.
	/// In this mode, armor doesn't repair with a flat 20%, but it repairs at a rate relative to the total time set to repair armor on average.
	var/relative_repair_mode = FALSE
	var/relative_repair_interval = 15 SECONDS

	/// Auto mode.
	/// Enables relative repair mode if not enabled.
	/// Sets the total repair time of the armor to be relative to the base repair amount and time.
	/// By default, aims to repair 100 armor every 15 seconds.
	var/auto_repair_mode = FALSE
	var/auto_repair_mode_triggered = FALSE
	var/auto_repair_mode_base = 100
	var/auto_repair_mode_time = 15 SECONDS

	/// Regen interrupt vars
	var/interrupt_damount
	var/interrupt_dtype
	var/interrupt_dflag
	var/interrupt_ddir

	/// Regen cost vars
	var/blue_to_integ_ratio = 0
	var/is_disrupted = FALSE

/obj/item/clothing/suit/roguetown/armor/regenerating/Initialize(mapload)
	. = ..()
	if(auto_repair_mode)
		setup_auto_repair()
	addtimer(CALLBACK(src, PROC_REF(check_owner)), 5 SECONDS)

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/check_owner()
	if(!ishuman(loc))
		return
	var/mob/living/L = loc
	RegisterSignal(L, COMSIG_MOB_ITEM_BEING_ATTACKED, PROC_REF(process_attack))
	RegisterSignal(L, COMSIG_MOB_ATTACKED_BY_HAND, PROC_REF(process_attack))

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/process_attack(mob/living/parent, mob/living/target, mob/user, obj/item/I)
	is_disrupted = TRUE
	if(reptimer)
		deltimer(reptimer)
	disrupttimer = addtimer(CALLBACK(src, PROC_REF(revert_disrupt)), 60 SECONDS, TIMER_OVERRIDE|TIMER_UNIQUE|TIMER_STOPPABLE)

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/revert_disrupt()
	if(is_disrupted)
		is_disrupted = FALSE
		to_chat(loc, repairmsg_begin)
		armour_regen()

/obj/item/clothing/suit/roguetown/armor/regenerating/take_damage(damage_amount, damage_type, damage_flag, sound_effect, attack_dir, armor_penetration)
	..()
	if(reptimer)
		if(!regen_interrupt(damage_amount, damage_type, damage_flag, attack_dir))
			return
		to_chat(loc, span_notice(repairmsg_stop))
		deltimer(reptimer)
		reptimer = null

	if(is_disrupted)
		return

	// If relative repair mode is on, use the interval instead of repairing 20% every repair_time seconds
	var/wait_time = relative_repair_mode ? relative_repair_interval : repair_time

	to_chat(loc, span_notice(repairmsg_begin))
	reptimer = addtimer(CALLBACK(src, PROC_REF(armour_regen)), wait_time, TIMER_OVERRIDE|TIMER_UNIQUE|TIMER_STOPPABLE)

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/armour_regen()
	reptimer = null

	if(obj_integrity >= max_integrity)
		to_chat(loc, span_notice(repairmsg_end))
		return

	var/repair_amount
	var/next_tick_time
	var/skin_broken = 0
	if(obj_integrity == 0)
		skin_broken = 1

	if(relative_repair_mode)
		// math: (interval / total time) * max health
		// example: (5s / 50s) * 100 HP = 10 HP per tick
		var/repair_ratio = relative_repair_interval / repair_time
		if(!skin_broken)
			repair_amount = repair_ratio * max_integrity
		else
			repair_amount = 5
		next_tick_time = relative_repair_interval
	else
		// static mode: 20% of max integrity
		if(!skin_broken)
			repair_amount = 0.2 * max_integrity
		else
			repair_amount = 5
		next_tick_time = repair_time

	obj_integrity = min(obj_integrity + repair_amount, max_integrity)

	if(ishuman(loc))
		var/mob/living/L = loc
		var/energycost = blue_to_integ_ratio * repair_amount
		L.energy_add(-energycost)

	// Fix armor so it can still be interrupted from regenerating
	if(obj_broken && obj_integrity > 0)
		obj_fix(full_repair = FALSE)

	to_chat(loc, span_notice(repairmsg_continue))

	reptimer = addtimer(CALLBACK(src, PROC_REF(armour_regen)), next_tick_time, TIMER_OVERRIDE|TIMER_UNIQUE|TIMER_STOPPABLE)

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/regen_interrupt(damage_amount, damage_type, damage_flag, attack_dir)
	if(interrupt_damount && interrupt_damount > damage_amount)
		return FALSE
	if(interrupt_dtype && interrupt_dtype != damage_type)
		return FALSE
	if(interrupt_dflag && interrupt_dflag != damage_flag)
		return FALSE
	if(interrupt_ddir && interrupt_ddir != attack_dir)
		return FALSE
	return TRUE

/obj/item/clothing/suit/roguetown/armor/regenerating/proc/setup_auto_repair()
	repair_time = (max_integrity / auto_repair_mode_base) * auto_repair_mode_time

	// Ensure relative mode is on to respect the new calculated repair_time
	relative_repair_mode = TRUE
	auto_repair_mode_triggered = TRUE

/obj/item/clothing/suit/roguetown/armor/regenerating/skin
	name = "regenerating skin"
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'

	resistance_flags = FIRE_PROOF
	body_parts_covered = COVERAGE_FULL
	body_parts_inherent = COVERAGE_FULL
	flags_inv = null //Exposes the chest and-or breasts.
	surgery_cover = FALSE //Should permit surgery and other invasive processes.
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	blocksound = SOFTUNDERHIT
	armor = ARMOR_PADDED
	blocking_behavior = BLOCKSHIRT | BLOCKARMOR

	repairmsg_begin = "My skin begins to slowly mend its abuse.."
	repairmsg_continue = "My skin mends some of its abuse.."
	repairmsg_stop = "My skin stops mending from the onslaught!"
	repairmsg_end = "My skin has become taut with newfound vigor!"

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/Initialize(mapload)
	..()
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/dropped(mob/living/carbon/human/user)
	..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/regenerating/skin/disciple
	name = "enduring skin" //Now only a parent for the Lirvan tithebound; the jobs use the manual sewable version.
	desc = "It's far more than just an oath."
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE
	repair_time = 20 SECONDS

/obj/item/clothing/suit/roguetown/armor/manual // Has to be regenerated by calling the regen proc manually, elsewhere.
	name = "manually regenerating skin"
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	icon_state = null
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR

	resistance_flags = FIRE_PROOF
	body_parts_covered = COVERAGE_FULL //everything but head and it's subzones (neck, skull, ears, eyes, nose, mouth)
	body_parts_inherent = COVERAGE_FULL
	flags_inv = null //Exposes the chest and-or breasts.
	surgery_cover = FALSE //Should permit surgery and other invasive processes.
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	blocksound = SOFTUNDERHIT //chest underlayers must use a different hit sound, or they cannot be applied.
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_CIVILIAN
	unenchantable = TRUE
	blocking_behavior = SAMEWEAR //skin roles either start with a secondary skin layer or are intended to layer with armor.

	var/repairmsg_end = "My skin has become taut with newfound vigor!"
	var/repairmsg_continue = "My armour mends some of its abuse.."
	/// Shown when a repair is attempted while the skin is already at full integrity.
	var/repairmsg_full = "My skin isn't wounded."
	/// Fraction of max_integrity restored per repair cycle. Overridden per repair method (resting/sewing/prayer/etc.).
	var/repair_fraction = 0.35
	/// Flat integrity restored per cycle. Defaults to repair_fraction * max_integrity at Initialize; set directly for a flat per-armour override.
	var/repair_percent

/obj/item/clothing/suit/roguetown/armor/manual/Initialize(mapload)
	..()
	if(isnull(repair_percent))
		repair_percent = repair_fraction * max_integrity
	ADD_TRAIT(src, TRAIT_NODROP, CURSED_ITEM_TRAIT)

/obj/item/clothing/suit/roguetown/armor/manual/dropped(mob/living/carbon/human/user)
	..()
	if(QDELETED(src))
		return
	qdel(src)

/obj/item/clothing/suit/roguetown/armor/manual/proc/armour_regen(repair_amount = repair_percent)
	if(obj_integrity >= max_integrity)
		to_chat(loc, span_notice(repairmsg_end))
	to_chat(loc, span_notice(repairmsg_continue))
	obj_integrity = min(obj_integrity + repair_amount, max_integrity)
	if(obj_broken)
		obj_fix(full_repair = FALSE)

	/// TRUE while this skin is actually worn on its owner's body (armour or shirt slot), not merely held.
/obj/item/clothing/suit/roguetown/armor/manual/proc/worn_on_body(mob/living/carbon/human/user)
	return user?.wear_armor == src || user?.wear_shirt == src

// Physical Armor, Manual.
	/*
	* DESIGN VISION - Fen
	*/
	//TIME
	//Repair time is roughly based on apprentice armor repair, with a slight penalty. Ballpark 20-30s for a single layer, 35-40s for two.
	//Pushup skin repairs in 2 sets (20-22s), but only one layer, the other needs resting. If both were on pushup repair, 3 sets (~30s) because stamina management etc is already a drawback.
	//Sewable skin repairs in ~21s, but only one layer at a time, so ~42s total. Slow, but anywhere and can focus-repair a specific layer on demand.
	//Resting skin repairs in 20s, both layers simultaniously, making it the fastest to mend, but also most restrictive on mending conditions.
	//Meditation skin repairs in 40s, both layers simultaniously. Tattoo armors drop this to 30s (one meditation cycle) because they suffer honorbound restrictions.

	//STATS
	//The default skin armor is equivalent to a full-body gambeson + chest-only leather armor. This makes it decent, but outclassed by real light armor that upgrades to heavy gambeson/arming jacket and leather coat/light brigadine.
	//Skin armor should be easier to use and more convenient than using actual armor, usually by having better coverage at roundstart, but never be able to reach the heights that a proper/high end light armor setup can, for most roles. Essentially, they are not optimal, but are comfortable.
	//Roles that have on-spawn access to high quality armor / faction wealth can have their gambeson layer be a heavy gambeson without issue (disciple).
	//Theoretically, skin armors with medium/heavy typing could have a similar relationship to generic armor of those tiers.

	//UNIQUE CASES
	//If a role has a gimmick (rage, miracles, magic etc), or is on a limited power budget (advent, noncombatant) the above should always apply.
	//However, if the role's  gimmick is its skin armor (most notably ruma, partially mistwalker), then it can step away from that baseline to a degree. Note that Honorbound or equivalent is advised to manage layering potential on full-body skins with advanced protection types (plate, maille etc), or head coverage (skin + helm + coif + arming cap all on the same zone is pain, and also makes chest the boring easy target again).

/obj/item/clothing/suit/roguetown/armor/manual/pushups
	name = "muscular skin"
	desc = "The reward for all your hard work. </br>THE INFLUENCE OF THE HAM SANDWYCH RACE IS WANING. I MUST DO PUSH-UPS, TO REMIND MY MUSCLES OF THEIR OWN STRENGTH."
	repair_fraction = 0.50 //50% per 10-pushup set, stronger per chunk due to stamina management and the fact that secondary skin layers are going to rely on resting instead, extending total repair time.

	repairmsg_end = "My muscles sheen with vitality!"
	repairmsg_continue = "My muscles are reminded of their own strength."

/obj/item/clothing/suit/roguetown/armor/manual/pushups/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Repairable via push-up emotes.")

/obj/item/clothing/suit/roguetown/armor/manual/pushups/barbarian
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //A full-body leather armor.

/obj/item/clothing/suit/roguetown/armor/manual/meditation
	name = "harmonious skin"
	desc = "Exotic skin armor that can be renewed via meditation. If you see this ingame, something went wrong."
	blocking_behavior = SAMEWEAR
	repair_fraction = 0.25 //mends both layers at once, so is a bit slower.

/obj/item/clothing/suit/roguetown/armor/manual/meditation/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(ishuman(user) && worn_on_body(user))
		RegisterSignal(user, COMSIG_MOB_MEDITATED, PROC_REF(on_wearer_meditated), override = TRUE)

/obj/item/clothing/suit/roguetown/armor/manual/meditation/dropped(mob/living/carbon/human/user)
	if(ismob(user))
		UnregisterSignal(user, COMSIG_MOB_MEDITATED)
	return ..()

/obj/item/clothing/suit/roguetown/armor/manual/meditation/get_mechanics_examine(mob/user)
	. = ..()

	. += span_info("Repairable by completing a *meditate emote.")

/obj/item/clothing/suit/roguetown/armor/manual/meditation/proc/on_wearer_meditated(mob/living/carbon/human/user)
	SIGNAL_HANDLER
	if(!worn_on_body(user))
		return
	if(obj_integrity >= max_integrity)
		to_chat(user, span_warning(repairmsg_full))
		return
	armour_regen()

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body
	body_parts_covered = COVERAGE_FULL //everything but head and it's subzones (neck, skull, ears, eyes, nose, mouth)
	body_parts_inherent = COVERAGE_FULL
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //defaults to a gambeson

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/monk
	name = "tough skin"
	desc = "Do you forsake protection for enlightenment, or in repentance for past transgressions?"

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/disciple //alternative repair option for sojourner.
	name = "enduring skin"
	desc = "It's far more than just an oath."
	repair_fraction = 0.35 //Single layer, so back to default rate.
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //a heavy gambeson.

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats //Only for roles with Honorbound, as the restrictions offset the better head coverage & repair rate.
	icon_state = "easttats"
	icon = 'icons/roguetown/clothing/object/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_shirts.dmi'
	body_parts_covered = COVERAGE_FULL | COVERAGE_HEAD | NECK //This does not cover eyes/nose/mouth. Use a mask.
	body_parts_inherent = COVERAGE_FULL | COVERAGE_HEAD | NECK
	//allowed_race = NON_DWARVEN_RACE_TYPES
	repair_fraction = 0.35 //It fully mends within a 30s meditation cycle.
	repairmsg_end = "The tattoos flow more calmly, as the meditation renews their strength."
	repairmsg_continue = "The tattoos mend some of their abuse..."

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma
	name = "bouhoi bujeog tattoos (harmonious)"
	desc = "A mystic style of tattoos adopted by the Ruma Clan, emulating a practice performed by warrior monks of the Xinyi Dynasty. They are your way of identifying fellow clan members, a sign of companionship and secretive brotherhood. These are styled into the shape of clouds, created by a mystical ink which shifts and moves in ripples like a pond to harden where your skin is struck. Its movement causes you to shudder, and meditation restores its strength."
	armor = ARMOR_PLATE //Will stop most things, but will also pop fast.
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE - ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/blacksteel
	name = "bouhoi bujeog tattoos (defiant)"
	armor = ARMOR_PLATE_BSTEEL //Will stop nigh-everything, but pop even faster.
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/ruma/padded
	name = "bouhoi bujeog tattoos (enduring)"
	armor = ARMOR_PADDED //Should last well, but you will get stabbed right through it.
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE

/obj/item/clothing/suit/roguetown/armor/manual/meditation/body/easttats/mistwalker
	name = "seon-mul tattoos"
	desc = "The flowing clouds of the Ruma are but fleeting shadow across the plains, pale imitation of Xinyi's spiritual alchemy. Imperfect, impotent. Their legend is one writ in avarice and hate.</br></br>Recount yours in love."
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_ELITE //150% of a leather armor with full-body coverage.

/obj/item/clothing/suit/roguetown/armor/manual/meditation/chest
	body_parts_covered = COVERAGE_VEST
	body_parts_inherent = COVERAGE_VEST
	blocksound = SOFTHIT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //defaults to a leather armor

/obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/monk
	name = "tough chest"
	desc = "Do you forsake protection for enlightenment, or in repentance for past transgressions?"

/obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats //Again, only for honorbound roles.
	repair_fraction = 0.35
	repairmsg_end = "The tattoos flow more calmly, as the meditation renews their strength."
	repairmsg_continue = "The tattoos mend some of their abuse..."

/obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/ruma
	name = "bouhoi bujeog core"
	desc = "A mystic style of tattoos adopted by the Ruma Clan, emulating a practice performed by warrior monks of the Xinyi Dynasty. They are your way of identifying fellow clan members, a sign of companionship and secretive brotherhood. These are styled into the shape of clouds, created by a mystical ink which shifts and moves in ripples like a pond to harden where your skin is struck. Its movement causes you to shudder, and meditation restores its strength."
	armor = ARMOR_BRIGANDINE //Fallback once the main skin pops, you will get stabbed through this.
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE - ARMOR_INT_CHEST_PLATE_BRIGANDINE_WEIGHT_MODIFIER //Identical to a suit of light brig.

/obj/item/clothing/suit/roguetown/armor/manual/meditation/chest/easttats/mistwalker
	name = "seon-mul core" //Baseline for shoring up chest integ, less flashy than ruma since mistwalker power budget is in Journey's End.
	desc = "The flowing clouds of the Ruma are but fleeting shadow across the plains, pale imitation of Xinyi's spiritual alchemy. Imperfect, impotent. Their legend is one writ in avarice and hate.</br></br>Recount yours in love."

/obj/item/clothing/suit/roguetown/armor/manual/tool
	repair_fraction = 0.35 //35% per 7s of sewing, ~21s to full. Have to mend both layers seperately, so ~42s total.
	var/list/repair_items[] = list(
		/obj/item/needle = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/thorn = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/bronze = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/pestra = 'sound/foley/sewflesh.ogg'
	)

/obj/item/clothing/suit/roguetown/armor/manual/tool/get_mechanics_examine(mob/user)
	. = ..()

	for(var/repair_thing in repair_items)
		var/obj/item/thing = new repair_thing
		. += span_info("Repairable via [thing.name].")

/obj/item/clothing/suit/roguetown/armor/manual/tool/attackby(obj/item/I, mob/user, params)
	if(user != loc)
		return FALSE
	if(obj_integrity == max_integrity)
		to_chat(user, span_warning(repairmsg_full))
		return FALSE
	if(!repair_check(user, I))
		return FALSE

	if(!do_after(user, 7 SECONDS, target = src))
		return FALSE

	armour_regen()

	playsound(loc, repair_items[I.type], 100, TRUE)
	return TRUE

/obj/item/clothing/suit/roguetown/armor/manual/tool/proc/repair_check(mob/user, obj/item/I)
	if(!(I.type in repair_items))
		return FALSE

	if(istype(I, /obj/item/needle))
		var/obj/item/needle/sew_needle = I
		if(!sew_needle.stringamt)
			to_chat(user, span_warning("[src] has no thread!"))
			return FALSE

	return TRUE

/obj/item/clothing/suit/roguetown/armor/manual/tool/repair_check(mob/user, obj/item/I)
	. = ..()

	if(!.)
		return FALSE

	if(istype(I, /obj/item/rogueweapon/surgery/cautery))
		var/obj/item/rogueweapon/surgery/cautery/sew_cautery = I
		if(!sew_cautery.heated)
			to_chat(user, span_warning("[src] is not heated up!"))
			return FALSE

	return TRUE

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle // Requires a needle to fix.
	name = "sewable skin armor"
	desc = "This should not spawn naturally. If you see this ingame, something went wrong."
	repair_items = list(
		/obj/item/needle = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/thorn = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/bronze = 'sound/foley/sewflesh.ogg',
		/obj/item/needle/pestra = 'sound/foley/sewflesh.ogg',
		/obj/item/rogueweapon/surgery/cautery = 'sound/surgery/cautery1.ogg'
	)

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body
	body_parts_covered = COVERAGE_FULL //everything but head and it's subzones (neck, skull, ears, eyes, nose, mouth)
	body_parts_inherent = COVERAGE_FULL
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //a gambeson.

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body/monke
	name = "trained skin"
	desc = "They say I've taken the first step on a path older than memory.\
	</br>Aeon, Psydon, Syon… I don't fully understand what those names mean yet, but I repeat them as I was taught.\
	</br>The world is said to be held together by His sacrifice. I can't imagine something like that, but the Disciples say it is true.\
	</br>I came here because I wanted purpose, something solid to believe in.\
	</br>They tell me doubt is natural, and that understanding comes with time.\
	</br>For now, I will listen, learn, and try to live in a way that does not waste what was given to us."

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body/disciple
	name = "enduring skin"
	desc = "It's far more than just an oath."
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //a heavy gambeson.

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest
	body_parts_covered = COVERAGE_VEST
	body_parts_inherent = COVERAGE_VEST
	blocksound = SOFTHIT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //defaults to a leather armor

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest/confessor
	name = "arbalist's skin"
	desc = "Taut lyke the bow I draw."
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_CIVILIAN //Half of a gambeson. Allows armor layering atop it.

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest/monke
	name = "trained chest"
	desc = "They say I've taken the first step on a path older than memory.\
	</br>Aeon, Psydon, Syon… I don't fully understand what those names mean yet, but I repeat them as I was taught.\
	</br>The world is said to be held together by His sacrifice. I can't imagine something like that, but the Disciples say it is true.\
	</br>I came here because I wanted purpose, something solid to believe in.\
	</br>They tell me doubt is natural, and that understanding comes with time.\
	</br>For now, I will listen, learn, and try to live in a way that does not waste what was given to us."

/obj/item/clothing/suit/roguetown/armor/manual/tool/needle/chest/disciple
	name = "enduring chest"
	desc = "It's far more than just an oath."

// Physical Armor, Manual, Emotive.
	// Requires a certain action to repair integrity, instead of tools.
/obj/item/clothing/suit/roguetown/armor/manual/emote
	name = "abstract emote skin"
	desc = "Why."
	/// Emote required to repair. list("yawn").
	var/list/repair_emotes = null
	/// How long a single emote repair cycle takes (do_after).
	var/repair_time = 10 SECONDS
	/// Bool to keep track of cycles.
	var/repairing = FALSE

/obj/item/clothing/suit/roguetown/armor/manual/emote/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(ishuman(user) && repair_emotes && worn_on_body(user))
		RegisterSignal(user, COMSIG_MOB_EMOTED, PROC_REF(on_wearer_emoted), override = TRUE)

/obj/item/clothing/suit/roguetown/armor/manual/emote/dropped(mob/living/carbon/human/user)
	if(ismob(user))
		UnregisterSignal(user, COMSIG_MOB_EMOTED)
	return ..()

/obj/item/clothing/suit/roguetown/armor/manual/emote/get_mechanics_examine(mob/user)
	. = ..()
	if(!repair_emotes)
		return
	var/list/emote_names = list()
	for(var/emote_key in repair_emotes)
		emote_names += "*[emote_key]"
	. += span_info("Repairable by emoting: [english_list(emote_names)]. Moving or being struck interrupts the repair.")

/obj/item/clothing/suit/roguetown/armor/manual/emote/proc/on_wearer_emoted(mob/living/carbon/human/user, act, intentional)
	SIGNAL_HANDLER
	if(!intentional)
		return
	if(repairing || !repair_emotes || !(act in repair_emotes))
		return
	INVOKE_ASYNC(src, PROC_REF(emote_repair_cycle), user, act)

/obj/item/clothing/suit/roguetown/armor/manual/emote/proc/emote_repair_cycle(mob/living/carbon/human/user, act)
	if(!worn_on_body(user))
		return
	if(obj_integrity >= max_integrity)
		to_chat(user, span_warning(repairmsg_full))
		return
	repairing = TRUE
	var/soundeffect = repair_emotes[act]
	// The emote kicks off the repair; it mends cycle by cycle until full, or a cycle is interrupted (move/struck).
	while(obj_integrity < max_integrity)
		if(!do_after(user, repair_time, target = src))
			break
		if(soundeffect)
			playsound(user, soundeffect, 100, TRUE)
		armour_regen()
	repairing = FALSE

/obj/item/clothing/suit/roguetown/armor/manual/emote/prayer // *pray
	repair_emotes = list("pray")

/obj/item/clothing/suit/roguetown/armor/manual/resting // Resting and sleeping.
	name = "abstract resting skin"
	desc = "How."
	repair_fraction = 0.25 //25% per 5s of rest, ~20s to full.
	/// How long of unbroken rest each repair cycle takes.
	var/repair_time = 5 SECONDS
	/// Shown once when a rest-based repair cycle begins.
	var/repairmsg_rest_begin = "I settle in, and my skin begins to knit itself whole.."
	/// world.time the wearer began their current uninterrupted rest on a bed, 0 when not resting.
	var/resting_since = 0
	/// Structures on the wearer's turf that count as a bed.
	var/static/list/repair_rest_beds = list(/obj/structure/bed, /obj/structure/flora/roguetree/stump, /obj/item/bedsheet)

/obj/item/clothing/suit/roguetown/armor/manual/resting/Initialize(mapload)
	. = ..()
	START_PROCESSING(SSobj, src)

/obj/item/clothing/suit/roguetown/armor/manual/resting/Destroy()
	STOP_PROCESSING(SSobj, src)
	return ..()

/obj/item/clothing/suit/roguetown/armor/manual/resting/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Repairs slowly while resting on a bed.")

/obj/item/clothing/suit/roguetown/armor/manual/resting/process(delta_time)
	var/mob/living/carbon/human/H = loc
	if(!ishuman(H) || !worn_on_body(H) || obj_integrity >= max_integrity)
		resting_since = 0
		return
	if(!H.resting || H.cmode || H.is_in_combat() || !rest_on_valid_bed(H))
		resting_since = 0
		return
	if(!resting_since)
		resting_since = world.time
		to_chat(H, span_notice(repairmsg_rest_begin))
		return
	if(world.time >= resting_since + repair_time)
		resting_since = world.time
		armour_regen()

/obj/item/clothing/suit/roguetown/armor/manual/resting/proc/rest_on_valid_bed(mob/living/carbon/human/H)
	var/turf/T = get_turf(H)
	if(!T)
		return FALSE
	for(var/obj/O in T.contents)
		for(var/bed_path in repair_rest_beds)
			if(istype(O, bed_path))
				return TRUE
	return FALSE

/obj/item/clothing/suit/roguetown/armor/manual/resting/body
	body_parts_covered = COVERAGE_FULL //everything but head and it's subzones (neck, skull, ears, eyes, nose, mouth)
	body_parts_inherent = COVERAGE_FULL
	armor = ARMOR_PADDED
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //defaults to a gambeson

/obj/item/clothing/suit/roguetown/armor/manual/resting/body/thug
	name = "calloused skin"
	desc = "A brawler's hide, thickened by a hard life. A spell of rest is enough to knit it whole again."

/obj/item/clothing/suit/roguetown/armor/manual/resting/body/barbarian
	name = "hardened skin"
	desc = "Toughened from abuse. My mettle remains. Resting will restore it's strength."

/obj/item/clothing/suit/roguetown/armor/manual/resting/body/gladiator
	name = "pit-hardened skin"
	desc = "Are you not entertained?!"

/obj/item/clothing/suit/roguetown/armor/manual/resting/body/berzerker
	name = "unstoppable skin"
	desc = "I've endured enough. The onslaught has lost its meaning."
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //A full-body leather armor.

/obj/item/clothing/suit/roguetown/armor/manual/resting/chest
	body_parts_covered = COVERAGE_VEST
	body_parts_inherent = COVERAGE_VEST
	blocksound = SOFTHIT
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //defaults to a leather armor

/obj/item/clothing/suit/roguetown/armor/manual/resting/chest/thug
	name = "calloused chest"
	desc = "A brawler's hide, thickened by a hard life. A spell of rest is enough to knit it whole again."

/obj/item/clothing/suit/roguetown/armor/manual/resting/chest/barbarian
	name = "hardened chest"
	desc = "Toughened from abuse. My mettle remains. Resting will restore it's strength."

/obj/item/clothing/suit/roguetown/armor/manual/resting/chest/gladiator
	name = "pit-hardened chest"
	desc = "Are you not entertained?!"

/obj/item/clothing/suit/roguetown/armor/manual/resting/chest/berzerker
	name = "unstoppable chest"
	desc = "The callouses could stop arrows! But only so many."
	armor = ARMOR_MAILLE
	max_integrity = ARMOR_INT_CHEST_LIGHT_STEEL //Light steel maille.

// Physical Armor, Supernatural.
	// Otherwise termed as 'natural armor', albeit reserved for villains and very specific roles.
/obj/item/clothing/suit/roguetown/armor/vampiric
	name = "vampiric armour"
	desc = "Abstract parent. Contact developer if you see this."
	icon_state = null
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	unenchantable = TRUE
	break_sound = 'sound/foley/cloth_rip.ogg'
	drop_sound = 'sound/foley/dropsound/cloth_drop.ogg'
	resistance_flags = FIRE_PROOF
	body_parts_covered = COVERAGE_FULL
	body_parts_inherent = COVERAGE_FULL
	flags_inv = null
	surgery_cover = FALSE
	r_sleeve_status = SLEEVE_NORMAL
	l_sleeve_status = SLEEVE_NORMAL
	armor_class = ARMOR_CLASS_LIGHT
	blocksound = SOFTUNDERHIT
	armor = ARMOR_PADDED

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll
	name = "gnoll skin"
	desc = "An impenetrable hide of Graggar's fury."
	mob_overlay_icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon = 'icons/roguetown/mob/monster/gnoll.dmi'
	icon_state = null
	sewrepair = FALSE
	item_flags = DROPDEL

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, TRAIT_GENERIC)

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head
	name = "gnoll head hide"
	body_parts_covered = FULL_HEAD | NECK
	body_parts_inherent = FULL_HEAD | NECK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/generic
	icon_state = "templar"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/champion
	icon_state = "knight"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/shaman
	icon_state = "shaman"
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/head/impure
	max_integrity = GNOLL_HEAD_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso
	name = "gnoll hide"
	body_parts_covered = COVERAGE_TORSO
	body_parts_inherent = COVERAGE_TORSO

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/generic
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/champion
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/shaman
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/torso/impure
	max_integrity = GNOLL_TORSO_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms
	name = "gnoll arm hide"
	body_parts_covered = ARMS | HANDS
	body_parts_inherent = ARMS | HANDS

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/generic
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/champion
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/shaman
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/arms/impure
	max_integrity = GNOLL_ARM_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs
	name = "gnoll leg hide"
	body_parts_covered = LEGS | FEET
	body_parts_inherent = LEGS | FEET

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/generic
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_GENERIC
	armor = ARMOR_GNOLL_STANDARD

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/champion
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_CHAMPION
	armor = ARMOR_GNOLL_STRONG

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/shaman
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_SHAMAN
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/legs/impure
	max_integrity = GNOLL_LEG_PELT_INTEGRITY_IMPURE
	armor = ARMOR_GNOLL_WEAK

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide
	name = "gnoll underhide"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	body_parts_inherent = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_PADDED

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/generic
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_GENERIC

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/champion
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_CHAMPION

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/shaman
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_SHAMAN

/obj/item/clothing/suit/roguetown/armor/vampiric/gnoll/underhide/impure
	max_integrity = GNOLL_UNDERHIDE_INTEGRITY_IMPURE

// Physical Armor, Unique.
	// Otherwise termed as 'natural armor', albeit reserved for villains and very specific roles.
