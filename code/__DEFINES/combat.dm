/*ALL DEFINES RELATED TO COMBAT GO HERE*/

/// Alternate attack defines. Return these at the end of procs like afterattack_secondary.
/// Calls the normal attack proc. For example, if returned in afterattack_secondary, will call afterattack.
/// Will continue the chain depending on the return value of the non-alternate proc, like with normal attacks.
#define SECONDARY_ATTACK_CALL_NORMAL 1

/// Cancels the attack chain entirely.
#define SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN 2

/// Proceed with the attack chain, but don't call the normal methods.
#define SECONDARY_ATTACK_CONTINUE_CHAIN 3

//Damage and status effect defines

//Damage defines //TODO: merge these down to reduce on defines
#define BRUTE		"brute"
#define BURN		"fire"
#define TOX			"toxin"
#define OXY			"oxygen"
#define CLONE		"clone"
#define STAMINA	"stamina"
#define BRAIN		"brain"

//Omnibus'ing melee attack types
#define MELEE_TYPES list("blunt", "slash", "stab")

//bitflag damage defines used for suicide_act
#define BRUTELOSS					(1<<0)
#define FIRELOSS					(1<<1)
#define TOXLOSS					(1<<2)
#define OXYLOSS					(1<<3)
#define SHAME						(1<<4)
#define MANUAL_SUICIDE				(1<<5)	//suicide_act will do the actual killing.
#define MANUAL_SUICIDE_NONLETHAL	(1<<6)	//when the suicide is conditionally lethal

#define EFFECT_STUN			"stun"
#define EFFECT_KNOCKDOWN	"knockdown"
#define EFFECT_UNCONSCIOUS	"unconscious"
#define EFFECT_PARALYZE		"paralyze"
#define EFFECT_IMMOBILIZE	"immobilize"
#define EFFECT_IRRADIATE	"irradiate"
#define EFFECT_STUTTER		"stutter"
#define EFFECT_SLUR		"slur"
#define EFFECT_EYE_BLUR		"eye_blur"
#define EFFECT_DROWSY		"drowsy"
#define EFFECT_JITTER		"jitter"

//Bitflags defining which status effects could be or are inflicted on a mob
#define CANSTUN			(1<<0)
#define CANKNOCKDOWN	(1<<1)
#define CANUNCONSCIOUS	(1<<2)
#define CANPUSH			(1<<3)
#define GODMODE			(1<<4)
#define GODMODE_TARGETABLE	(1<<5)

#define GODMODE_HIDDEN(M) (((M).status_flags & GODMODE) && !((M).status_flags & GODMODE_TARGETABLE))

//Health Defines
#define HEALTH_THRESHOLD_CRIT 0
#define HEALTH_THRESHOLD_FULLCRIT 0
#define HEALTH_THRESHOLD_DEAD -100

#define HEALTH_THRESHOLD_NEARDEATH -90 //Not used mechanically, but to determine if someone is so close to death they hear the other side

#define STRENGTH_SOFTCAP 14	//STR value past which we get diminishing returns in our damage calculations.
#define STRENGTH_MULT 0.1	//STR multiplier per STR point up to the softcap. Works as a %-age. 0.1 = 10% per point.
#define STRENGTH_CAPPEDMULT 0.03	//STR multiplier per STR point past the softcap
//RANGED DEFINES

#define RANGED_DRAW_STR_BASELINE 10
GLOBAL_LIST_INIT(ranged_draw_curve, list(1, 0.79, 0.58, 0.33, 0.17, 0.08, 0))
#define RANGED_ARC_DRAW_EXTRA 3
#define RANGED_ARC_DRAW_FLOOR_EXTRA 2

#define BOW_DRAW_BASE 20
#define BOW_DRAW_FLOOR 8
#define SHORTBOW_DRAW_BASE 17
#define SHORTBOW_DRAW_FLOOR 7.5
#define LONGBOW_DRAW_BASE 26
#define LONGBOW_DRAW_FLOOR 13
#define LONGBOW_DRAW_PER_STR 1.5
#define SLING_DRAW_BASE 18 // Used to be faster shooting than recurve due to perception counting twice. Let it keep its speed advantage but not too much.
#define SLING_DRAW_FLOOR 8


#define CROSSBOW_DRAW_BASE 16
#define CROSSBOW_DRAW_FLOOR 6
#define CROSSBOW_DRAW_PER_SKILL 1.5
#define SLURBOW_DRAW_BASE 10
#define SLURBOW_DRAW_FLOOR 1
#define SLURBOW_DRAW_PER_SKILL 4.25
#define SLURBOW_ARC_DRAW_FLOOR_EXTRA 9
#define HEAVY_CROSSBOW_DRAW_BASE 24
#define HEAVY_CROSSBOW_DRAW_FLOOR 10
#define HEAVY_CROSSBOW_DRAW_PER_SKILL 2
#define CROSSBOW_ONEHANDED_DRAW_MULT 1.5
#define CROSSBOW_ONEHANDED_ARC_DRAW_MULT 2

