/datum/keybinding/living
	category = CATEGORY_HUMAN
	weight = WEIGHT_MOB


/datum/keybinding/living/swap_left
	hotkey_keys = list("Q")
	classic_keys = list("Q") // PAGEUP
	name = "swap_left"
	full_name = "Swap to left hand"
	description = ""

/datum/keybinding/living/swap_left/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.atkswinging)
		M.stop_attack()
	if(M.active_hand_index == 1)
		var/obj/item/I = M.get_active_held_item()
		if(I)
			I.Click()
	else
		M.swap_hand(1)
	return TRUE

/datum/keybinding/living/swap_right
	hotkey_keys = list("E")
	classic_keys = list("E") // PAGEUP
	name = "swap_right"
	full_name = "Swap to right hand"
	description = ""

/datum/keybinding/living/swap_right/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.atkswinging)
		M.stop_attack()
	if(M.active_hand_index == 2)
		var/obj/item/I = M.get_active_held_item()
		if(I)
			I.Click()
	else
		M.swap_hand(2)
	return TRUE

/datum/keybinding/living/swap_hands
	hotkey_keys = list()
	classic_keys = list()
	name = "swap_hands"
	full_name = "Swap hands"
	description = ""

/datum/keybinding/living/swap_hands/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.atkswinging)
		M.stop_attack()
	M.swap_hand()
	return TRUE

/datum/keybinding/living/activate_inhand
	hotkey_keys = list()
	classic_keys = list()
	name = "activate_inhand"
	full_name = "Activate in-hand"
	description = "Uses whatever item you have inhand"

/datum/keybinding/living/activate_inhand/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	M.mode()
	return TRUE



/datum/keybinding/living/drop_item
	hotkey_keys = list("Z")
	name = "drop_item"
	full_name = "Drop Item"
	description = ""

/datum/keybinding/living/drop_item/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.atkswinging)
		M.stop_attack()
	var/obj/item/I = M.get_active_held_item()
	if(I && !I.on_drop_key(M))
		user.mob.dropItemToGround(I, silent = FALSE)
	return TRUE

/datum/keybinding/living/sprint
	hotkey_keys = list()
	name = "sprint"
	full_name = "Sprint"
	description = "Sprinting can be dangerous to your health if you aren't careful."

/datum/keybinding/living/sprint/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.m_intent == MOVE_INTENT_RUN)
		M.toggle_rogmove_intent(MOVE_INTENT_WALK)
	else
		M.toggle_rogmove_intent(MOVE_INTENT_RUN)
	return TRUE

/datum/keybinding/living/sneak
	hotkey_keys = list()
	name = "sneak"
	full_name = "Sneak"
	description = "Press this hotkey to sneak around, which has many uses."

/datum/keybinding/living/sneak/down(client/user)
	var/mob/M = user.mob
	if(!isliving(M))
		return
	if(M.m_intent == MOVE_INTENT_SNEAK)
		M.toggle_rogmove_intent(MOVE_INTENT_WALK)
	else
		M.toggle_rogmove_intent(MOVE_INTENT_SNEAK)
	return TRUE


/datum/keybinding/living/submit
	hotkey_keys = list("ShiftX")
	name = "yield"
	full_name = "Yield"
	description = "Yield to your enemy, which may save your life or end it quicker."

/datum/keybinding/living/submit/down(client/user)
	var/mob/living/L = user.mob
	if(!isliving(L))
		return
	if(L.doing)
		L.doing = 0
	L.submit(TRUE)
	return TRUE

/datum/keybinding/living/toggle_compliance
	hotkey_keys = list()
	name = "toggle_compliance"
	full_name = "Toggle Compliance Mode"
	description = "At-will, silent toggle to fail defense rolls, both when getting grabbed/tackled, and when others resist out your grabs. Additionally speeds up restraining you and stripping you. Dangerous in combat!"

/datum/keybinding/living/toggle_compliance/down(client/user)
	var/mob/living/L = user.mob
	if(!isliving(L))
		return
	L.toggle_compliance()
	return TRUE

