/datum/inspiration
	var/mob/living/carbon/human/holder
	var/level = BARD_T1
	var/maxaudience = 3
	var/list/audience = list()
	var/maxsongs = 2
	var/songsbought = 0
	var/datum/rhythm_tracker/rhythm_tracker = null
	var/allegro_enabled = FALSE	// Maestro - Wretch Bard only — restore energy when a Crescendo lands
	var/bonus_rhythm_picks = 0	// Added on top of the tier's default pick count

/datum/inspiration/New(mob/living/carbon/human/holder)
	. = ..()
	src.holder = holder
	holder?.inspiration = src
	ADD_TRAIT(holder, TRAIT_INSPIRING_MUSICIAN, "inspiration")

/datum/inspiration/Destroy(force)
	. = ..()
	holder?.inspiration = null
	holder = null
	QDEL_NULL(rhythm_tracker)
	STOP_PROCESSING(SSobj, src)

/datum/inspiration/proc/grant_inspiration(mob/living/carbon/human/H, bard_tier)
	if(!H)
		return
	level = bard_tier
	switch(bard_tier)
		if(BARD_T1)
			maxaudience = 4
			maxsongs = 2
		if(BARD_T2)
			maxaudience = 6
			maxsongs = 4
			rhythm_tracker = new /datum/rhythm_tracker()
			var/datum/action/cooldown/spell/crescendo/C
			if(H.mind)
				C = new()
				H.mind.AddSpell(C)
			else
				C = new(H)
				C.Grant(H)
			C.tracker = rhythm_tracker
			rhythm_tracker.crescendo_action = C
	audience |= H // Bard is always in their own audience
	add_verb(H, list(/mob/living/carbon/human/proc/setaudience, /mob/living/carbon/human/proc/clearaudience, /mob/living/carbon/human/proc/checkaudience, /mob/living/carbon/human/proc/open_songbook, /mob/living/carbon/human/proc/explain_bard))

/datum/inspiration/proc/get_rhythm_picks()
	return (level >= BARD_T2 ? RHYTHM_PICKS_T2 : RHYTHM_PICKS_T1) + bonus_rhythm_picks

/datum/inspiration/proc/get_available_rhythms()
	if(!get_rhythm_picks())
		return list()
	. = list(
		/datum/action/cooldown/spell/rhythm/resonating,
		/datum/action/cooldown/spell/rhythm/concussive,
		/datum/action/cooldown/spell/rhythm/frigid,
	)
	if(level >= BARD_T2)
		. += /datum/action/cooldown/spell/rhythm/regenerating

/datum/inspiration/proc/toggle_audience_member(mob/living/carbon/human/target)
	if(!holder || !target || target == holder)
		return FALSE
	if(target in audience)
		audience -= target
		target.clear_song_buffs()
		to_chat(holder, span_notice("I stop performing for [target.real_name]."))
		target.balloon_alert(holder, "removed from audience")
		return TRUE
	if((audience.len - 1) >= maxaudience)
		to_chat(holder, span_warning("I cannot maintain an audience larger than [maxaudience]!"))
		return FALSE
	audience |= target
	var/datum/status_effect/buff/playing_melody/melody = locate() in holder.status_effects
	melody?.apply_song_effects(holder)
	to_chat(holder, span_notice("I begin performing for [target.real_name]."))
	target.balloon_alert(holder, "added to audience")
	return TRUE

/datum/inspiration/proc/fill_audience(list/members)
	for(var/mob/living/carbon/human/member as anything in audience)
		if(member != holder && (QDELETED(member) || member.stat == DEAD))
			audience -= member
	for(var/mob/living/carbon/human/member in members)
		if((length(audience) - 1) >= maxaudience)
			break
		if(member == holder || member.stat == DEAD || (member in audience))
			continue
		audience += member
		RegisterSignal(member, COMSIG_QDELETING, PROC_REF(on_member_deleted), override = TRUE)
	var/datum/status_effect/buff/playing_melody/melody = locate() in holder.status_effects
	melody?.apply_song_effects(holder)

/datum/inspiration/proc/on_member_deleted(datum/source)
	SIGNAL_HANDLER
	audience -= source

/mob/living/carbon/human/proc/in_audience(mob/living/carbon/human/audiencee)
	if(!src.inspiration)
		return FALSE
	if(audiencee in src.inspiration.audience)
		return TRUE
	return FALSE

/mob/living/carbon/human/proc/setaudience()
	set name = "Audience Choice"
	set category = "RoleUnique.Inspiration"

	if(!inspiration)
		return FALSE
	var/audience_count = inspiration.audience.len - 1
	if(audience_count >= inspiration.maxaudience)
		to_chat(src, "I cannot maintain an audience larger than [inspiration.maxaudience]!")
		return FALSE
	var/list/folksnearby = list()
	for(var/mob/living/carbon/human/folks in view(7, loc))
		if(folks == src)
			continue
		if(!src.in_audience(folks))
			folksnearby += folks

	if(!folksnearby)
		return
	var/target = tgui_input_list(src, "Who will you perform for?", "Audience Choice", folksnearby)
	if(target)
		inspiration.audience |= target

	return TRUE

/mob/living/carbon/human/proc/clearaudience()
	set name = "Clear Audience"
	set category = "RoleUnique.Inspiration"
	if(!inspiration)
		return FALSE
	if(src.has_status_effect(/datum/status_effect/buff/playing_melody))
		return
	inspiration.audience = list(src)

	return TRUE

/mob/living/carbon/human/proc/checkaudience()
	set name = "Check Audience"
	set category = "RoleUnique.Inspiration"

	if(!inspiration)
		return FALSE
	var/text = ""
	for(var/mob/living/carbon/human/folks in inspiration.audience)
		text += "[folks.real_name], "
	if(!text)
		return
	to_chat(src, "My audience members are: [text]")
	return TRUE

/mob/living/carbon/human/proc/explain_bard()
	set name = "Explain Bardic Inspiration"
	set category = "RoleUnique.Inspiration"
	if(!inspiration)
		return FALSE
	var/tier_name = inspiration.level == BARD_T2 ? "Full Bard" : "Lesser Bard"
	to_chat(src, span_info("Bardic Inspiration allows you to inspire your allies with music. \
	Set your audience using the 'Audience Choice' verb, or middle-click someone while holding an instrument in your active hand to add or remove them on the spot. \
	Open your Songbook from the action bar to learn songs[inspiration.get_rhythm_picks() ? " and rhythms" : ""]. \
	To activate a song, hold an instrument in one hand and toggle the song from your action bar. \
	Songs are mutually exclusive - activating a new song replaces the current one."))
	if(inspiration.get_rhythm_picks())
		to_chat(src, span_info("Rhythm: Activate a rhythm, then strike within 8 seconds to trigger its effect. \
		All rhythms share a cooldown.[inspiration.level >= BARD_T2 ? " Full Bards can build toward a Crescendo - a powerful blast after 2 rhythm activations." : ""]"))
	to_chat(src, span_smallnotice("You're a [tier_name] and can have up to [inspiration.maxaudience] audience members and know [inspiration.maxsongs] songs."))

	return TRUE

/mob/living/carbon/human/MiddleClickOn(atom/A, params)
	if(!mmb_intent && inspiration && A != src && ishuman(A))
		if(istype(get_active_held_item(), /obj/item/rogue/instrument))
			if(get_dist(src, A) > 7 || A.z != z)
				to_chat(src, span_warning("[A] is too far away to invite into my audience."))
				return
			inspiration.toggle_audience_member(A)
			return
	return ..()