// For archer, whose damage scales massively with PER, we make skill their main determinator of accuracy and ROF, while decoupling PER from accuracy and making it scale damage.
#define ACC_RANGED_BASE 15
#define ACC_RANGED_PER_SKILL 15
// While for Mage, where I have made Arcyne Armament a pseudo melee skills, and INT their primary CDR and Cost scalar, we uses PER so that their build need more than one stat to function well, in place of skills. The accuracy is 10 as a baseline (15 - 10 = 5 * 15 = +75 + 15 = 90% accuracy at 15 perception, i.e. capping out vs limb)
#define ACC_SPELL_PER_BASELINE 10
#define ACC_SPELL_PER_STEP 15
#define ACC_RANGED_FLOOR 0
#define ACC_RANGED_VISUAL_REACH 7
#define ACC_RANGED_FARSIGHT_PENALTY 10
#define ACC_RANGED_ZCROSS_PENALTY 20
#define ZCROSS_STRIKE_DELAY TELEGRAPH_DODGEABLE
#define ZCROSS_RANGED_STRIKE_DELAY TELEGRAPH_SKILLSHOT
#define ACC_RANGED_NPC_BASE 60
#define RANGED_ULTRA_PRECISE_HIT_PENALTY -25
#define RANGED_MAX_PRECISE_HIT_CHANCE 90
#define RANGED_PRECISE_HIT_PENALTY -10

#define RANGED_PER_DAMAGE_BASELINE 10
#define RANGED_PER_DAMAGE_SOFTCAP 15	//PER value past which ranged damage scaling has diminishing returns.
#define RANGED_PER_DAMAGE_MULT 0.1	//PER multiplier per point up to the softcap. 0.1 = 10% per point.
#define RANGED_PER_DAMAGE_CAPPEDMULT 0.03	//PER multiplier per point past the softcap. 0.03 = 3% per point.
#define RANGED_SPREAD_JITTER 1.4 // Add jitter to a shot's spread to get the final angle
#define RANGED_PER_DAMAGE_FLOOR 0

#define RANGED_UNCHARGED_SPREAD 150
#define RANGED_EARLY_RELEASE_ACC_PENALTY 0
#define RANGED_EARLY_RELEASE_EMBED_MULT 1
#define BOW_EARLY_RELEASE_ACC_PENALTY 15
#define BOW_EARLY_RELEASE_EMBED_MULT 0.5

#define RANGED_HOLD_GRACE 2 SECONDS // +0.5 seconds over mage
// As you sacrifice all defenses when you do this
#define RANGED_HOLD_GRACE_MAX 3 SECONDS
#define RANGED_HOLD_GRACE_PER_BASELINE 10
#define RANGED_HOLD_GRACE_PER_BONUS 0.2 SECONDS
#define RANGED_HOLD_RAMP 2
#define RANGED_HOLD_RAMP_WINDOW 40
#define BOW_CHARGEDRAIN 0.5
#define SHORTBOW_CHARGEDRAIN 0.4
#define SLING_CHARGEDRAIN 0.4

#define RANGED_NPC_DRAIN_MULT 0.5
#define RANGED_LETDOWN_DRAIN_MULT 0.5
#define BOW_RELEASEDRAIN 11
#define SHORTBOW_RELEASEDRAIN 9
#define RECURVE_RELEASEDRAIN 14
#define LONGBOW_RELEASEDRAIN 18
#define SLING_RELEASEDRAIN 8
#define RANGED_HOLD_SPREAD_MAX 60

#define QUIVER_CAPACITY_SHEAF 24 // Quiver used to hold 30, was nerfed to 20, and that made their logistics kinda rough. So instead as a halfway compromise we'll go for 24 - a Sheaf, which is also a historical amount of arrow measurement.
#define QUIVER_CAPACITY_BOLT 16
#define QUIVER_CAPACITY_SIEGE 8
#define QUIVER_CAPACITY_SLING 40
#define QUIVER_CAPACITY_JAVELIN 20
#define ARROW_SMITH_BATCH 12
#define BOLT_SMITH_BATCH 16 // CBA to make you smith 8 bolts at once and I guess they can have an economic advantage

//Actual combat defines