/datum/keybinding/living/resist
	hotkey_keys = list("X")
	name = "cancelresist"
	full_name = "Resist"
	description = "Spam this to resist against a grab."

/datum/keybinding/living/resist/down(client/user)
	var/mob/living/L = user.mob
	if(!istype(L))
		return FALSE
	L.resist()
	return TRUE

/datum/keybinding/living/defendtoggle
	hotkey_keys = list("C")
	name = "defendtoggle"
	full_name = "Combat Mode"
	description = "Initiates combat mode. Enables certain RMB intents. Allows to dodge and parry."

/datum/keybinding/living/defendtoggle/down(client/user)
	var/mob/living/L = user.mob
	if(!isliving(L))
		return
	L.toggle_cmode()

/datum/keybinding/living/dodgeparry
	hotkey_keys = list("ShiftC")
	name = "dodgeparry"
	full_name = "Dodge/Parry"
	description = "Change between dodging and parrying."

/datum/keybinding/living/dodgeparry/down(client/user)
	var/mob/living/L = user.mob
	if(!istype(L))
		return FALSE
	if(L.d_intent == INTENT_DODGE)
		L.def_intent_change(INTENT_PARRY)
	else
		L.def_intent_change(INTENT_DODGE)

/datum/keybinding/living/restd
	hotkey_keys = list("V")
	name = "standrest"
	full_name = "Toggle Stand/Rest"
	description = "Toggle between standing and laying on the floor."
	var/lastrest = 0

/datum/keybinding/living/restd/down(client/user)
	var/mob/living/L = user.mob
	if(!istype(L))
		return FALSE
	if(!lastrest || world.time > lastrest + 15)
		L.toggle_rest()
		lastrest = world.time
		return TRUE
	else
		return FALSE

/datum/keybinding/living/standu
	hotkey_keys = list()
	name = "stand"
	full_name = "Stand Up"
	description = "Stand up from a prone position."
	var/lastrest = 0

/datum/keybinding/living/standu/down(client/user)
	var/mob/living/L = user.mob
	if(!istype(L))
		return FALSE
	if(!lastrest || world.time > lastrest + 15)
		L.stand_up()
		lastrest = world.time
		return TRUE
	else
		return FALSE

/datum/keybinding/living/rest
	hotkey_keys = list()
	name = "rest"
	full_name = "Lay Down"
	description = "Lay down on the floor."
	var/lastrest = 0

/datum/keybinding/living/rest/down(client/user)
	var/mob/living/L = user.mob
	if(!istype(L))
		return FALSE
	if(!lastrest || world.time > lastrest + 15)
		L.lay_down()
		lastrest = world.time
		return TRUE
	else
		return FALSE

/datum/keybinding/living/lookup
	hotkey_keys = list("ShiftF")
	name = "lookup"
	full_name = "Look up"
	description = "Look at what's above you, if you are under an open space."
	var/lastrest = 0

/datum/keybinding/living/lookup/down(client/user)
	var/mob/living/L = user.mob
	if(!lastrest || world.time > lastrest + 15)
		L.look_up()
		lastrest = world.time
		return TRUE
	else
		return FALSE

/datum/keybinding/living/search
	hotkey_keys = list() // Unbound by default; ShiftG was freed for the spell alt-mode toggle. Rebind to taste.
	name = "search"
	full_name = "Search"
	description = "Search the area around you for hidden items or compartments."

/datum/keybinding/living/search/down(client/user)
	var/mob/living/L = user.mob
	if (isliving(L))
		L.look_around()

/datum/keybinding/living/alt_grip
	hotkey_keys = list("B")
	name = "alt_grip"
	full_name = "Alt Grip"
	description = "Switch to an alternate grip on the held weapon, such as mordhau."

/datum/keybinding/living/alt_grip/down(client/user)
	var/mob/living/L = user.mob
	if(!isliving(L))
		return FALSE
	var/obj/item/I = L.get_active_held_item()
	if(I)
		I.rmb_self(L, keybind = TRUE)
		return TRUE
	return FALSE

//layer shifting

