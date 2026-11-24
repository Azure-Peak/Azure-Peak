/datum/unit_test/church_altar/Run()
	var/datum/church_favor/pool = new
	TEST_ASSERT_EQUAL(pool.favor, 0, "Divine favor should start empty")
	TEST_ASSERT(pool.add(10), "Could not add divine favor")
	TEST_ASSERT(!pool.add(-1), "Negative favor was added")
	TEST_ASSERT(!pool.add("10"), "Non-numeric favor was added")
	TEST_ASSERT(!pool.spend(-1), "Negative favor was spent")
	TEST_ASSERT(!pool.spend("1"), "Non-numeric favor was spent")
	TEST_ASSERT(!pool.spend(11), "More favor was spent than available")
	TEST_ASSERT_EQUAL(pool.favor, 10, "A rejected transaction changed divine favor")
	TEST_ASSERT(pool.spend(4), "Could not spend available favor")
	TEST_ASSERT_EQUAL(pool.favor, 6, "Spending did not deduct the correct amount")
	TEST_ASSERT(pool.spend(6), "Could not spend the remaining favor")
	TEST_ASSERT_EQUAL(pool.favor, 0, "Spending the remaining favor did not empty the pool")
	qdel(pool)

	var/obj/structure/altar/first = allocate(/obj/structure/altar)
	var/obj/structure/altar/second = allocate(/obj/structure/altar)
	var/starting_favor = GLOB.church_favor.favor
	GLOB.church_favor.add(3.19)
	var/list/first_data = first.ui_data(null)
	var/list/second_data = second.ui_data(null)
	GLOB.church_favor.spend(3.19)
	TEST_ASSERT_EQUAL(first_data["divine_favor"], floor((starting_favor + 3.19) * 10) / 10, "Altar did not round down the church's favor")
	TEST_ASSERT_EQUAL(second_data["divine_favor"], first_data["divine_favor"], "Altars did not share the church's favor")

/datum/unit_test/church_offerings/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.job = "Watchman"
	ADD_TRAIT(user, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	TEST_ASSERT_EQUAL(altar.ui_status(user, altar.ui_state(user)), UI_INTERACTIVE, "A nearby non-church member could not use the altar")

	var/obj/item/roguecoin/coin = allocate(/obj/item/roguecoin/gold)
	altar.attackby(coin, user)
	TEST_ASSERT(coin.loc != altar, "The altar accepted coins")
	var/obj/item/ingot/gold/ingot = allocate(/obj/item/ingot/gold)
	altar.attackby(ingot, user)
	TEST_ASSERT(ingot.loc != altar, "The altar accepted a raw ingot")

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 114
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, altar, "The altar did not retain the offering")
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 1, "The offering was not listed")
	var/list/entry = offerings[1]
	TEST_ASSERT_EQUAL(entry["value"], 114, "The offering's value was incorrect")
	TEST_ASSERT_EQUAL(entry["favor_per_minute"], 1.1, "The offering's displayed rate was not rounded down to a tenth")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 1.1, "The total displayed rate was not rounded down to a tenth")
	TEST_ASSERT(entry["icon"], "The offering had no sprite preview")

	var/starting_favor = GLOB.church_favor.favor
	altar.last_favor_update = world.time - 1 MINUTES
	altar.process()
	var/generated = GLOB.church_favor.favor - starting_favor
	GLOB.church_favor.favor = starting_favor
	TEST_ASSERT(abs(generated - 1.1) < 0.0001, "An offering worth 114 mammon did not generate 1.1 favor per minute")

	var/datum/tgui/ui = new(user, altar, "ChurchAltar")
	ui.status = UI_UPDATE
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, altar, "A non-interactive user removed an offering")
	ui.status = UI_INTERACTIVE
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, user, "The offering was not returned to the user")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/took_altar_offering), "A Tennite did not receive the stress penalty")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A removed offering still generated favor")

	user.remove_stress(/datum/stressevent/took_altar_offering)
	user.job = "Bishop"
	altar.attackby(gem, user)
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, user, "The Bishop could not retrieve an offering")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/took_altar_offering), "The Bishop received the stress penalty")

	user.job = "Watchman"
	user.patron = GLOB.patronlist[/datum/patron/godless]
	altar.attackby(gem, user)
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, user, "A non-Tennite could not retrieve an offering")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/took_altar_offering), "A non-Tennite received the stress penalty")

	var/obj/item/roguegem/ruby/other_gem = allocate(/obj/item/roguegem/ruby)
	other_gem.static_price = TRUE
	other_gem.sellprice = 200
	TEST_ASSERT(user.put_in_hands(other_gem), "Could not hold the second offering")
	altar.attackby(gem, user)
	altar.attackby(other_gem, user)
	gem.forceMove(run_loc_floor_bottom_left)
	TEST_ASSERT_EQUAL(altar.total_offering_value, 200, "An externally moved offering still generated favor")
	TEST_ASSERT_EQUAL(length(altar.offering_values), 1, "An externally moved offering remained listed")
	TEST_ASSERT(altar.datum_flags & SSobj.processing_flag, "The remaining offering stopped generating favor")
	qdel(other_gem)
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A deleted offering still generated favor")
	qdel(ui)