//click cooldowns, in tenths of a second, used for various combat actions
#define CLICK_CD_EXHAUSTED 60
#define CLICK_CD_TRACKING 30
#define CLICK_CD_WRESTLING 30
#define CLICK_CD_SLEUTH 10
#define CLICK_CD_GLACIAL 20	// Tier: Glacial
#define CLICK_CD_MASSIVE 18	// Tier: Extremely Sluggish
#define CLICK_CD_HEAVY 16		// Tier: Very Sluggish
#define CLICK_CD_DODGE 16
#define CLICK_CD_CHARGED 14	// Tier: Sluggish
#define CLICK_CD_MELEE 12		// Tier: Normal (baseline)
#define CLICK_CD_QUICK 10		// Tier: Quick
#define CLICK_CD_FAST 8		// Tier: Very Quick
#define CLICK_CD_INTENTCAP 6
#define CLICK_CD_RANGE 4
#define CLICK_CD_RAPID 2
#define CLICK_CD_CLICK_ABILITY 6
#define CLICK_CD_BREAKOUT 100
#define CLICK_CD_HANDCUFFED 10
#define CLICK_CD_RESIST 20
#define CLICK_CD_GRABBING 10
#define CLICK_CD_GRAB_RESIST 5

//Aimed / Swift defines
#define EXTRA_STAMDRAIN_SWIFSTRONG 10
#define CLICK_CD_MOD_SWIFT 0.75
#define CLICK_CD_MOD_AIMED 1.25

//Cuff resist speeds
#define FAST_CUFFBREAK 1
#define INSTANT_CUFFBREAK 2

// animation types
#define ATTACK_ANIMATION_BONK "bonk"
#define ATTACK_ANIMATION_SWIPE "swipe"
#define ATTACK_ANIMATION_THRUST "thrust"

// Intent Effective Range presets
#define EFF_RANGE_NONE 0
#define EFF_RANGE_EXACT 1
#define EFF_RANGE_ABOVE 2
#define EFF_RANGE_BELOW 3

// Damage multiplier for attacking outside of effective range. Also zeroes out penetration.
#define EFF_RANGE_MISS_DAMFACTOR 0.5

// Swingdelay presets
#define SWINGDELAY_NORMAL 1	//No penalties, we just swing.
#define SWINGDELAY_PENALTY 2 //We suffer a defensive penalty if struck during it. Otherwise, normal.
#define SWINGDELAY_CANCEL 3 //We have -no- defense during it, and it can be interrupted if we are hit.
#define SWINGDELAY_CANCELSLOW 4	//Same as cancel but our speed is also hardset to 10 for the delay.

//Grab levels
#define GRAB_PASSIVE				0
#define GRAB_AGGRESSIVE				1
#define GRAB_NECK					2
#define GRAB_KILL					3

//Grab breakout odds
#define BASE_GRAB_RESIST_CHANCE	30

//slowdown when in softcrit. Note that crawling slowdown will also apply at the same time!
#define SOFTCRIT_ADD_SLOWDOWN 1
//slowdown when crawling
#define CRAWLING_ADD_SLOWDOWN 7
//slowdown for dislocated limbs
#define DISLOCATED_ADD_SLOWDOWN 2
//slowdown for fractured limbs
#define FRACTURED_ADD_SLOWDOWN 3
//slowdown for armour class. movement speed only.
#define AC_LIGHT_SPDCAP 20
#define AC_MEDIUM_SPDCAP 13
#define AC_HEAVY_SPDCAP 11

//Attack types for checking shields/hit reactions
#define MELEE_ATTACK 1
#define UNARMED_ATTACK 2
#define PROJECTILE_ATTACK 3
#define THROWN_PROJECTILE_ATTACK 4
#define LEAP_ATTACK 5

//attack visual effects
#define ATTACK_EFFECT_PUNCH		"punch"
#define ATTACK_EFFECT_KICK		"kick"
#define ATTACK_EFFECT_SMASH		"smash"
#define ATTACK_EFFECT_CLAW		"claw"
#define ATTACK_EFFECT_SLASH		"slash"
#define ATTACK_EFFECT_DISARM	"disarm"
#define ATTACK_EFFECT_BITE		"bite"
#define ATTACK_EFFECT_MECHFIRE	"mech_fire"
#define ATTACK_EFFECT_MECHTOXIN	"mech_toxin"
#define ATTACK_EFFECT_BOOP		"boop" //Honk

// Tell us where a mob tends to aim with their attacks
#define MOB_AIM_GROUND	"ground"
#define MOB_AIM_LOW		"low"
#define MOB_AIM_LEVEL	"level"
#define MOB_AIM_HIGH	"high"

//hurrrddurrrr
#define QINTENT_BITE			1
#define QINTENT_JUMP			2
#define QINTENT_KICK			3
#define QINTENT_SPECIAL			4
#define QINTENT_GIVE			5
#define QINTENT_SPELL			6

//Intent blade class for dismember class
#define BCLASS_BLUNT		"blunt"
#define BCLASS_SMASH		"smashing"
#define BCLASS_DRILL		"drilling"
#define BCLASS_CUT			"slash"
#define BCLASS_CHOP			"chopping"
#define BCLASS_STAB			"stabbing"
#define BCLASS_PICK			"stab"
#define BCLASS_LASHING		"lashing"
#define BCLASS_PIERCE		"pierce"
#define BCLASS_TWIST		"twist"
#define BCLASS_PUNCH		"punch"
#define BCLASS_BITE			"bite"
#define BCLASS_BURN			"charring"
#define BCLASS_PUNISH		"punish"
#define BCLASS_EFFECT		"effect"
#define BCLASS_SUNDER		"sunder"
#define BCLASS_DISARM		"disarm"

