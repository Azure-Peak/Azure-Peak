#define CREATURE_INTENT_TINT_YELLOW list(2,0,0, 0,1.6,0, 0,0,0.4)
#define CREATURE_INTENT_TINT_RED list(2.6,0,0, 0,0.7,0, 0,0,0.6)

/datum/hud/creature/New(mob/living/owner)
	..()
	grain = new /atom/movable/screen/grain
	grain.hud = src
	static_inventory += grain
	if(owner.client?.prefs?.grain == TRUE)
		grain.alpha = 55

	scannies = new /atom/movable/screen/scannies
	scannies.hud = src
	static_inventory += scannies
	if(owner.client?.prefs?.crt == TRUE)
		scannies.alpha = 70

	backhudl = new /atom/movable/screen/backhudl
	backhudl.hud = src
	static_inventory += backhudl

	action_intent = new /atom/movable/screen/act_intent/rogintent/creature
	action_intent.hud = src
	static_inventory += action_intent

	cdmid = new /atom/movable/screen/action_bar/clickdelay
	cdmid.hud = src
	cdmid.screen_loc = rogueui_creature_delay
	static_inventory += cdmid

	bloods = new /atom/movable/screen/healths/blood
	bloods.hud = src
	static_inventory += bloods

	stamina = new /atom/movable/screen/stamina
	stamina.hud = src
	infodisplay += stamina

	energy = new /atom/movable/screen/energy
	energy.hud = src
	infodisplay += energy

	hsover = new /atom/movable/screen/heatstamover
	hsover.hud = src
	static_inventory += hsover

	cmode_button = new /atom/movable/screen/cmode
	cmode_button.hud = src
	cmode_button.update_icon()
	static_inventory += cmode_button

	if(owner.candodge && owner.canparry)
		def_intent = new /atom/movable/screen/def_intent
		def_intent.hud = src
		def_intent.update_icon()
		static_inventory += def_intent

	rmb_intent = new /atom/movable/screen/rmbintent(owner.client)
	rmb_intent.hud = src
	rmb_intent.screen_loc = rogueui_rmbintents
	rmb_intent.update_icon()
	static_inventory += rmb_intent

	quad_intents = new /atom/movable/screen/quad_intents/creature
	quad_intents.hud = src
	static_inventory += quad_intents

	var/atom/movable/screen/creature_guard/guard_button = new
	guard_button.hud = src
	static_inventory += guard_button

	for(var/move_type in list(/atom/movable/screen/rogmove, /atom/movable/screen/rogmove/sprint))
		var/atom/movable/screen/rogmove/selector = new move_type
		selector.hud = src
		selector.update_icon_state()
		static_inventory += selector

	zone_select = new /atom/movable/screen/zone_sel
	zone_select.icon = 'icons/mob/roguehud64.dmi'
	zone_select.hud = src
	zone_select.update_icon()
	static_inventory += zone_select

	update_health_indicator(owner)
	stamina.set_meter_fill(owner.max_stamina ? 1 - owner.stamina / owner.max_stamina : 0)
	energy.set_meter_fill(owner.max_energy ? owner.energy / owner.max_energy : 0)

/datum/hud/proc/update_health_indicator(mob/living/creature)
	if(!bloods || !creature)
		return

	var/health_percent = creature.maxHealth > 0 ? CLAMP(creature.health / creature.maxHealth * 100, 0, 100) : 0
	var/damage_state = round(100 - health_percent, 10)
	bloods.icon_state = damage_state <= 80 ? "dam[damage_state]" : "damelse"

/atom/movable/screen/act_intent/rogintent/creature/update_icon(list/intentsl, list/intentsr, oactive = FALSE)
	. = ..()
	var/list/shown = hud?.mymob?.active_hand_index == 1 ? intentsl : intentsr
	var/list/slots = list(intent_vis1, intent_vis2, intent_vis3, intent_vis4)
	for(var/i in 1 to length(slots))
		var/obj/effect/overlay/vis/slot = slots[i]
		slot.color = null
		if(i > length(shown))
			continue
		var/datum/intent/shown_intent = shown[i]
		if(shown_intent.is_red_swing())
			slot.color = CREATURE_INTENT_TINT_RED
		else if(shown_intent.swingdelay && shown_intent.swingdelay_type == SWINGDELAY_PENALTY)
			slot.color = CREATURE_INTENT_TINT_YELLOW

/atom/movable/screen/act_intent/rogintent/creature/switch_intent(r_index, l_index, oactive = FALSE)
	. = ..()
	border_vis2.icon = null

/atom/movable/screen/quad_intents/creature
	name = "kick"

/atom/movable/screen/quad_intents/creature/New()
	..()
	switch_intent(null)

/atom/movable/screen/quad_intents/creature/switch_intent(input)
	var/static/list/kick_icons = list()
	var/kick_state = input == QINTENT_KICK ? "mmbintents3" : "mmbintents0"
	if(!kick_icons[kick_state])
		var/icon/kick_row = icon('icons/mob/roguehud.dmi', kick_state)
		kick_row.DrawBox(null, 1, 1, 32, 8)
		kick_row.DrawBox(null, 1, 17, 32, 32)
		kick_icons[kick_state] = kick_row
	icon = kick_icons[kick_state]
	icon_state = ""

/atom/movable/screen/quad_intents/creature/Click(location, control, params)
	if(!isliving(usr))
		return
	var/mob/living/creature = usr
	creature.playsound_local(creature, 'sound/misc/click.ogg', 100)
	creature.mmb_intent_change(QINTENT_KICK)

/atom/movable/screen/creature_guard
	name = "defend"
	icon = 'icons/mob/roguehud.dmi'
	icon_state = "rmbdef"
	screen_loc = rogueui_give

/atom/movable/screen/creature_guard/Click(location, control, params)
	if(!isliving(usr))
		return
	var/mob/living/creature = usr
	creature.playsound_local(creature, 'sound/misc/click.ogg', 100)
	if(!creature.cmode)
		to_chat(creature, span_warning("I need to be in combat mode to guard."))
		return
	creature.try_guard()

#undef CREATURE_INTENT_TINT_YELLOW
#undef CREATURE_INTENT_TINT_RED