/datum/unit_test/church_offering_rules/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()

	var/integrity = altar.obj_integrity
	altar.take_damage(100000, BRUTE, "", FALSE)
	altar.ex_act(EXPLODE_DEVASTATE)
	altar.fire_act(1000, 1000)
	TEST_ASSERT(!QDELETED(altar), "The altar was destroyed")
	TEST_ASSERT_EQUAL(altar.obj_integrity, integrity, "The altar lost integrity")
	TEST_ASSERT((altar.resistance_flags & (LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF)) == (LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF), "The altar lacks environmental protection")

	for(var/datum/anvil_recipe/weapons/decorated/recipe as anything in subtypesof(/datum/anvil_recipe/weapons/decorated))
		var/item_type = initial(recipe.created_item)
		if(!ispath(item_type, /obj/item/rogueweapon) || ispath(item_type, /obj/item/rogueweapon/scabbard))
			continue
		var/obj/item/weapon = allocate(item_type)
		weapon.static_price = TRUE
		weapon.sellprice = 100
		TEST_ASSERT(user.put_in_hands(weapon), "Could not hold [item_type]")
		altar.attackby(weapon, user)
		TEST_ASSERT_EQUAL(weapon.loc, altar, "The altar rejected decorated weapon [item_type]")
		qdel(weapon)

	var/obj/item/rogueweapon/sword/ordinary = allocate(/obj/item/rogueweapon/sword)
	ordinary.static_price = TRUE
	ordinary.sellprice = 100
	TEST_ASSERT(user.put_in_hands(ordinary), "Could not hold the ordinary sword")
	altar.attackby(ordinary, user)
	TEST_ASSERT(ordinary.loc != altar, "The altar accepted an ordinary sword")
	qdel(ordinary)

	var/obj/item/rogueweapon/sword/decorated/sword = allocate(/obj/item/rogueweapon/sword/decorated)
	sword.static_price = TRUE
	sword.sellprice = 100
	sword.unmintable = TRUE
	TEST_ASSERT(user.put_in_hands(sword), "Could not hold the stamped sword")
	altar.attackby(sword, user)
	TEST_ASSERT(sword.loc != altar, "The altar accepted a town-property weapon")
	qdel(sword)

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	gem.unmintable = TRUE
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the stamped gem")
	altar.attackby(gem, user)
	TEST_ASSERT(gem.loc != altar, "The altar accepted a town-property gem")
	var/obj/item/reagent_containers/glass/cup/golden/cup = allocate(/obj/item/reagent_containers/glass/cup/golden)
	cup.static_price = TRUE
	cup.sellprice = 100
	gem.forceMove(cup)
	TEST_ASSERT(user.put_in_hands(cup), "Could not hold the cup")
	altar.attackby(cup, user)
	TEST_ASSERT(cup.loc != altar, "The altar accepted an offering containing town property")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A rejected offering generated favor")