//Material class (what material is striking)
#define MCLASS_GENERIC		1
#define MCLASS_WOOD			2
#define MCLASS_STONE		3
#define MCLASS_METAL		4

//lengths.
#define WLENGTH_SHORT		1		//can only attack legs from the ground. must grab if standing to attack
#define WLENGTH_NORMAL		2		//can only attack legs from ground. dont need to grab. maces, short swords, kicks
#define WLENGTH_LONG		3		//can attack chest and down from the ground. dont need to grab. swords 2h axes
#define WLENGTH_GREAT		4		//can attack any bodypart from ground. think spears

//attacktype
#define DULLING_CUT 1
#define DULLING_BASH 2
#define DULLING_BASHCHOP 3
#define DULLING_PICK 4 //rockwalls
#define DULLING_FLOOR 5 //floors, only attacked by overhead smash and chop intents like from 2hammers
#define DULLING_SHAFT_WOOD 6
#define DULLING_SHAFT_REINFORCED 7
#define DULLING_SHAFT_METAL 8
#define DULLING_SHAFT_GRAND 9
#define DULLING_SHAFT_CONJURED 10
//see get_complex_damage()

//NOTE: INTENT_HOTKEY_* defines are not actual intents!
//they are here to support hotkeys
#define INTENT_HOTKEY_LEFT	"left"
#define INTENT_HOTKEY_RIGHT "right"

//the define for visible message range in combat
#define COMBAT_MESSAGE_RANGE 5
#define DEFAULT_MESSAGE_RANGE 7

//Shove knockdown lengths (deciseconds)
#define SHOVE_KNOCKDOWN_SOLID 30
#define SHOVE_KNOCKDOWN_HUMAN 30
#define SHOVE_KNOCKDOWN_TABLE 30
#define SHOVE_KNOCKDOWN_COLLATERAL 10
#define KICK_STUN_ANIMAL (3 SECONDS)
#define KICK_STUN_ANIMAL_COLLATERAL (2 SECONDS)
#define KICK_STUN_MAX_SIZE MOB_SIZE_HUMAN
#define SHOVE_CHAIN_PARALYZE 40

//Shove slowdown
#define SHOVE_SLOWDOWN_LENGTH 30
#define SHOVE_SLOWDOWN_STRENGTH 0.85 //multiplier

//Shove disarming item list
GLOBAL_LIST_INIT(shove_disarming_types, typecacheof(list(
	/obj/item/gun,
)))


//Combat object defines

//Embedded objects
#define EMBEDDED_PAIN_CHANCE					15	//Chance for embedded objects to cause pain (damage user)
#define EMBEDDED_ITEM_FALLOUT					5	//Chance for embedded object to fall out (causing pain but removing the object)
#define EMBED_CHANCE							45	//Chance for an object to embed into somebody when thrown (if it's sharp)
#define EMBEDDED_PAIN_MULTIPLIER				2	//Coefficient of multiplication for the damage the item does while embedded (this*item.w_class)
#define EMBEDDED_FALL_PAIN_MULTIPLIER			5	//Coefficient of multiplication for the damage the item does when it falls out (this*item.w_class)
#define EMBEDDED_IMPACT_PAIN_MULTIPLIER			4	//Coefficient of multiplication for the damage the item does when it first embeds (this*item.w_class)
#define EMBED_THROWSPEED_THRESHOLD				4	//The minimum value of an item's throw_speed for it to embed (Unless it has embedded_ignore_throwspeed_threshold set to 1)
#define EMBEDDED_UNSAFE_REMOVAL_PAIN_MULTIPLIER 8	//Coefficient of multiplication for the damage the item does when removed without a surgery (this*item.w_class)
#define EMBEDDED_UNSAFE_REMOVAL_TIME			0	//A Time in ticks, total removal time = (this*item.w_class)

//Gun weapon weight
#define WEAPON_LIGHT 1
#define WEAPON_MEDIUM 2
#define WEAPON_HEAVY 3
//Gun trigger guards
#define TRIGGER_GUARD_ALLOW_ALL -1
#define TRIGGER_GUARD_NONE 0
#define TRIGGER_GUARD_NORMAL 1
//Gun bolt types
///Gun has a bolt, it stays closed while not cycling. The gun must be racked to have a bullet chambered when a mag is inserted.
///	Example: c20, shotguns, m90
#define BOLT_TYPE_STANDARD 1
///Gun has a bolt, it is open when ready to fire. The gun can never have a chambered bullet with no magazine, but the bolt stays ready when a mag is removed.
///	Example: Some SMGs, the L6
#define BOLT_TYPE_OPEN 2
///Gun has no moving bolt mechanism, it cannot be racked. Also dumps the entire contents when emptied instead of a magazine.
///	Example: Break action shotguns, revolvers
#define BOLT_TYPE_NO_BOLT 3
///Gun has a bolt, it locks back when empty. It can be released to chamber a round if a magazine is in.
///	Example: Pistols with a slide lock, some SMGs
#define BOLT_TYPE_LOCKING 4
//Sawn off nerfs
///accuracy penalty of sawn off guns
#define SAWN_OFF_ACC_PENALTY 25
///added recoil of sawn off guns
#define SAWN_OFF_RECOIL 1

