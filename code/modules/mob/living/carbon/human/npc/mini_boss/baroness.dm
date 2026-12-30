/mob/living/carbon/human/species/dwarf/mountain/baroness
	MAP_LABEL("DWARF - BARON")
	npc_tactics = NPC_TACTICS_ELITE
	ai_controller = /datum/ai_controller/human_npc/caster
	faction = list(FACTION_DUNDEAD)
	ambushable = FALSE
	d_intent = INTENT_PARRY
	threat_point = THREAT_APEX
	npc_archetype = /datum/npc_archetype/baroness
	var/ward_broken = FALSE

/mob/living/carbon/human/species/dwarf/mountain/baroness/after_creation()
	..()
	def_intent_change(INTENT_PARRY)
	var/obj/item/clothing/suit/roguetown/armor/manual/arcyne_ward/baroness/ward = new(src)
	skin_armor = ward
	ward.setup_ward(src)
	RegisterSignal(ward, COMSIG_ITEM_BROKEN, PROC_REF(on_ward_broken))

/mob/living/carbon/human/species/dwarf/mountain/baroness/proc/on_ward_broken(datum/source)
	SIGNAL_HANDLER
	ward_broken = TRUE
	for(var/datum/action/cooldown/spell/baroness_summon/summon in actions)
		summon.build_all_button_icons()

/mob/living/carbon/human/species/dwarf/mountain/baroness/death(gibbed, nocutscene = FALSE)
	var/was_dead = stat == DEAD
	. = ..()
	if(was_dead || stat != DEAD)
		return
	for(var/obj/item/rogueweapon/woodstaff/staff in held_items)
		qdel(staff)
	new /obj/effect/temp_visual/baroness_dying(get_turf(src))

/obj/effect/temp_visual/baroness_dying
	name = "Baroness"
	icon = null
	icon_state = null
	anchored = TRUE
	duration = 10
	randomdir = FALSE

/obj/effect/temp_visual/baroness_dying/Initialize(mapload)
	. = ..()
	visible_message(span_boldannounce("The Baroness' staff shatters and she crumples to the floor."))
	INVOKE_ASYNC(src, TYPE_PROC_REF(/atom/movable, say), "Mistress!...", null, list("colossus", "yell"))

/obj/effect/temp_visual/baroness_dying/Destroy()
	for(var/mob/M in range(7, src))
		shake_camera(M, 7, 1)
	var/turf/T = get_turf(src)
	playsound(T, 'sound/vo/female/gen/deathgurgle (1).ogg', 80, TRUE, TRUE)
	new /obj/item/roguekey/mage/baroness(T)
	return ..()

/obj/effect/oneway/baroness
	name = "magical barrier"
	max_integrity = 99999
	desc = "Victory or death - once you pass this point you will either triumph or fall. Recommended 3 players or more."
	icon = 'icons/effects/effects.dmi'
	icon_state = "smoke"
	invisibility = SEE_INVISIBLE_LIVING
	anchored = TRUE

/obj/effect/oneway/baroness/attackby(obj/item/W, mob/user, params)
	. = ..()
	if(istype(W, /obj/item/roguekey/mage/baroness))
		visible_message(span_boldannounce("The magical barrier disperses!"))
		qdel(src)

/obj/item/roguekey/mage/baroness
	name = "baroness' key"
	desc = "An offputting key the Baroness dropped."
	icon_state = "toothkey"
	lockid = "baroness"