/datum/unit_test/church_offering_blessing/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/base_willpower = user.get_stat(STATKEY_WIL)
	var/base_fortune = user.get_stat(STATKEY_LCK)

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 29
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, user, "An offering worth less than 30 mammon was accepted")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/gave_altar_offering), "A rejected offering granted peace")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A rejected offering granted divine favor")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A rejected offering generated favor")

	gem.sellprice = 30
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, altar, "An offering worth exactly 30 mammon was rejected")
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	var/list/entry = offerings[1]
	TEST_ASSERT(abs(entry["favor_per_minute"] - 0.3) < 0.000001, "The offering's per-minute rate was incorrect")
	TEST_ASSERT(abs(data["favor_per_minute"] - 0.3) < 0.000001, "The total per-minute rate was incorrect")
	var/datum/stressevent/mood = user.get_stress_event(/datum/stressevent/gave_altar_offering)
	var/datum/status_effect/buff/altar_divine_favor/blessing = user.has_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT(mood, "A Tennite did not receive the offering moodlet")
	TEST_ASSERT_EQUAL(mood.stressadd, -10, "The offering moodlet was not strongly positive")
	TEST_ASSERT_EQUAL(mood.timer, 20 MINUTES, "The offering moodlet had the wrong duration")
	TEST_ASSERT(blessing, "A Tennite did not receive divine favor")
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 10 MINUTES, "The blessing had the wrong duration")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_WIL), base_willpower + 1, "The blessing did not increase willpower")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_LCK), base_fortune + 1, "The blessing did not increase fortune")

	mood.time_added = world.time - 1 MINUTES
	blessing.duration = world.time + 1 MINUTES
	TEST_ASSERT(user.put_in_hands(gem), "Could not retrieve the offering for a second donation")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(mood.time_added, world.time, "A second offering did not refresh the moodlet")
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 10 MINUTES, "A second offering did not refresh the blessing")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_WIL), base_willpower + 1, "A second offering stacked willpower")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_LCK), base_fortune + 1, "A second offering stacked fortune")
	user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_WIL), base_willpower, "Removing the blessing did not restore willpower")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_LCK), base_fortune, "Removing the blessing did not restore fortune")

	var/mob/living/carbon/human/non_tennite = allocate(/mob/living/carbon/human)
	non_tennite.set_species(/datum/species/human/northern)
	non_tennite.mind_initialize()
	non_tennite.patron = GLOB.patronlist[/datum/patron/godless]
	TEST_ASSERT(non_tennite.put_in_hands(gem), "Could not hold the non-Tennite offering")
	altar.attackby(gem, non_tennite)
	TEST_ASSERT_EQUAL(gem.loc, altar, "A non-Tennite could not make an offering")
	TEST_ASSERT(!non_tennite.has_stress_event(/datum/stressevent/gave_altar_offering), "A non-Tennite received the offering moodlet")
	TEST_ASSERT(!non_tennite.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A non-Tennite received divine favor")

/datum/unit_test/church_blessed_food_favor/Run()
	var/mob/living/carbon/human/caster = allocate(/mob/living/carbon/human)
	caster.set_species(/datum/species/human/northern)
	caster.mind_initialize()
	caster.patron = GLOB.patronlist[/datum/patron/divine/eora]
	caster.used_intent = new /datum/intent/food
	var/mob/living/carbon/human/eater = allocate(/mob/living/carbon/human)
	eater.set_species(/datum/species/human/northern)
	eater.mind_initialize()
	eater.patron = GLOB.patronlist[/datum/patron/godless]
	eater.used_intent = new /datum/intent/food

	var/obj/item/reagent_containers/food/snacks/ordinary = allocate(/obj/item/reagent_containers/food/snacks)
	ordinary.reagents.add_reagent(/datum/reagent/consumable/nutriment, 20)
	var/obj/item/reagent_containers/food/snacks/blessed = allocate(/obj/item/reagent_containers/food/snacks)
	blessed.bitesize = 5
	blessed.reagents.add_reagent(/datum/reagent/consumable/nutriment, 20)
	blessed.AddComponent(/datum/component/blessed_food, caster, 1, caster.patron)
	var/obj/item/reagent_containers/food/snacks/other = allocate(/obj/item/reagent_containers/food/snacks)
	other.bitesize = 5
	other.reagents.add_reagent(/datum/reagent/consumable/nutriment, 20)
	other.AddComponent(/datum/component/blessed_food, caster, 1, caster.patron)
	var/obj/item/reagent_containers/food/snacks/empty = allocate(/obj/item/reagent_containers/food/snacks)
	empty.AddComponent(/datum/component/blessed_food, caster, 1, caster.patron)

	var/starting_favor = GLOB.church_favor.favor
	eater.nutrition = NUTRITION_LEVEL_HUNGRY
	var/ordinary_eaten = ordinary.attack(eater, eater)
	var/after_ordinary = GLOB.church_favor.favor - starting_favor
	eater.nutrition = NUTRITION_LEVEL_HUNGRY + 1
	var/full_bite = blessed.attack(eater, eater)
	var/after_full_bite = GLOB.church_favor.favor - starting_favor
	eater.nutrition = NUTRITION_LEVEL_HUNGRY
	var/hungry_bite = blessed.attack(eater, eater)
	var/after_hungry_bite = GLOB.church_favor.favor - starting_favor
	blessed.AddComponent(/datum/component/blessed_food, caster, 1, caster.patron)
	caster.nutrition = NUTRITION_LEVEL_HUNGRY
	var/shared_bite = blessed.attack(caster, caster)
	var/after_shared_bite = GLOB.church_favor.favor - starting_favor
	ADD_TRAIT(caster, TRAIT_NOHUNGER, TRAIT_GENERIC)
	var/no_hunger_bite = other.attack(caster, caster)
	var/after_no_hunger = GLOB.church_favor.favor - starting_favor
	REMOVE_TRAIT(caster, TRAIT_NOHUNGER, TRAIT_GENERIC)
	var/caster_bite = other.attack(caster, caster)
	var/after_caster_bite = GLOB.church_favor.favor - starting_favor
	var/empty_bite = empty.attack(eater, eater)
	var/after_empty_bite = GLOB.church_favor.favor - starting_favor
	GLOB.church_favor.favor = starting_favor
	qdel(caster.used_intent)
	qdel(eater.used_intent)

	TEST_ASSERT(ordinary_eaten && full_bite && hungry_bite && shared_bite && no_hunger_bite && caster_bite, "A test bite was not consumed")
	TEST_ASSERT_EQUAL(after_ordinary, 0, "Unblessed food generated divine favor")
	TEST_ASSERT_EQUAL(after_full_bite, 0, "A non-hungry eater generated divine favor")
	TEST_ASSERT_EQUAL(after_hungry_bite, 5, "A hungry eater did not generate 5 divine favor")
	TEST_ASSERT_EQUAL(after_shared_bite, 5, "A shared or reblessed food generated favor more than once")
	TEST_ASSERT_EQUAL(after_no_hunger, 5, "An eater who cannot get hungry generated divine favor")
	TEST_ASSERT_EQUAL(after_caster_bite, 10, "A hungry caster did not generate favor from a different blessed food")
	TEST_ASSERT(!empty_bite, "Empty food was consumed")
	TEST_ASSERT_EQUAL(after_empty_bite, 10, "Empty food generated divine favor")

/datum/unit_test/church_sermon_favor/Run()
	var/mob/living/carbon/human/preacher = allocate(/mob/living/carbon/human)
	preacher.set_species(/datum/species/human/northern)
	preacher.patron = GLOB.patronlist[/datum/patron/godless]
	var/mob/living/carbon/human/first = allocate(/mob/living/carbon/human)
	first.set_species(/datum/species/human/northern)
	first.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/mob/living/carbon/human/second = allocate(/mob/living/carbon/human)
	second.set_species(/datum/species/human/northern)
	second.patron = GLOB.patronlist[/datum/patron/divine/dendor]
	var/mob/living/carbon/human/heretic = allocate(/mob/living/carbon/human)
	heretic.set_species(/datum/species/human/northern)
	heretic.patron = GLOB.patronlist[/datum/patron/inhumen/graggar]
	var/mob/living/carbon/human/distant = allocate(/mob/living/carbon/human)
	distant.set_species(/datum/species/human/northern)
	distant.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/turf/distant_turf = locate(1, 1, run_loc_floor_bottom_left.z)
	first.forceMove(distant_turf)
	second.forceMove(distant_turf)
	distant.forceMove(distant_turf)

	var/starting_favor = GLOB.church_favor.favor
	var/no_attendees = preacher.inspire_sermon_attendees()
	var/empty_favor = GLOB.church_favor.favor - starting_favor
	first.forceMove(run_loc_floor_bottom_left)
	second.forceMove(run_loc_floor_bottom_left)
	var/attendees = preacher.inspire_sermon_attendees()
	var/earned_favor = GLOB.church_favor.favor - starting_favor
	var/datum/status_effect/buff/sermon/existing_buff = first.has_status_effect(/datum/status_effect/buff/sermon)
	if(existing_buff)
		existing_buff.duration = world.time + 1 MINUTES
	var/repeat_attendees = preacher.inspire_sermon_attendees()
	var/repeat_favor = GLOB.church_favor.favor - starting_favor
	preacher.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/including_preacher = preacher.inspire_sermon_attendees()
	var/total_favor = GLOB.church_favor.favor - starting_favor
	GLOB.church_favor.favor = starting_favor

	TEST_ASSERT_EQUAL(no_attendees, 0, "A sermon with no Tennite recipients counted attendees")
	TEST_ASSERT_EQUAL(empty_favor, 0, "A sermon with no Tennite recipients earned favor")
	TEST_ASSERT_EQUAL(attendees, 2, "The sermon did not count both nearby Tennites")
	TEST_ASSERT_EQUAL(earned_favor, 20, "The sermon did not earn 10 favor per Tennite")
	TEST_ASSERT(first.has_status_effect(/datum/status_effect/buff/sermon), "The first Tennite did not receive the sermon buff")
	TEST_ASSERT(second.has_status_effect(/datum/status_effect/buff/sermon), "The second Tennite did not receive the sermon buff")
	TEST_ASSERT(heretic.has_status_effect(/datum/status_effect/debuff/hereticsermon), "The heretic did not receive the sermon debuff")
	TEST_ASSERT(!distant.has_status_effect(/datum/status_effect/buff/sermon), "A distant Tennite received the sermon buff")
	TEST_ASSERT_EQUAL(repeat_attendees, 2, "Tennites with existing sermon buffs were not counted")
	TEST_ASSERT_EQUAL(repeat_favor, 40, "Refreshing sermon buffs earned the wrong amount of favor")
	TEST_ASSERT_EQUAL(existing_buff.duration, world.time + 20 MINUTES, "The existing sermon buff was not refreshed")
	TEST_ASSERT_EQUAL(including_preacher, 3, "The Tennite preacher did not count as a buff recipient")
	TEST_ASSERT_EQUAL(total_favor, 70, "Including the preacher earned the wrong amount of favor")

/datum/unit_test/church_candidate_portrait/Run()
	var/datum/church_election/election = GLOB.church_election
	var/icon/animated = icon('icons/effects/effects.dmi', "smoke", SOUTH)
	var/icon/credit_like = icon('icons/effects/effects.dmi', "nothing")
	credit_like.Insert(animated, dir = SOUTH)
	credit_like.Scale(96, 96)
	var/expected = icon2base64(icon(credit_like, "", SOUTH, 1))
	var/encoded = election.encode_portrait(credit_like)
	TEST_ASSERT_NOTEQUAL(encoded, icon2base64(credit_like), "The candidate portrait contained the full animated sprite sheet")
	TEST_ASSERT_EQUAL(encoded, expected, "The candidate portrait did not contain just the first south-facing frame")

/datum/unit_test/church_vicar_election/Run()
	var/datum/church_election/election = GLOB.church_election
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/candidate = allocate(/mob/living/carbon/human)
	candidate.set_species(/datum/species/human/northern)
	candidate.mind_initialize()
	candidate.job = "Acolyte"
	candidate.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	add_verb(candidate, /mob/living/carbon/human/proc/completesermon)
	ADD_TRAIT(candidate, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/mob/living/carbon/human/voter = allocate(/mob/living/carbon/human)
	voter.set_species(/datum/species/human/northern)
	voter.mind_initialize()
	voter.job = "Templar"
	ADD_TRAIT(voter, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/mob/living/carbon/human/outsider = allocate(/mob/living/carbon/human)
	outsider.set_species(/datum/species/human/northern)
	outsider.mind_initialize()
	outsider.job = "Watchman"
	ADD_TRAIT(outsider, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/mob/living/carbon/human/martyr = allocate(/mob/living/carbon/human)
	martyr.set_species(/datum/species/human/northern)
	martyr.mind_initialize()
	martyr.job = "Martyr"
	ADD_TRAIT(martyr, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)

	var/datum/tgui/candidate_ui = new(candidate, altar, "ChurchAltar")
	var/datum/tgui/voter_ui = new(voter, altar, "ChurchAltar")
	var/datum/tgui/outsider_ui = new(outsider, altar, "ChurchAltar")
	var/datum/tgui/martyr_ui = new(martyr, altar, "ChurchAltar")
	candidate_ui.status = UI_INTERACTIVE
	voter_ui.status = UI_INTERACTIVE
	outsider_ui.status = UI_INTERACTIVE
	martyr_ui.status = UI_INTERACTIVE
	altar.ui_act("start_vicar_election", list(), outsider_ui, altar.ui_state(outsider))
	TEST_ASSERT(!length(election.candidates), "An outsider started an election")
	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT(candidate.mind in election.candidates, "An Acolyte could not stand for vicar")
	TEST_ASSERT_EQUAL(election.election_ends, world.time + 15 MINUTES, "The election did not last 15 minutes")
	election.process()
	TEST_ASSERT(election in SSobj.processing, "The active election stopped processing")
	var/original_end = election.election_ends
	altar.ui_act("start_vicar_election", list(), voter_ui, altar.ui_state(voter))
	altar.ui_act("start_vicar_election", list(), voter_ui, altar.ui_state(voter))
	TEST_ASSERT_EQUAL(length(election.candidates), 2, "A second candidate could not join, or joined twice")
	TEST_ASSERT_EQUAL(election.election_ends, original_end, "A candidate joining reset the election timer")
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), outsider_ui, altar.ui_state(outsider))
	TEST_ASSERT_EQUAL(length(election.votes), 0, "An outsider voted")
	altar.ui_act("vote_vicar", list("candidate" = REF(outsider.mind)), voter_ui, altar.ui_state(voter))
	TEST_ASSERT_EQUAL(length(election.votes), 0, "A vote for a non-candidate was accepted")
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), candidate_ui, altar.ui_state(candidate))
	altar.ui_act("vote_vicar", list("candidate" = REF(voter.mind)), voter_ui, altar.ui_state(voter))
	var/list/election_data = altar.ui_data(candidate)
	var/list/candidate_entries = election_data["candidates"]
	TEST_ASSERT_EQUAL(length(candidate_entries), 2, "The UI did not list both candidates")
	var/list/first_entry = candidate_entries[1]
	var/list/second_entry = candidate_entries[2]
	TEST_ASSERT_EQUAL(first_entry["ref"], REF(candidate.mind), "The UI listed the wrong first candidate")
	TEST_ASSERT_EQUAL(first_entry["votes"], 1, "The UI showed the wrong vote count for the first candidate")
	TEST_ASSERT_EQUAL(first_entry["patron"], candidate.patron.name, "The UI showed the wrong patron")
	TEST_ASSERT(length(first_entry["portrait"]), "The candidate had no portrait")
	var/list/refreshed_data = altar.ui_data(voter)
	var/list/refreshed_entries = refreshed_data["candidates"]
	var/list/refreshed_entry = refreshed_entries[1]
	TEST_ASSERT_EQUAL(refreshed_entry["portrait"], first_entry["portrait"], "The candidate's portrait was not cached")
	TEST_ASSERT_EQUAL(second_entry["ref"], REF(voter.mind), "The UI listed the wrong second candidate")
	TEST_ASSERT_EQUAL(second_entry["votes"], 1, "The UI showed the wrong vote count for the second candidate")
	TEST_ASSERT_EQUAL(election_data["vote"], REF(candidate.mind), "The UI did not identify the voter's choice")
	election.election_ends = world.time - 1
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), voter_ui, altar.ui_state(voter))
	TEST_ASSERT(election.vicar in list(candidate.mind, voter.mind), "A tied election did not choose a tied candidate")
	TEST_ASSERT(!length(election.candidates), "An expired election accepted a late vote")
	TEST_ASSERT(!length(election.candidate_portraits), "Finished election retained candidate portraits")
	election.remove_vicar()

	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	altar.ui_act("start_vicar_election", list(), voter_ui, altar.ui_state(voter))
	election.election_ends = world.time - 1
	election.process()
	TEST_ASSERT(election.vicar in list(candidate.mind, voter.mind), "An election with no votes did not choose a candidate")
	election.remove_vicar()

	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	altar.ui_act("start_vicar_election", list(), voter_ui, altar.ui_state(voter))
	altar.ui_act("vote_vicar", list("candidate" = REF(voter.mind)), martyr_ui, altar.ui_state(martyr))
	altar.ui_act("vote_vicar", list("candidate" = REF(voter.mind)), candidate_ui, altar.ui_state(candidate))
	voter.stat = DEAD
	election.update_state()
	TEST_ASSERT_EQUAL(length(election.candidates), 1, "An ineligible candidate was not removed")
	TEST_ASSERT(!election.candidate_portraits[voter.mind], "An ineligible candidate's portrait was not removed")
	TEST_ASSERT_EQUAL(length(election.votes), 0, "Votes for an ineligible candidate were not cleared")
	TEST_ASSERT_EQUAL(election.election_ends, world.time + 15 MINUTES, "Losing one candidate cancelled the election")
	voter.stat = CONSCIOUS
	candidate.stat = DEAD
	election.update_state()
	TEST_ASSERT(!length(election.candidates) && !election.election_ends, "An election with no eligible candidates was not cancelled")
	TEST_ASSERT(!length(election.candidate_portraits), "A cancelled election retained candidate portraits")
	candidate.stat = CONSCIOUS

	candidate_ui.status = UI_UPDATE
	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT(!length(election.candidates), "A non-interactive user started an election")
	candidate_ui.status = UI_INTERACTIVE
	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	altar.ui_act("start_vicar_election", list(), voter_ui, altar.ui_state(voter))
	altar.ui_act("vote_vicar", list("candidate" = REF(voter.mind)), voter_ui, altar.ui_state(voter))
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), voter_ui, altar.ui_state(voter))
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), candidate_ui, altar.ui_state(candidate))
	altar.ui_act("vote_vicar", list("candidate" = REF(voter.mind)), martyr_ui, altar.ui_state(martyr))
	TEST_ASSERT_EQUAL(length(election.votes), 3, "Changing a vote created a duplicate ballot")
	election.election_ends = world.time - 1
	election.process()
	TEST_ASSERT(election.is_vicar(candidate), "A successful candidate did not become vicar")
	TEST_ASSERT(election in SSobj.processing, "The vicar stopped being monitored")
	TEST_ASSERT(has_church_head_authority(candidate), "The vicar lacks church authority")
	TEST_ASSERT(/mob/living/carbon/human/proc/churchpriestcurse in candidate.verbs, "The vicar did not receive the curse verb")
	TEST_ASSERT_EQUAL(length(election.granted_spells), 2, "The vicar did not receive recruitment spells")
	var/obj/effect/proc_holder/spell/self/convertrole/recruitment = election.granted_spells[1]
	TEST_ASSERT(recruitment.can_finish_recruitment(candidate), "The vicar could not recruit")
	TEST_ASSERT(!candidate.mind.has_spell(/datum/action/cooldown/spell/miracle/bishop_pack), "The vicar received Bishop miracles")
	var/obj/structure/roguemachine/vaultbank/church/bank = allocate(/obj/structure/roguemachine/vaultbank/church)
	TEST_ASSERT(bank.can_issue_loan(candidate), "The vicar cannot manage church finances")
	var/list/vicar_data = altar.ui_data(candidate)
	TEST_ASSERT(vicar_data["can_manage_devotion"], "The vicar cannot manage devotion")
	candidate.job = "Watchman"
	TEST_ASSERT(!has_church_head_authority(candidate), "A former church member retained vicar authority")
	candidate.job = "Acolyte"

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	TEST_ASSERT(candidate.put_in_hands(gem), "The vicar could not hold an offering")
	altar.attackby(gem, candidate)
	altar.ui_act("remove_offering", list("ref" = REF(gem)), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT_EQUAL(gem.loc, candidate, "The vicar could not retrieve an offering")
	TEST_ASSERT(!candidate.has_stress_event(/datum/stressevent/took_altar_offering), "The vicar received the offering removal penalty")

	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.set_species(/datum/species/human/northern)
	bishop.mind_initialize()
	bishop.job = "Bishop"
	TEST_ASSERT(!has_church_head_authority(candidate), "A vicar kept authority while a Bishop was alive")
	TEST_ASSERT(!recruitment.can_finish_recruitment(candidate), "The vicar could still recruit after a Bishop arrived")
	election.update_state()
	TEST_ASSERT(!election.vicar, "The vicar was not removed when a Bishop arrived")
	TEST_ASSERT(!(/mob/living/carbon/human/proc/churchpriestcurse in candidate.verbs), "The vicar kept the curse verb")
	TEST_ASSERT(/mob/living/carbon/human/proc/completesermon in candidate.verbs, "The former vicar lost a pre-existing verb")
	TEST_ASSERT(!bank.can_issue_loan(candidate), "The former vicar kept access to church finances")
	TEST_ASSERT(!candidate.mind.has_spell(/obj/effect/proc_holder/spell/self/convertrole/templar/vicar), "The former vicar kept a recruitment spell")
	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT(!length(election.candidates), "An election started while a Bishop was alive")
	bishop.stat = DEAD
	altar.ui_act("start_vicar_election", list(), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT(candidate.mind in election.candidates, "A dead Bishop prevented an election")
	bishop.stat = CONSCIOUS
	election.update_state()
	TEST_ASSERT(!length(election.candidates), "A living Bishop did not cancel the election")
	election.process()
	qdel(candidate_ui)
	qdel(voter_ui)
	qdel(outsider_ui)
	qdel(martyr_ui)