//ammo box sprite defines
///ammo box will always use provided icon state
#define AMMO_BOX_ONE_SPRITE 0
///ammo box will have a different state for each bullet; <icon_state>-<bullets left>
#define AMMO_BOX_PER_BULLET 1
///ammo box will have a different state for full and empty; <icon_state>-max_ammo and <icon_state>-0
#define AMMO_BOX_FULL_EMPTY 2

//Projectile Reflect
#define REFLECT_NORMAL				(1<<0)
#define REFLECT_FAKEPROJECTILE		(1<<1)

//Object/Item sharpness
#define IS_BLUNT			0
#define IS_SHARP			1
#define IS_SHARP_ACCURATE	2

//His Grace.
#define HIS_GRACE_SATIATED 0 //He hungers not. If bloodthirst is set to this, His Grace is asleep.
#define HIS_GRACE_PECKISH 20 //Slightly hungry.
#define HIS_GRACE_HUNGRY 60 //Getting closer. Increases damage up to a minimum of 20.
#define HIS_GRACE_FAMISHED 100 //Dangerous. Increases damage up to a minimum of 25 and cannot be dropped.
#define HIS_GRACE_STARVING 120 //Incredibly close to breaking loose. Increases damage up to a minimum of 30.
#define HIS_GRACE_CONSUME_OWNER 140 //His Grace consumes His owner at this point and becomes aggressive.
#define HIS_GRACE_FALL_ASLEEP 160 //If it reaches this point, He falls asleep and resets.

#define HIS_GRACE_FORCE_BONUS 4 //How much force is gained per kill.

#define EXPLODE_NONE 0				//Don't even ask me why we need this.
#define EXPLODE_DEVASTATE 1
#define EXPLODE_HEAVY 2
#define EXPLODE_LIGHT 3
#define EXPLODE_GIB_THRESHOLD 50	//ex_act() with EXPLODE_DEVASTATE severity will gib mobs with less than this much bomb armor

#define EMP_HEAVY 1
#define EMP_LIGHT 2

#define GRENADE_CLUMSY_FUMBLE 1
#define GRENADE_NONCLUMSY_FUMBLE 2
#define GRENADE_NO_FUMBLE 3

//We will round to this value in damage calculations.
#define DAMAGE_PRECISION 0.1

#define STRONG_STANCE_DMG_BONUS 0.15
#define WEAK_STANCE_DMG_MULT 0.2
#define STRONG_SHP_BONUS 3
#define STRONG_INTG_BONUS 3

//bullet_act() return values
#define BULLET_ACT_HIT				"HIT"		//It's a successful hit, whatever that means in the context of the thing it's hitting.
#define BULLET_ACT_BLOCK			"BLOCK"		//It's a blocked hit, whatever that means in the context of the thing it's hitting.
#define BULLET_ACT_FORCE_PIERCE		"PIERCE"	//It pierces through the object regardless of the bullet being piercing by default.
#define BULLET_ACT_TURF				"TURF"		//It hit us but it should hit something on the same turf too. Usually used for turfs.
#define BULLET_ACT_MISS				"MISS"

//Weapon values
#define NONBLUNT_BLUNT_DAMFACTOR 0.6 // Damage factor when a non blunt weapon is used with blunt intent. Meant to make it worse than a real one.
#define BLUNT_DEFAULT_INT_DAMAGEFACTOR 1.6 // Universal blunt intent integrity damage factor. Replaces Roguepen
#define SPELL_BLUNT_INT_DAMAGEFACTOR 1.3 // Blunt integrity damage factor for spell projectiles
#define PUNCH_INT_DAMAGEFACTOR 1.2 // Reduced integrity damage for unarmed punches cuz they're really fast