/datum/keybinding/living/pixel_shift_layerup
	hotkey_keys = list("CtrlShiftNortheast")
	name = "pixel_shift_layerup"
	full_name = "Pixel-Shift Layer Up"
	description = ""
	var/lastrest = 0

/datum/keybinding/living/pixel_shift_layerup/down(client/user)
	var/mob/living/M = user.mob
	if(!isliving(M))
		return FALSE
	if(M.pixelshift_layer <= 0.04)
		M.is_shifted = TRUE
		M.pixelshift_layer = M.pixelshift_layer + 0.01
		M.layer = 4 + M.pixelshift_layer
	return TRUE

/datum/keybinding/living/pixel_shift_layerdown
	hotkey_keys = list("CtrlShiftSoutheast")
	name = "pixel_shift_layerdown"
	full_name = "Pixel-Shift Layer Down"
	description = ""
	var/lastrest = 0

/datum/keybinding/living/pixel_shift_layerdown/down(client/user)
	var/mob/living/M = user.mob
	if(!isliving(M))
		return FALSE
	if(M.pixelshift_layer >= -0.04)
		M.is_shifted = TRUE
		M.pixelshift_layer = M.pixelshift_layer - 0.01
		M.layer = 4 + M.pixelshift_layer
	return TRUE

// ** Action Buttons **
// I stopped at 6 because it is probably the maximum number you can comfortably reach on keyboard
/datum/keybinding/living/actions
	var/action_taken = 1
/datum/keybinding/living/actions/down(client/user)
	if(!isliving(user.mob))
		return FALSE
	var/mob/living/C = user.mob
	var/datum/hud/H = C.hud_used
	if(H?.rearrange_mode)
		H.rearrange_hint(C)
		return TRUE
	var/count = 0
	for(var/datum/action/A as anything in C.actions)
		var/atom/movable/screen/movable/action_button/B = H ? A.viewers[H] : null
		if(B && B.moved)
			continue
		count++
		if(count == action_taken)
			A.Trigger()
			return TRUE
	return FALSE

/datum/keybinding/living/actions/action_1
	hotkey_keys = list("Alt1")
	name = "action_1"
	full_name = "Action 1"
	description = "Select the first action."
	category = CATEGORY_HUMAN
	action_taken = 1

/datum/keybinding/living/actions/action_2
	hotkey_keys = list("Alt2")
	name = "action_2"
	full_name = "Action 2"
	description = "Select the second action."
	category = CATEGORY_HUMAN
	action_taken = 2

/datum/keybinding/living/actions/action_3
	hotkey_keys = list("Alt3")
	name = "action_3"
	full_name = "Action 3"
	description = "Select the third action."
	category = CATEGORY_HUMAN
	action_taken = 3

/datum/keybinding/living/actions/action_4
	hotkey_keys = list("Alt4")
	name = "action_4"
	full_name = "Action 4"
	description = "Select the fourth action."
	category = CATEGORY_HUMAN
	action_taken = 4

/datum/keybinding/living/actions/action_5
	hotkey_keys = list("Alt5")
	name = "action_5"
	full_name = "Action 5"
	description = "Select the fifth action."
	category = CATEGORY_HUMAN
	action_taken = 5

/datum/keybinding/living/actions/action_6
	hotkey_keys = list("Alt6")
	name = "action_6"
	full_name = "Action 6"
	description = "Select the sixth action."
	category = CATEGORY_HUMAN
	action_taken = 6

/datum/keybinding/living/actions/action_7
	hotkey_keys = list("Alt7")
	name = "action_7"
	full_name = "Action 7"
	description = "Select the seventh action."
	category = CATEGORY_HUMAN
	action_taken = 7


/datum/keybinding/living/actions/action_8
	hotkey_keys = list("Alt8")
	name = "action_8"
	full_name = "Action 8"
	description = "Select the eighth action."
	category = CATEGORY_HUMAN
	action_taken = 8


/datum/keybinding/living/actions/action_9
	hotkey_keys = list("Alt9")
	name = "action_9"
	full_name = "Action 9"
	description = "Select the ninth action."
	category = CATEGORY_HUMAN
	action_taken = 9
