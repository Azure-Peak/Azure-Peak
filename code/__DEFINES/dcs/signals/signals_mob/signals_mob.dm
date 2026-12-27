#define COMSIG_MOB_MOVESPEED_UPDATED "mob_updated_movespeed"
///from base of /mob/Login(): ()
#define COMSIG_MOB_LOGIN "mob_login"
///from base of /mob/Logout(): ()
#define COMSIG_MOB_LOGOUT "mob_logout"
//seems somewhat useful
#define COMSIG_MOB_STATCHANGE "mob_statchange"

/// Return value to cancel an attack chain from a signal handler.
#define COMPONENT_CANCEL_ATTACK_CHAIN (1<<0)

///before attackingtarget has happened, source is the attacker and target is the attacked
#define COMSIG_HOSTILE_PRE_ATTACKINGTARGET "hostile_pre_attackingtarget"
	#define COMPONENT_HOSTILE_NO_PREATTACK (1<<0) //cancel the attack, only works before attack happens
//#define COMPONENT_HOSTILE_NO_ATTACK COMPONENT_CANCEL_ATTACK_CHAIN //cancel the attack, only works before attack happens
///after attackingtarget has happened, source is the attacker and target is the attacked, extra argument for if the attackingtarget was successful
#define COMSIG_HOSTILE_POST_ATTACKINGTARGET "hostile_post_attackingtarget"

///Called when a /mob/living/simple_animal/hostile finds a new target: (atom/source, new_target)
#define COMSIG_HOSTILE_FOUND_TARGET "comsig_hostile_found_target"


#define COMSIG_SIMPLEMOB_PRE_ATTACK_RANGED "basicmob_pre_attack_ranged"
	#define COMPONENT_CANCEL_RANGED_ATTACK COMPONENT_CANCEL_ATTACK_CHAIN //! Cancel to prevent the attack from happening

///from the ranged_attacks component for basic mobs: (mob/living/basic/firer, atom/target, modifiers)
#define COMSIG_SIMPLEMOB_POST_ATTACK_RANGED "basicmob_post_attack_ranged"

///Check for /datum/emote/living/pray/run_emote(): message
#define COMSIG_CARBON_PRAY "carbon_prayed"
///Prevents the carbon's patron from hearing this prayer due to cancelation.
#define CARBON_PRAY_CANCEL (1<<0)

/// Called from the base of '/obj/item/bodypart/proc/drop_limb(special)' ()
#define COMSIG_MOB_DISMEMBER "mob_drop_limb"
	#define COMPONENT_CANCEL_DISMEMBER (1<<0) //cancel the drop limb
/// Tells a carbon one of its limbs just came off: (obj/item/bodypart/lost_limb, special)
#define COMSIG_CARBON_REMOVE_LIMB "carbon_remove_limb"

///From living/Life() (seconds, times_fired)
#define COMSIG_LIVING_LIFE "living_life"

/// From /obj/item/grabbing/bite/drinklimb() (mob/living/target)
#define COMSIG_LIVING_DRINKED_LIMB_BLOOD "living_drinked_limb_blood"

/// From /obj/item/organ/proc/Remove() (mob/living/carbon/lost_organ, obj/item/organ/removed, special, drop_if_replaced)
#define COMSIG_MOB_ORGAN_REMOVED "mob_organ_removed"

/// From /datum/reagents/proc/metabolize() when a reagent starts metabolizing: (datum/reagent)
#define COMSIG_MOB_REAGENT_METABOLIZED "mob_reagent_metabolized"

/// From /mob/proc/get_status_tab_items(): (list/items)
#define COMSIG_MOB_GET_STATUS_TAB_ITEMS "mob_get_status_tab_items"

/// Tells a mob that a shooter it can see started winding up a ranged attack: (mob/living/shooter, windup, reaction_mult)
#define COMSIG_LIVING_RANGED_WINDUP_SEEN "living_ranged_windup_seen"
/// Tells a mob that a projectile was just fired at the turf it stands on: (obj/projectile/incoming)
#define COMSIG_LIVING_PROJECTILE_INCOMING "living_projectile_incoming"
/// Tells a mob that a telegraph appeared on the turf it stands on: (obj/effect/temp_visual/telegraph/telegraph)
#define COMSIG_LIVING_TELEGRAPH_UNDER "living_telegraph_under"
#define COMSIG_LIVING_HAZARD_UNDER "living_hazard_under"
/// Asks the NPC's npc_barks component to say a line for this event: (event, atom/subject, detail, obj/item/item)
#define COMSIG_LIVING_NPC_BARK "living_npc_bark"
	#define COMPONENT_NPC_BARKED (1<<0)
/// Asks a mob whether its AI may target this mob, after the faction check passed: (mob/living/target)
#define COMSIG_LIVING_AI_VET_TARGET "living_ai_vet_target"
	#define COMPONENT_AI_REFUSE_TARGET (1<<0)
/// Tells a mob it just parried or dodged a melee attack: (mob/living/attacker)
#define COMSIG_LIVING_DEFENDED "living_defended"
/// Tells a mob its melee attack was just parried or dodged: (mob/living/defender)
#define COMSIG_LIVING_ATTACK_DEFENDED "living_attack_defended"
/// Tells a mob its strike was just caught by a riposte: (mob/living/riposter)
#define COMSIG_LIVING_RIPOSTED "living_riposted"
/// Tells a mob it just fell for a bait: (mob/living/baiter)
#define COMSIG_LIVING_BAITED "living_baited"
/// Tells a mob an attack just dealt it a critical wound: (mob/living/attacker)
#define COMSIG_LIVING_CRIT_TAKEN "living_crit_taken"
/// Tells a carbon how much of a hit got past its armor, zero included: (damage, damagetype, def_zone, blocked)
#define COMSIG_CARBON_DAMAGE_AFTER_ARMOR "carbon_damage_after_armor"