// Per Mage 3.1 decision - we want ARMOR damage of mage to largely stay the same, whereas post-armor damage is reduced slightly, such that it favors grouping with martial or using melee tools like knives or staff to finish them off, but does not completely prevent you from doing so.
// Applied at compile time. Simplemobs are exempt and take the unscaled damage.
#define SPELL_DAMAGE_GENERAL_MODIFIER 0.8
#define SPELL_DAMAGE_INTEGRITY_MODIFIER (1 / SPELL_DAMAGE_GENERAL_MODIFIER)
#define SPELL_DMG(x) ((x) * SPELL_DAMAGE_GENERAL_MODIFIER)
#define SPELL_INTDAM(x) ((x) * SPELL_DAMAGE_INTEGRITY_MODIFIER)
/// Undoes SPELL_DMG on an already-scaled value when the target is a simple animal.
#define SPELL_DMG_VS(target, x) (isanimal(target) ? (x) / SPELL_DAMAGE_GENERAL_MODIFIER : (x))
/// Add as the last arg of a mage arcyne_strike() call so armor integrity damage stays unscaled.
#define SPELL_STRIKE_SCALING intdamage_mult = SPELL_DAMAGE_INTEGRITY_MODIFIER
// Integrity & Sharpness Value
#define INTEG_PARRY_DECAY			1	//Default integrity decay on parry.
#define INTEG_PARRY_DECAY_NOSHARP	5	//Integrity decay on parry for weapons with no sharpness OR for off-hand parries.
#define SHARPNESS_ONHIT_DECAY		3	//Sharpness decay on parry.
#define RIPOSTE_SHARPNESS_FACTOR	0.15	//Fraction of blade_int lost on riposte (15%). Heavy weapons add +0.05.
#define INTEG_PARRY_DECAY_UNARMED	5	//Integrity decay on parry when the attacker is unarmed (fists still wear down shields).
#define RIPOSTE_INTEG_DIVISOR		5	//max_integrity / this = integrity damage on riposte for non-bladed weapons.
#define ARCYNE_STRIKE_WARDED		-1	// If an arcyne strike got guarded, rider effects do not goes forth.
#define SHARPNESS_TIER1_THRESHOLD	0.8	//%-age threshold when damage starts to fall off -- mainly damfactor and STR factor. NOT base damage value.
#define SHARPNESS_TIER1_FLOOR		0.45//%-age threshold when damfactors and STR factors become 0.
#define SHARPNESS_TIER2_THRESHOLD	0.2 //%-age threshold when damage *really* falls off. Base damage value included.

#define UNARMED_DAMAGE_DEFAULT		15
#define UNARMED_DAMAGE_CIVILBARB	5

#define PARRY_PER_WDEF_POINT 10
#define PARRY_PER_SKILL_LEVEL 20

//Base weapon-defense for an unarmed parry. Multiplied by PARRY_PER_WDEF_POINT to become a parry percentage.
#define UNARMED_BASE_WDEF_BARE 2		// Bare fists — still bad, but not hopeless
#define UNARMED_BASE_WDEF_EQUIPPED 8	// Bracers / knuckles / bandages — 80 base parry for expert pugilists
#define SIMPLEMOB_NATURAL_WDEF_STRONG 4

/// Damage multiplier of silver weapons against mobs with TRAIT_SIMPLE_WOUNDS
#define SILVER_SIMPLEMOB_DAM_MULT 3

/// Anti-Beast Modifier tiers. Multiplies damage dealt to simple animals by weapons and projectiles.
#define ANTIBEAST_DEFAULT 1.5 // For arrows and such
#define ANTIBEAST_GREATER 2 // For bolts / crossbow
#define ANTIBEAST_SUPERIOR 3 // Stakers
#define ANTIBEAST_EXCEPTIONAL 5 // Holy?
#define ANTIBEAST_SUPREME 6 // Silver

/// TRAIT_MONSTER_HUNTER modifiers. Meant for HUNTER TOWNERS. To make them good at their job. Only vs simple animals (including cliented one).
#define MONSTER_HUNTER_ACCURACY_BONUS 20
#define MONSTER_HUNTER_PART_DAMAGE_MULT 1.5

#define PROJ_PARRY_TIMER	0.65 SECONDS	//The time after an attack (swinging in the air counts) when a thrown item would be deflected at a higher chance.

/* COMBAT DEFINES for NON ARMOR VALUES */

#define BASE_PARRY_STAMINA_DRAIN 5 // Unmodified stamina drain for parry, now a var instead of setting on simplemobs
#define BAD_GUARD_FATIGUE_DRAIN 20 //Percentage of your green bar lost on letting a guard expire.
#define EXPOSED_INTEG_MOD 2.5	//Multiplier for melee integrity / simple-mob damage if we hit an Exposed target.
#define VULN_INTEG_MOD 1.3		//Multiplier for melee integrity / simple-mob damage if we hit a Vulnerable target.
#define BASE_RCLICK_CD 30 SECONDS
#define BAIT_RCLICK_CD 20 SECONDS
#define BIND_CD 15 SECONDS
#define FEINT_RCLICK_CD 20 SECONDS

/* BIND DEFINES */

#define BIND_HAND_L 1
#define BIND_HAND_R 2
#define BIND_FOOT_L 3
#define BIND_FOOT_R 4
#define BIND_HEAD 5
#define BIND_TORSO 6
#define BIND_NECK 7

