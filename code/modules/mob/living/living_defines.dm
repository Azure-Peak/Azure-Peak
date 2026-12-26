

/mob/living
	see_invisible = SEE_INVISIBLE_LIVING
	sight = 0
	see_in_dark = 8
	hud_possible = list(ANTAG_HUD)

	typing_indicator_enabled = TRUE

	var/resize = 1 //Badminnery resize
	var/npc_tactics = NPC_TACTICS_TRAINED
	var/lastattacker = null
	var/lastattackerckey = null
	var/datum/weakref/lastattacker_weakref = null
	/// Blood Toll bucket key (STATS_KILLED_*); set on NPC subtypes that should tally on death. See code/__HELPERS/blood_toll.dm
	var/blood_toll_bucket = null

	//Health and life related vars
	var/maxHealth = 100 //Maximum health that should be possible.
	var/health = 100	//A mob's health

	//Damage related vars, NOTE: THESE SHOULD ONLY BE MODIFIED BY PROCS
	var/bruteloss = 0	//Brutal damage caused by brute force (punching, being clubbed by a toolbox ect... this also accounts for pressure damage)
	var/oxyloss = 0		//Oxygen depravation damage (no air in lungs)
	var/toxloss = 0		//Toxic damage caused by being poisoned or radiated
	var/fireloss = 0	//Burn damage caused by being way too hot, too cold or burnt.
	var/cloneloss = 0	//Damage caused by being cloned or ejected from the cloner early. slimes also deal cloneloss damage to victims
	var/staminaloss = 0		//Stamina damage, or exhaustion. You recover it slowly naturally, and are knocked down if it gets too high. Holodeck and hallucinations deal this.
	var/crit_threshold = HEALTH_THRESHOLD_CRIT // when the mob goes from "normal" to crit

	var/mobility_flags = MOBILITY_FLAGS_DEFAULT

	var/resting = FALSE
	var/rest_locked_until = 0
	var/wallpressed = FALSE
	var/climbing = FALSE

	var/pixelshift_layer = 0

	var/lying = 0			//number of degrees. DO NOT USE THIS IN CHECKS. CHECK FOR MOBILITY FLAGS INSTEAD!!
	var/lying_prev = 0		//last value of lying on update_mobility

	var/confused = 0	//Makes the mob move in random directions.

	var/hallucination = 0 //Directly affects how long a mob will hallucinate for

	var/last_special = 0 //Used by the resist verb, likely used to prevent players from bypassing next_move by logging in/out.
	var/timeofdeath = 0
	var/last_logout_time = 0
	var/disconnected_admin_alert_timer
	var/disconnected_admin_alert_sent = FALSE

	var/infected = FALSE //Used to tell if the mob is in progress of turning into deadite

	//Allows mobs to move through dense areas without restriction. For instance, in space or out of holder objects.
	var/incorporeal_move = FALSE //FALSE is off, INCORPOREAL_MOVE_BASIC is normal, INCORPOREAL_MOVE_SHADOW is for ninjas
									//and INCORPOREAL_MOVE_JAUNT is blocked by holy water/salt

	var/list/roundstart_quirks

	var/list/surgeries //a list of surgery steps. generally empty, they're added when the player is performing them.

	var/now_pushing = null //used by living/Bump() and living/PushAM() to prevent potential infinite loop.

	var/cameraFollow = null

	var/tod = null // Time of death

	/// The boolean "Are we on fire?" var.
	var/on_fire = FALSE
	/// Helper vars for quick access to firestacks, these should be updated every time firestacks are adjusted
	var/fire_stacks = 0
	/// Rate at which fire stacks should decay from this mob
	var/fire_stack_decay_rate = -0.05

	var/bloodcrawl = 0 //0 No blood crawling, BLOODCRAWL for bloodcrawling, BLOODCRAWL_EAT for crawling+mob devour
	var/holder = null //The holder for blood crawling
	var/ventcrawler = 0 //0 No vent crawling, 1 vent crawling in the nude, 2 vent crawling always
	var/limb_destroyer = 0 //1 Sets AI behavior that allows mobs to target and dismember limbs with their basic attack.

	var/mob_size = MOB_SIZE_HUMAN
	var/mob_biotypes = MOB_ORGANIC
	var/metabolism_efficiency = 1 //more or less efficiency to metabolize helpful/harmful reagents and regulate body temperature..
	var/has_limbs = 0 //does the mob have distinct limbs?(arms,legs, chest,head)

	var/list/pipes_shown = list()
	var/last_played_vent

	var/smoke_delay = 0 //used to prevent spam with smoke reagent reaction on mob.

	var/bubble_icon = "default" //what icon the mob uses for speechbubbles

	var/last_bumped = 0
	var/unique_name = 0 //if a mob's name should be appended with an id when created e.g. Mob (666)

	var/list/butcher_results = null //these will be yielded from butchering with a probability chance equal to the butcher item's effectiveness
	var/list/guaranteed_butcher_results = null //these will always be yielded from butchering
	var/butcher_difficulty = 0 //effectiveness prob. is modified negatively by this amount; positive numbers make it more difficult, negative ones make it easier

	var/is_jumping = 0 //to differentiate between jumping and thrown mobs

	var/hellbound = 0 //People who've signed infernal contracts are unrevivable.

	var/list/weather_immunities = list()

	var/stun_absorption = null //converted to a list of stun absorption sources this mob has when one is added

	var/blood_volume = BLOOD_VOLUME_NORMAL //how much blood the mob has

	var/see_override = 0 //0 for no override, sets see_invisible = see_override in silicon & carbon life process via update_sight()

	var/list/status_effects //a list of all status effects the mob has
	var/druggy = 0

	//Speech
	var/stuttering = 0
	var/slurring = 0
	var/cultslurring = 0
	var/derpspeech = 0

	var/list/implants = null

	var/datum/language/selected_default_language

	var/last_words	//used for database logging

	var/list/obj/effect/proc_holder/abilities = list()

	var/item_state // iconstate for when we get turned into an item

	var/ventcrawl_layer = PIPING_LAYER_DEFAULT
	var/losebreath = 0

	var/slowed_by_drag = TRUE //Whether the mob is slowed down when dragging another prone mob

	var/list/ownedSoullinks //soullinks we are the owner of
	var/list/sharedSoullinks //soullinks we are a/the sharer of

	var/max_energy = 1000
	var/max_stamina = 100
	var/energy = 1000
	var/stamina = 0 // Stamina. In reality this is stamina damage and the higher it is the worse it is.

	var/last_fatigued = 0
	var/last_ps = 0

	var/ambushable = 0
	var/threat_point = 0 // Threat Point cost for the ambush budget system. Set on NPC subtypes.
	var/ambush_faction = "" // Faction tag for ambush same/wrong-faction purchasing. Separate from mob faction list.
	var/boss_class
	var/boss_name_file
	var/boss_female_name_file
	var/gm_name // Display label in the game master panel. Unset derives one from the type path.
	var/gm_category // Filter category in the game master panel. Unset uses the primary faction.
	var/gm_hidden = FALSE // Keep this type out of the game master panel entirely.
	var/datum/npc_archetype/npc_archetype // NPC Archetype that is composed from multiple components to make them more reusable

	var/datum/fellowship/current_fellowship
	var/list/incoming_fellowship_invites = list() // list of /datum/weakref to /datum/fellowship; kept in sync with fellowship.pending_invites

	// Tracks whether mob is in surrendering state (right-click combat button)
	var/surrendering = 0

	// Tracks whether mob is in compliance mode (middle-click combat button)
	var/compliance = 0

	var/defprob = 50 //base chance to defend against this mob's attacks, for simple mob combat
	var/pack_swing_ready_at = 0
	var/encumbrance = 0

	var/eyesclosed = 0
	var/fallingas = 0
	var/is_asleep = FALSE

	var/bleed_rate = 0 //how much are we bleeding
	var/bleedsuppress = 0 //for stopping bloodloss, eventually this will be limb-based like bleeding
	/// Bloody prints a large creature has left to leave after stepping in fresh blood
	var/bloodsteps = 0
	/// Colour of the blood those prints are made with
	var/stepcolour

	var/list/next_attack_msg = list()

	///The NAME (not the reference) of the mob's summoner and probable master.
	var/summoner = null

	/// This is for highlighting marks in track.dm
	var/mob/living/current_mark

	var/datum/component/personal_crafting/craftingthing

	var/obj/item/grabbing/r_grab = null
	var/obj/item/grabbing/l_grab = null
	/// Keeps the current grab valid while a stair or ladder moves both endpoints.
	var/atom/movable/z_travel_pull_target

	var/datum/sex_controller/sexcon

	var/last_integ_sound

	var/last_dir_change = 0

	var/list/death_trackers = list()

	var/rot_type = /datum/component/rot/simple

	var/list/mob_descriptors
	var/list/custom_descriptors

	/**This variable updated in mob_movement.dm primarily. Mainly a shitcode measure for existing shitcode because this is SHITCODE!
		* All it does is track when a mob is sneaking so we don't have to constantly reset alpha values as this fucks with how things are intended to be.
		* if you really need to cancel someone who is sneaking, call update_sneak_invis(TRUE).*/
	var/rogue_sneaking = FALSE
	/* Can be used to change the lighting threshholds at which players can sneak.*/
	var/rogue_sneaking_light_threshhold = 0.15

	var/voice_pitch = 1

	var/domhand = 0

	var/pet_passive = FALSE

	var/list/summoned_minions
	var/attack_relay_refs = 0
	var/attack_relay_self_added = FALSE

	var/cmode_music_override = list() // set by prefs or the verb, ignored if empty
	var/cmode_music_override_name // solely for autoselecting as a spawned-in mob
	var/last_heard_raw_message //to prevent repeated messages from spamming

	/// If the character has prominent mob descriptors, they'll make extra noise
	var/loud_sneaking = FALSE

	/// Parry timer for projectiles post-attack. Hooks into the attack animation, so is fairly clunky.
	var/projectile_parry_timer

	var/tempatarget = null
	var/pegleg = 0			//Handles check & slowdown for peglegs. Fuckin' bootleg, literally, but hey it at least works.
	var/burialrited = FALSE

	/// Toggle delay for Specials, or really anything else that you don't want input spam to instantly cycle through.
	var/toggle_delay = 1 SECONDS
	/// Toggle timer for Specials, or really anything else that you don't want input spam to instantly cycle through.
	var/toggle_timer

	/// Whether we are in a swingdelay, used to check for disrupted swingdelays.
	var/swing_state = FALSE
	/// Whether we are mid-climb-action, so an incoming attack can disrupt it. Distinct from climbing (wall hang).
	var/mid_climb = FALSE
	/// This one's for when you're choking to death.
	var/last_gasp
	/// Fixes to the hunger/thirst nonsense, stuffing them in species rather than mob.
	var/hunger_stage
	var/thirst_stage
	var/vitae_stage

	/// Had to put this here because attack() is not used solely by humans. That's fucked up, manne.
	var/dualwield_attack_count = 0
	var/dualwield_processing = FALSE
	var/dualwield_finisher = FALSE
	var/dualwield_resets_in = 0
	var/dualwield_buff_cd = 0

	/// "In Combat" timer that is used to prevent stealth and a few other mechanics while active.
	var/in_combat_until

	/// Bypasses positioning and exposure checks entirely
	var/freeuse = FALSE

	/// ass list [id] = /datum/status_effect.
	var/alist/status_effects_by_id // Now hopefully /living will lead to this again.

	/// i hate this, AKA, grace window against wake/sleep spam
	var/sleep_wake_timer

	/// Offerings taken from the altar in the current theft window.
	var/altar_theft_count = 0
	/// world.time at which the theft count starts over.
	var/altar_theft_window_end = 0
