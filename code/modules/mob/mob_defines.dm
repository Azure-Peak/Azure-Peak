/**
	* The mob, usually meant to be a creature of some type
	*
	* Has a client attached that is a living person (most of the time), although I have to admit
	* sometimes it's hard to tell they're sentient
	*
	* Has a lot of the creature game world logic, such as health etc
	*/
/mob
	datum_flags = DF_USE_TAG
	density = TRUE
	layer = MOB_LAYER
	animate_movement = SLIDE_STEPS
	hud_possible = list(ANTAG_HUD)
	mouse_drag_pointer = MOUSE_ACTIVE_POINTER
	throwforce = 10
	vis_flags = VIS_INHERIT_PLANE

	//FOV STUFF
	plane = GAME_PLANE_FOV_HIDDEN

	var/lighting_alpha = LIGHTING_PLANE_ALPHA_VISIBLE
	var/datum/mind/mind
	var/static/next_mob_id = 0

///Cursor icon used when holding shift over things
	var/examine_cursor_icon = 'icons/effects/mousemice/human_looking.dmi'

	/// List of movement speed modifiers applying to this mob
	var/list/movespeed_modification				//Lazy list, see mob_movespeed.dm
	/// The calculated mob speed slowdown based on the modifiers list
	var/cached_multiplicative_slowdown
	/// List of action hud items the user has
	var/list/datum/action/actions = list()
	/// A special action? No idea why this lives here
	var/list/datum/action/chameleon_item_actions

	/// Whether a mob is alive or dead. TODO: Move this to living - Nodrak (2019, still here)
	var/stat = CONSCIOUS

	/* A bunch of this stuff really needs to go under their own defines instead of being globally attached to mob.
	A variable should only be globally attached to turfs/objects/whatever, when it is in fact needed as such.
	The current method unnecessarily clusters up the variable list, especially for humans (although rearranging won't really clean it up a lot but the difference will be noticeable for other mobs).
	I'll make some notes on where certain variable defines should probably go.
	Changing this around would probably require a good look-over the pre-existing code.
	*/

	/// The zone this mob is currently targeting
	var/zone_selected = BODY_ZONE_CHEST
	/// This is stupid but for the sake of surgery, mobs can target organ slots
	var/organ_slot_selected = ORGAN_SLOT_HEART

	var/computer_id = null
	var/list/logging = list()

	/// The machine the mob is interacting with (this is very bad old code btw)
	var/obj/machinery/machine = null

	/// Tick time the mob can next move
	var/next_move = null
	var/next_rmove = null
	var/next_lmove = null
	var/used_hand = 1

	/**
		* Magic var that stops you moving and interacting with anything
		*
		* Set when you're being turned into something else and also used in a bunch of places
		* it probably shouldn't really be
		*/
	var/notransform = null	//Carbon

	/// Is the mob blind
	var/eye_blind = 0		//Carbon
	/// Does the mob have blurry sight
	var/eye_blurry = 0		//Carbon
	/// What is the mobs real name (name is overridden for disguises etc)
	var/real_name = null


	/**
		* back up of the real name during admin possession
		*
		* If an admin possesses an object it's real name is set to the admin name and this
		* stores whatever the real name was previously. When possession ends, the real name
		* is reset to this value
		*/
	var/name_archive //For admin things like possession

	/// Default body temperature
	var/bodytemperature = BODYTEMP_NORMAL	//310.15K / 98.6F
	/// Drowsyness level of the mob
	var/drowsyness = 0//Carbon
	/// Dizziness level of the mob
	var/dizziness = 0//Carbon
	/// Jitteryness level of the mob
	var/jitteriness = 0//Carbon
	/// Hunger level of the mob
	var/nutrition = NUTRITION_LEVEL_START_MIN // randomised in Initialize
	var/hydration = HYDRATION_LEVEL_START_MIN
	/// Satiation level of the mob
	var/satiety = 0//Carbon

	/// How many ticks this mob has been over reating
	var/overeatduration = 0		// How long this guy is overeating //Carbon

	/// The current intent of the mob
	var/datum/intent/a_intent = INTENT_HELP//Living
	var/datum/intent/o_intent = INTENT_HELP
	var/datum/rmb_intent/rmb_intent //Living
	var/datum/intent/used_intent
	var/datum/intent/mmb_intent
	/// List of possible intents a mob can have
	var/list/possible_mmb_intents = list()
	var/list/possible_a_intents = list()//Living
	var/list/possible_offhand_intents = list()//Living
	var/list/possible_rmb_intents = list()
	var/list/base_intents = list() //bare hand intents
	var/datum/special_intent/unarmed_special //fallback special intent when no weapon is held
	var/l_index = 1
	var/r_index = 1
	var/r_ua_index = 1
	var/l_ua_index = 1
	var/oactive = FALSE //offhand active
	/// The movement intent of the mob (run/wal)
	var/m_intent = MOVE_INTENT_WALK//Living

	/// The last known IP of the client who was in this mob
	var/lastKnownIP = null

	/// movable atoms buckled to this mob
	var/atom/movable/buckled = null//Living
	/// movable atom we are buckled to
	var/atom/movable/buckling

	//Hands
	///What hand is the active hand
	var/active_hand_index = 1
	/**
		* list of items held in hands
		*
		* len = number of hands, eg: 2 nulls is 2 empty hands, 1 item and 1 null is 1 full hand
		* and 1 empty hand.
		*
		* NB: contains nulls!
		*
		* held_items[active_hand_index] is the actively held item, but please use
		* get_active_held_item() instead, because OOP
		*/
	var/list/held_items = list()

	//HUD things

	/// Storage component (for mob inventory)
	var/datum/component/storage/active_storage
	/// Active hud
	var/datum/hud/hud_used = null
	/// I have no idea tbh
	var/research_scanner = FALSE

	/// Is the mob throw intent on
	var/in_throw_mode = 0

	/// What job does this mob have
	var/job = null//Living
	/// Job title shown on examine in place of the real one.
	var/fake_title
	var/migrant_type = null
	var/advjob = null
	var/datum/advclass/licker_subclass = null

	/// A list of factions that this mob is currently in, for hostile mob targetting, amongst other things
	var/list/faction = list(FACTION_NEUTRAL)

	/// The current client inhabiting this mob. Managed by login/logout
	/// This exists so we can do cleanup in logout for occasions where a client was transfere rather then destroyed
	/// We need to do this because the mob on logout never actually has a reference to client
	/// We also need to clear this var/do other cleanup in client/Destroy, since that happens before logout
	var/client/canon_client

	/// Can this mob enter shuttles
	var/move_on_shuttle = 1

	///The last mob/living/carbon to push/drag/grab this mob (exclusively used by slimes friend recognition)
	var/mob/living/carbon/LAssailant = null

	/**
		* construct spells and mime spells.
		*
		* Spells that do not transfer from one mob to another and can not be lost in mindswap.
		* obviously do not live in the mind
		*/
	var/list/mob_spell_list = list()


	/// bitflags defining which status effects can be inflicted (replaces canknockdown, canstun, etc)
	var/status_flags = CANSTUN|CANKNOCKDOWN|CANUNCONSCIOUS|CANPUSH

	/// Can they interact with station electronics
	var/has_unlimited_silicon_privilege = 0

	///Used by admins to possess objects. All mobs should have this var
	var/obj/control_object

	///Calls relay_move() to whatever this is set to when the mob tries to move
	var/atom/movable/remote_control

	/**
		* The sound made on death
		*
		* leave null for no sound. used for *deathgasp
		*/
	var/deathsound

	///the current turf being examined in the stat panel
	var/turf/listed_turf = null

	///The list of people observing this mob.
	var/list/observers = null

	///List of progress bars this mob is currently seeing for actions
	var/list/progressbars = null	//for stacking do_after bars

	///Allows a datum to intercept all click calls this mob is the source of
	var/datum/click_intercept

	///Currently-channeling spell_cooldown datum, set by on_start_charge() and cleared by end_charging().
	///Cached so checkdefense() can block parry without iterating /actions on every incoming swing.
	var/datum/action/cooldown/spell/channeling_spell
	// Cancel streak meant to prevent scummy canceling nonstop
	var/spell_cancel_streak = 0

	///For storing what do_after's someone has, key = string, value = amount of interactions of that type happening.
	var/list/do_afters

	///THe z level this mob is currently registered in
	var/registered_z = null

	var/memory_throttle_time = 0

	var/list/alerts = list() // contains /atom/movable/screen/alert only // On /mob so clientless mobs will throw alerts properly
	var/list/screens = list()
	var/list/client_colours = list()
	var/hud_type = /datum/hud

	var/datum/hSB/sandbox = null

	var/bloody_hands = 0
	var/bloody_hands_color

	var/datum/focus //What receives our keyboard inputs. src by default

	//Whether the mob is updating glide size when movespeed updates or not
	var/updating_glide_size = TRUE

	var/atkreleasing = 0
	var/atkswinging = 0

	//target goes here
	var/mob/targetting = null
	var/temptarget = FALSE
	var/fixedeye = FALSE
	var/tempfixeye = FALSE //targetting
	var/facing_locked = FALSE
	var/image/targeti
	var/image/swingi
	var/rautoaiming = FALSE //targets any mob on a turf with rmb or lmb
	var/lautoaiming = FALSE
	var/unarmed_delay = 8 //delay before an unarmed attack goes off
	var/boxaim = FALSE
	var/mob/swingtarget = null

	var/list/attack_grunts = null
	var/list/takedamage_grunts = null

	var/canparry = FALSE
	var/candodge = FALSE

	var/dodge_sound = 'sound/combat/dodge.ogg'
	var/parry_sound = "unarmparry"

	var/dodgecd = FALSE

	var/setparrytime = 12
	var/dodgetime = 0
	var/max_dodge = MAX_DODGE_START
	var/parrydelay = 12
	var/magearmor = 0

	var/last_dodge = 0
	var/last_parry = 0
	var/last_deflect_recoil = 0

	var/last_used_double_attack = 0 //Used for Dual Wielder virtue, holds the timer since the double attack was last used
	var/dualwieldpitythreshhold = 2 //dual attack every 3rd
	var/dualwieldpitystacks = 0 //used to count dual wield attacks

	var/next_emote = 0
	var/next_me_emote = 0
	var/lastpoint = 0

	var/mobid = 0 //incremented on spawn

	var/cmode = 0
	var/d_intent = INTENT_PARRY
	var/islatejoin = FALSE
	var/obj/effect/proc_holder/ranged_ability //Any ranged ability the mob has, as a click override

	var/list/mob_timers = list()

	var/music_playing = FALSE
	/// Tracker for amount of turfs we sprinted over, for things like bumping and charging
	var/sprinted_tiles = 0
	var/sprint_dir = 1
	/// Coordinates the current sprint started from, for charge attack logs
	var/sprint_start_coord

	/// Whether the mob is pixel shifted or not
	var/is_shifted = FALSE

	///////TYPING INDICATORS///////
	/// Set to true if we want to show typing indicators.
	var/typing_indicator_enabled = FALSE
	/// The timer that will remove our indicator for early aborts (like when an user finishes their message)
	var/typing_indicator_timerid
	/// The shared typing indicator currently attached to our vis_contents, or null if not typing. DO NOT RUNTIME ASSIGN OTHER THAN FROM SHOW/CLEAR.
	var/obj/effect/overlay/typing_indicator/typing_indicator_current
	/// TRUE if we set KEEP_TOGETHER on the mob to make the indicator follow our transform (and need to clear it on stop).
	var/typing_indicator_added_keep_together = FALSE

	// The last tick where we manually moved, or clicked on something in-world. Useful for preventing abuse of mobs with AFK players.
	var/last_client_interact = 0

	var/datum/weakref/offered_item_ref


	/// cooldown for the next time this person can offer
	COOLDOWN_DECLARE(offer_cooldown)
	/// cooldown for certain chatspammy messages. currently, only used for the niche case of NODROP_LITE
	COOLDOWN_DECLARE(chat_antispam)