/* SWIFT BALANCE DEFINES */
#define SWIFTCAP_CHEST 10
#define SWIFTCAP_LIMBS 25
#define SWIFTCAP_PRECISE 45
#define STAM_DRAIN_PER_STR_DIFF_HEAVY_BAL -2

/* TEMPO DEFINES */
#define TEMPO_CULL_DELAY	12 SECONDS	//Interval for checking our tempo lists. Only relevant to player mobs with TRAIT_TEMPO
#define TEMPO_DELAY_ONE 30 SECONDS	//How long the attacker will stay "in memory" before getting deleted, the more attackers the shorter the duration.
#define TEMPO_DELAY_TWO	15 SECONDS
#define TEMPO_DELAY_MAX	8 SECONDS
#define TEMPO_CAP 7
#define TEMPO_MAX 4
#define TEMPO_TWO 3
#define TEMPO_ONE 2

#define TEMPO_TAG_STAMLOSS_PARRY "parry"
#define TEMPO_TAG_STAMLOSS_DODGE "dodge"
#define TEMPO_TAG_ARMOR_INTEGFACTOR "integ"
#define TEMPO_TAG_NOLOS_PARRY "nolosparry"
#define TEMPO_TAG_NOLOS_DODGE "nolosdodge"
#define TEMPO_TAG_DEF_SHARPNESSFACTOR "sharpness"
#define TEMPO_TAG_DEF_INTEGFACTOR "parryinteg"
#define TEMPO_TAG_PARRYCD_BONUS	"parrycd"
#define TEMPO_TAG_RCLICK_CD_BONUS "rclickcd"
#define TEMPO_TAG_FEINTBAIT_FOV "feintbaitfov"
#define TEMPO_TAG_DEF_BONUS	"defbonus"
#define TEMPO_TAG_DODGE_LOSS "dodgeloss"
	#define TEMPO_DODGE_LOSS_NORMAL 0
	#define TEMPO_DODGE_LOSS_LESS 1
	#define TEMPO_DODGE_LOSS_NONE 2
#define TEMPO_TAG_BINDABLE "defbindable"
#define TEMPO_TAG_EQUIPTOSS "equiptoss"
#define TEMPO_MARK_SLOW "markslow"
#define TEMPO_MARK_EFFECT "markvuln"

#define TEMPO_FACTION_KEEP (1 << 0)
#define TEMPO_FACTION_WRETCH (1 << 1)
#define TEMPO_FACTION_CHURCH (1 << 2)

/*
Medical defines
*/
#define ARTERY_LIMB_BLEEDRATE 20	//This is used as a reference point for dynamic wounds, so it's better off as a define.
#define CONSTITUTION_BLEEDRATE_MOD 0.05	//How much slower we'll be bleeding for every CON point. 0.1 = 10% slower.
#define CONSTITUTION_BLEEDRATE_CAP 20	//The CON value up to which we get a bleedrate reduction.

#define WILLPOWER_STARTING_STAMINA 135	//Starting stamina (green bar) value. Before major changes this would represent Expert Athletics + ~11.5 WIL
#define WILLPOWER_MODIFIER	5	//How much stamina (flat value) we gain (or lose) for every WIL above / below 10.

#define SPEED_MOVSPD_MOD 0.075	//Multiplicative modifier for our speed, per point (for both <10 and >10 values)

/*
	Misc. Category. Spin it out if needed
*/
#define CRIT_DISMEMBER_DAMAGE_THRESHOLD 0.7 // 90% damage threshold for dismemberment / crit
#define STANDING_DECAP_GRACE_PERIOD 2 SECONDS // Time after falling prone where you still count as standing for decap purpose
#define INT_NOISE_DELAY 1 SECONDS
#define CRIT_ARMOUR_THRESHOLD 0.35 // ratio of obj_integrity and max_integrity for zone armour. Beyond this, crits are prevented.

/*
	Critical Resistance Defines
*/
// Normal classes are guaranteed 4 resists, NPC 1, noblood / revenant 1
#define CRIT_RESISTANCE_STACKS_PLAYER 4
#define CRIT_RESISTANCE_STACKS_NPC 1
#define CRIT_RESISTANCE_STACKS_OP 1 // Noblood / Revenant etc.
#define CRIT_RESISTANCE_EFFECTIVE_BLEEDRATE 0.5 // How much CR reduce bleedrate by
#define CRIT_RESISTANCE_TIMER_CD 30 SECONDS // Cooldown between guaranteed CR procs. DOES NOT APPLY TO DISMEMBERMENT.

#define BLOOD_RESISTANCE_EFFECTIVE_BLEEDRATE 0.5

/*
	Dullfactor Defines. These should be removed at some point.
*/

