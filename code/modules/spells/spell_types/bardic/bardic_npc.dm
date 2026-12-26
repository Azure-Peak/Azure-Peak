#define SONG_NPC_RANGE 7
#define SONG_NPC_SCORE 60
#define SONG_NPC_CHASE_RANGE 2
#define SONG_NPC_TIRED_RATIO 0.4
#define SONG_NPC_VALUE_BASE 1
#define SONG_NPC_VALUE_WANTED 2
#define SONG_NPC_VALUE_TIRED 3
#define RHYTHM_NPC_RANGE 2
#define RHYTHM_NPC_SCORE 40
#define RHYTHM_REGEN_NPC_SCORE 25
#define RHYTHM_REGEN_NPC_HURT_SCORE 55
#define RHYTHM_REGEN_NPC_HURT_RATIO 0.6
#define CRESCENDO_NPC_RANGE 1
#define CRESCENDO_NPC_SCORE 70
#define MOCKERY_NPC_RANGE 7
#define MOCKERY_NPC_SCORE 30

/proc/npc_strike_primed(mob/living/bard)
	for(var/datum/action/cooldown/spell/rhythm/rhythm in bard.actions)
		if(rhythm.primed)
			return TRUE
	var/datum/action/cooldown/spell/crescendo/crescendo = locate() in bard.actions
	return crescendo?.primed

/datum/action/cooldown/spell/song
	npc_max_range = SONG_NPC_RANGE

/datum/action/cooldown/spell/song/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/song/npc_use_chance(atom/target)
	var/mob/living/carbon/human/bard = owner
	if(!istype(bard) || !has_instrument(bard))
		return 0
	var/value = npc_song_value(target)
	if(value <= 0)
		return 0
	var/datum/action/cooldown/spell/song/playing = npc_playing_song()
	if(playing == src)
		return 0
	if(playing && (world.time < playing.next_use_time || playing.npc_song_value(target) >= value))
		return 0
	for(var/datum/action/cooldown/spell/song/song in bard.actions)
		if(song != src && world.time >= song.next_use_time && song.npc_song_value(target) > value)
			return 0
	return SONG_NPC_SCORE

/datum/action/cooldown/spell/song/npc_rest_cast()
	return npc_playing_song() == src

/datum/action/cooldown/spell/song/proc/npc_playing_song()
	var/mob/living/bard = owner
	var/datum/status_effect/buff/playing_melody/melody = locate() in bard.status_effects
	if(!melody)
		return null
	for(var/datum/action/cooldown/spell/song/song in bard.actions)
		if(song.song_effect == melody.type)
			return song

/datum/action/cooldown/spell/song/proc/npc_song_value(atom/target)
	return SONG_NPC_VALUE_BASE

/datum/action/cooldown/spell/song/accelakathist/npc_song_value(atom/target)
	return get_dist(owner, target) > SONG_NPC_CHASE_RANGE ? SONG_NPC_VALUE_WANTED : SONG_NPC_VALUE_BASE

/datum/action/cooldown/spell/song/fervor_song/npc_song_value(atom/target)
	return get_dist(owner, target) <= SONG_NPC_CHASE_RANGE ? SONG_NPC_VALUE_WANTED : SONG_NPC_VALUE_BASE

/datum/action/cooldown/spell/song/recovery_song/npc_song_value(atom/target)
	var/mob/living/carbon/human/bard = owner
	for(var/mob/living/member in bard.inspiration?.audience)
		if(member.stat == DEAD || member.max_stamina <= 0)
			continue
		if(member.stamina >= member.max_stamina * SONG_NPC_TIRED_RATIO)
			return SONG_NPC_VALUE_TIRED
	return 0

/datum/action/cooldown/spell/song/recovery_song/npc_within_reserve(datum/ai_controller/controller)
	var/mob/living/bard = owner
	return isliving(bard) && bard.stamina + npc_stamina_cost() < bard.max_stamina

/datum/action/cooldown/spell/rhythm
	npc_max_range = RHYTHM_NPC_RANGE

/datum/action/cooldown/spell/rhythm/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/rhythm/npc_use_chance(atom/target)
	var/mob/living/carbon/human/bard = owner
	if(!istype(bard) || !has_instrument(bard) || npc_strike_primed(bard))
		return 0
	return RHYTHM_NPC_SCORE

/datum/action/cooldown/spell/rhythm/regenerating/npc_use_chance(atom/target)
	. = ..()
	if(!.)
		return
	var/mob/living/bard = owner
	return bard.health < bard.maxHealth * RHYTHM_REGEN_NPC_HURT_RATIO ? RHYTHM_REGEN_NPC_HURT_SCORE : RHYTHM_REGEN_NPC_SCORE

/datum/action/cooldown/spell/crescendo
	npc_max_range = CRESCENDO_NPC_RANGE

/datum/action/cooldown/spell/crescendo/npc_cast_target(atom/target)
	return owner

/datum/action/cooldown/spell/crescendo/npc_use_chance(atom/target)
	var/mob/living/carbon/human/bard = owner
	if(!tracker || !istype(bard) || npc_strike_primed(bard))
		return 0
	tracker.check_decay()
	if(tracker.greater_stacks < CRESCENDO_STACKS || tracker.last_rhythm_type == RHYTHM_NONE)
		return 0
	if(tracker.last_rhythm_type != RHYTHM_REGENERATING && npc_allies_in(get_frontal_turfs(bard, get_dir(bard, target))))
		return 0
	return CRESCENDO_NPC_SCORE

/datum/action/cooldown/spell/projectile/vicious_mockery
	npc_max_range = MOCKERY_NPC_RANGE
	npc_commits_aim = TRUE

/datum/action/cooldown/spell/projectile/vicious_mockery/npc_use_chance(atom/target)
	var/mob/living/victim = target
	if(!isliving(victim) || !victim.can_hear())
		return 0
	var/datum/status_effect/debuff/mockery_stack/mocked = victim.has_status_effect(/datum/status_effect/debuff/mockery_stack)
	if(mocked?.at_max())
		return 0
	return MOCKERY_NPC_SCORE

#undef SONG_NPC_RANGE
#undef SONG_NPC_SCORE
#undef SONG_NPC_CHASE_RANGE
#undef SONG_NPC_TIRED_RATIO
#undef SONG_NPC_VALUE_BASE
#undef SONG_NPC_VALUE_WANTED
#undef SONG_NPC_VALUE_TIRED
#undef RHYTHM_NPC_RANGE
#undef RHYTHM_NPC_SCORE
#undef RHYTHM_REGEN_NPC_SCORE
#undef RHYTHM_REGEN_NPC_HURT_SCORE
#undef RHYTHM_REGEN_NPC_HURT_RATIO
#undef CRESCENDO_NPC_RANGE
#undef CRESCENDO_NPC_SCORE
#undef MOCKERY_NPC_RANGE
#undef MOCKERY_NPC_SCORE