#define DULLFACTOR_COUNTERED_BY 1.2 // If a shaft is COUNTERED by a weapon type, this is the damage to go for
#define DULLFACTOR_NEUTRAL 1 // If a shaft is NEUTRAL to a weapon type, this is the damage to go for
#define DULLFACTOR_COUNTERS 0.8 // If a shaft COUNTERS a damage type, this is the damage to go for
#define DULLFACTOR_ANTAG 0.5 // For Grand Shaft. Also for dull blade
// Previously value were closer to 0.4 - 0.5 and 1.5 - 1.7x, but it felt like it make weapons
// counter certain shaft type too hard, so now the value is between 0.8 to 1.2x for regular type

//Visible message presets.
#define VISMSG_ARMOR_BLOCKED " <span class='armoralert'>Armor stops the damage.</span>"
#define VISMSG_ARMOR_INT_STAGEONE "<span class='armoralert'><i> Dented.</i></span>"
#define VISMSG_ARMOR_INT_STAGETWO "<span class='armoralert'> Damaged.</span>"
#define VISMSG_ARMOR_INT_STAGETHREE "<span class='armoralert'><b> Crumbling!</b></span>"

#define PROB_ATTACK_EMOTE_PLAYER 10
#define PROB_ATTACK_EMOTE_NPC 10

#define MAX_DODGE_CEIL 5
#define MAX_DODGE_START 0	// We start at (presumed) 90%
#define MAX_DODGE_FLOOR -15

// Mbos dodge with a different speed based curve meant to not be overly oppressive for melee players
#define SIMPLEMOB_DODGE_BASE 20
#define SIMPLEMOB_DODGE_PER_SPD 3
#define SIMPLEMOB_DODGE_PER_SKILL 4
#define SIMPLEMOB_DODGE_CAP 45

// We reduce the dodge chances of simple mobs if they dodge consecutively
#define SIMPLEMOB_DODGE_FATIGUE_PER_DODGE 5
#define SIMPLEMOB_DODGE_FATIGUE_MAX 20
/// Nothing recovers until they stop dodging for a while
#define SIMPLEMOB_DODGE_RECOVERY_DELAY (6 SECONDS)
/// Points recovered
#define SIMPLEMOB_DODGE_FATIGUE_REGEN 5
#define SIMPLEMOB_WINDED_DURATION (4 SECONDS)

#define DODGE_EXPERT_BASE_CAP 90	//What a Dodge Expert with SPD above 10 is hardset to, before max_dodge is added on top.
#define MAX_DODGE_CLAMP -5 // at 85%. Base is 90%.

/*
	Melee Accuracy Defines. See resolve_aimed_zone() and melee_accuracy_check().
*/
#define ACC_MAJOR_ZONE_BONUS 10			//Aiming at a major limb rather than one of its precise subzones.
#define ACC_FACE_SUBZONE_PENALTY 24		//Aiming at a face subzone.
#define ACC_PER_BONUS_PER_POINT 8		//Accuracy gained per PER above 10.
#define ACC_PER_BONUS_CAP 40			//Ceiling on the PER bonus. Reached at PER 15.
#define ACC_PER_PENALTY_PER_POINT 10	//Accuracy lost per PER below 10. Deliberately harsher than the bonus.
#define ACC_SKILL_BONUS_PER_LEVEL 8		//Accuracy per level of the weapon's associated skill.
#define ACC_STAB_BONUS 10
#define ACC_PICK_BONUS 15
#define ACC_CUT_BONUS 6
#define ACC_BLUNT_PRECISE_PENALTY 10	//Blunt and smash aimed at a precise subzone. A mace can't hit the eyes very well.
#define ACC_SHORT_WEAPON_BONUS 10		//SHORT weapons, and unarmed, aim better.
#define ACC_AIMED_BONUS 20				//AIMED stance.
#define ACC_SWIFT_PENALTY 20			//SWIFT stance.
#define ACC_GRABBED_BONUS 10			//Target is held in a passive grab.
#define ACC_AGGRESSIVE_GRAB_BONUS 20	//Target is held in an aggressive grab or better.
#define ACC_PRONE_TARGET_BONUS 30		//Target is off their feet.
#define ACC_OPENED_TARGET_BONUS 20		//Target is Exposed or Vulnerable.
#define ACC_PRONE_ATTACKER_LEG_BONUS 5	//Attacking legs or feet while we are prone ourselves.
#define ACC_MIN 5						//Accuracy is always clamped between these two.
#define ACC_MAX 95

// How long we can't use stealth & other misc. things for
#define IN_COMBAT_DELAY 10 SECONDS

/* ENVENOMED DEFINES */
#define ENVENOMED_DURATION 8 SECONDS
#define ENVENOMED_SLOWDOWN SLOWDOWN_SEVERITY_LIGHT
#define ENVENOMED_ENERGY_DRAIN 2 // Its very very tiny on purpose
#define ENVENOMED_STAT_PENALTY -1
