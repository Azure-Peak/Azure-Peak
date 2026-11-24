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
	GLOB.church_favor.add(3.91)
	var/list/first_data = first.ui_data(null)
	var/list/second_data = second.ui_data(null)
	GLOB.church_favor.spend(3.91)
	TEST_ASSERT_EQUAL(first_data["divine_favor"], floor(starting_favor + 3.91), "Altar did not round down the church's favor")
	TEST_ASSERT_EQUAL(second_data["divine_favor"], first_data["divine_favor"], "Altars did not share the church's favor")

/datum/unit_test/church_offerings/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.job = "Watchman"
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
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
	gem.sellprice = 119
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, altar, "The altar did not retain the offering")
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 1, "The offering was not listed")
	var/list/entry = offerings[1]
	TEST_ASSERT_EQUAL(entry["favor"], 11, "The offering's divine favor value was not rounded down")
	TEST_ASSERT_EQUAL(data["offering_favor"], 11, "The displayed divine favor total was not rounded down")
	TEST_ASSERT(entry["icon"], "The offering had no sprite preview")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "Deposit granted a blessing before consecration")

	var/datum/tgui/ui = new(user, altar, "ChurchAltar")
	ui.status = UI_INTERACTIVE
	TEST_ASSERT(!altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user)), "A removed UI action was accepted")
	TEST_ASSERT_EQUAL(gem.loc, altar, "A user removed an offering through the old UI action")
	user.job = "Bishop"
	TEST_ASSERT(!altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user)), "The Bishop used the removed UI action")
	TEST_ASSERT_EQUAL(gem.loc, altar, "The Bishop removed an offering through the old UI action")
	user.job = "Watchman"

	var/obj/item/roguegem/ruby/other_gem = allocate(/obj/item/roguegem/ruby)
	other_gem.static_price = TRUE
	other_gem.sellprice = 206
	TEST_ASSERT(user.put_in_hands(other_gem), "Could not hold the second offering")
	altar.attackby(other_gem, user)
	data = altar.ui_data(user)
	TEST_ASSERT_EQUAL(data["offering_favor"], 32, "The displayed divine favor total was not calculated before rounding")
	gem.forceMove(run_loc_floor_bottom_left)
	TEST_ASSERT_EQUAL(altar.total_offering_value, 206, "An externally moved offering still generated favor")
	TEST_ASSERT_EQUAL(length(altar.offering_values), 1, "An externally moved offering remained listed")
	qdel(other_gem)
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A deleted offering still generated favor")
	qdel(ui)

/datum/unit_test/church_offering_rules/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]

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

/datum/unit_test/church_offering_scenario
	abstract_type = /datum/unit_test/church_offering_scenario
	var/list/previous_vaults
	var/previous_favor
	var/previous_consecration

/datum/unit_test/church_offering_scenario/New()
	. = ..()
	previous_vaults = GLOB.church_offering_vaults
	GLOB.church_offering_vaults = list()
	previous_favor = GLOB.church_favor.favor
	previous_consecration = GLOB.church_favor.next_consecration

/datum/unit_test/church_offering_scenario/Destroy()
	. = ..()
	GLOB.church_offering_vaults = previous_vaults
	GLOB.church_favor.favor = previous_favor
	GLOB.church_favor.next_consecration = previous_consecration

/obj/effect/altar_test_obstacle
	opacity = TRUE

/datum/unit_test/church_consecration_visuals
	parent_type = /datum/unit_test/church_offering_scenario

/datum/unit_test/church_consecration_visuals/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	allocate(/obj/structure/roguemachine/offering_vault)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.set_species(/datum/species/human/northern)
	bishop.mind_initialize()
	bishop.job = "Bishop"
	bishop.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/mob/living/carbon/human/visible = allocate(/mob/living/carbon/human, get_step(altar, NORTH))
	visible.set_species(/datum/species/human/northern)
	var/turf/obstacle_turf = get_step(altar, EAST)
	allocate(/obj/effect/altar_test_obstacle, obstacle_turf)
	var/mob/living/carbon/human/hidden = allocate(/mob/living/carbon/human, get_step(obstacle_turf, EAST))
	hidden.set_species(/datum/species/human/northern)
	var/mob/living/carbon/human/blind = allocate(/mob/living/carbon/human)
	blind.set_species(/datum/species/human/northern)
	ADD_TRAIT(blind, TRAIT_BLIND, TRAIT_GENERIC)
	TEST_ASSERT(visible in viewers(altar), "The visible test observer cannot see the altar")
	TEST_ASSERT(!(hidden in viewers(altar)), "The obstacle did not block sight of the altar")

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	TEST_ASSERT(bishop.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, bishop)
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(altar.consecrate(bishop), "Consecration failed")
	TEST_ASSERT_EQUAL(bishop.confused, 5, "The consecrating Bishop was not flashed")
	TEST_ASSERT_EQUAL(visible.confused, 5, "A visible observer was not flashed like Anastasis")
	TEST_ASSERT_EQUAL(hidden.confused, 0, "An observer behind an obstacle was flashed")
	TEST_ASSERT_EQUAL(blind.confused, 0, "A blind observer was affected by the flash")
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_combined", "Successful consecration did not show the fire")

	GLOB.church_favor.next_consecration = world.time + 2 SECONDS
	altar.reset_consecration_appearance()
	sleep(5)
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_combined", "A stale reset cleared the appearance before the shared cooldown")
	sleep(25)
	TEST_ASSERT_EQUAL(altar.icon_state, "altar", "The altar did not reset when the shared cooldown ended")

	var/mob/living/carbon/human/ascendant = allocate(/mob/living/carbon/human)
	ascendant.set_species(/datum/species/human/northern)
	ascendant.mind_initialize()
	ascendant.patron = GLOB.patronlist[/datum/patron/inhumen/matthios]
	var/obj/item/roguegem/ruby/corrupt = allocate(/obj/item/roguegem/ruby)
	corrupt.static_price = TRUE
	corrupt.sellprice = 100
	TEST_ASSERT(ascendant.put_in_hands(corrupt), "Could not hold the corrupt offering")
	altar.attackby(corrupt, ascendant)
	TEST_ASSERT(altar.consecrate(bishop), "Corrupted consecration failed")
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_corrupted", "Corrupted consecration did not show the tendrils")
	altar.reset_consecration_appearance()
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_corrupted", "A stale reset cleared the newer corrupted appearance")
	GLOB.church_favor.next_consecration = 0
	altar.reset_consecration_appearance()
	TEST_ASSERT_EQUAL(altar.icon_state, "altar", "The corrupted altar did not reset after the cooldown")

/datum/unit_test/church_offering_blessing
	parent_type = /datum/unit_test/church_offering_scenario

/datum/unit_test/church_offering_blessing/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/obj/structure/altar/other_altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	user.job = "Bishop"
	var/base_willpower = user.get_stat(STATKEY_WIL)
	var/base_fortune = user.get_stat(STATKEY_LCK)
	var/starting_favor = GLOB.church_favor.favor
	var/previous_cooldown = GLOB.church_favor.next_consecration
	GLOB.church_favor.next_consecration = 0

	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 29
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, user, "An offering worth less than 30 mammon was accepted")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/altar_consecration), "A rejected offering granted peace")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A rejected offering granted divine favor")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A rejected offering generated favor")

	gem.sellprice = 100
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, altar, "A valid offering was rejected")
	TEST_ASSERT(!gem.unmintable, "An unconsecrated offering became town property")
	TEST_ASSERT(!altar.consecrate(user), "Consecration succeeded without a vault")
	TEST_ASSERT_EQUAL(gem.loc, altar, "Missing vault consumed the offering")
	TEST_ASSERT(!gem.unmintable, "A failed consecration marked an offering as town property")
	TEST_ASSERT_EQUAL(GLOB.church_favor.next_consecration, 0, "Missing vault consumed the cooldown")
	var/obj/structure/roguemachine/offering_vault/vault = allocate(/obj/structure/roguemachine/offering_vault)
	var/obj/structure/roguemachine/offering_vault/duplicate = allocate(/obj/structure/roguemachine/offering_vault)
	TEST_ASSERT(!altar.consecrate(user), "Consecration succeeded with ambiguous vaults")
	qdel(duplicate)
	TEST_ASSERT(altar.consecrate(user), "Consecration failed")
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_combined", "Successful consecration did not change the altar's appearance")
	TEST_ASSERT_EQUAL(gem.loc, vault, "Consecrated offering did not reach the vault")
	TEST_ASSERT(gem.unmintable, "Consecrated offering did not become town property")
	TEST_ASSERT_EQUAL(GLOB.church_favor.favor - starting_favor, 10, "Consecration granted the wrong favor")
	TEST_ASSERT_EQUAL(GLOB.church_favor.next_consecration, world.time + 30 MINUTES, "Consecration set the wrong cooldown")
	var/datum/stressevent/mood = user.get_stress_event(/datum/stressevent/altar_consecration)
	var/datum/status_effect/buff/altar_divine_favor/blessing = user.has_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT(mood, "A donor did not receive the consecration moodlet")
	TEST_ASSERT_EQUAL(mood.stressadd, -10, "The offering moodlet was not strongly positive")
	TEST_ASSERT_EQUAL(mood.timer, 20 MINUTES, "The offering moodlet had the wrong duration")
	TEST_ASSERT(blessing, "A Tennite did not receive divine favor")
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 5 MINUTES, "A 100 mammon offering had the wrong duration")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_WIL), base_willpower + 1, "The blessing did not increase willpower")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_LCK), base_fortune + 1, "The blessing did not increase fortune")

	TEST_ASSERT(user.put_in_hands(gem), "Could not retrieve the consecrated offering")
	TEST_ASSERT(gem.unmintable, "The retrieved offering lost its town-property flag")
	other_altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, user, "A consecrated item was accepted again")
	var/obj/item/reagent_containers/glass/cup/golden/cup = allocate(/obj/item/reagent_containers/glass/cup/golden)
	cup.static_price = TRUE
	cup.sellprice = 100
	gem.forceMove(cup)
	TEST_ASSERT(user.put_in_hands(cup), "Could not hold the container")
	other_altar.attackby(cup, user)
	TEST_ASSERT_EQUAL(cup.loc, user, "A container holding a consecrated item was accepted")
	qdel(cup)
	var/obj/item/roguegem/ruby/second = allocate(/obj/item/roguegem/ruby)
	second.static_price = TRUE
	second.sellprice = 1000
	TEST_ASSERT(user.put_in_hands(second), "Could not hold the second offering")
	other_altar.attackby(second, user)
	TEST_ASSERT(!other_altar.consecrate(user), "A second altar bypassed the shared cooldown")
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(other_altar.consecrate(user), "Second consecration failed after the cooldown")
	blessing = user.has_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 20 MINUTES, "A 1000 mammon offering had the wrong duration")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_WIL), base_willpower + 1, "Renewed blessing stacked willpower")
	TEST_ASSERT_EQUAL(user.get_stat(STATKEY_LCK), base_fortune + 1, "Renewed blessing stacked fortune")
	var/obj/item/reagent_containers/glass/cup/golden/small = allocate(/obj/item/reagent_containers/glass/cup/golden)
	var/obj/item/roguegem/ruby/nested = allocate(/obj/item/roguegem/ruby)
	nested.forceMove(small)
	small.static_price = TRUE
	small.sellprice = 30
	TEST_ASSERT(user.put_in_hands(small), "Could not hold the minimum offering")
	other_altar.attackby(small, user)
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(other_altar.consecrate(user), "Minimum offering could not be consecrated")
	TEST_ASSERT(small.unmintable && nested.unmintable, "Consecrated container and its contents did not become town property")
	blessing = user.has_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 5 MINUTES, "Blessing duration fell below the lower clamp")
	user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
	GLOB.church_favor.favor = starting_favor
	GLOB.church_favor.next_consecration = previous_cooldown

/datum/unit_test/church_offering_corruption
	parent_type = /datum/unit_test/church_offering_scenario

/datum/unit_test/church_offering_corruption/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/obj/structure/roguemachine/offering_vault/vault = allocate(/obj/structure/roguemachine/offering_vault)
	var/mob/living/carbon/human/tennite = allocate(/mob/living/carbon/human)
	tennite.set_species(/datum/species/human/northern)
	tennite.mind_initialize()
	tennite.job = "Bishop"
	tennite.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/mob/living/carbon/human/ascendant = allocate(/mob/living/carbon/human)
	ascendant.set_species(/datum/species/human/northern)
	ascendant.mind_initialize()
	ascendant.patron = GLOB.patronlist[/datum/patron/inhumen/matthios]
	var/obj/item/roguegem/ruby/regular = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/corrupt = allocate(/obj/item/roguegem/ruby)
	regular.static_price = TRUE
	corrupt.static_price = TRUE
	regular.sellprice = 275
	corrupt.sellprice = 275
	TEST_ASSERT(tennite.put_in_hands(regular), "Could not hold the regular offering")
	TEST_ASSERT(ascendant.put_in_hands(corrupt), "Could not hold the corrupt offering")
	altar.attackby(regular, tennite)
	altar.attackby(corrupt, ascendant)
	TEST_ASSERT_EQUAL(altar.corruption_value, 275, "Ascendant offering did not add corruption")
	corrupt.forceMove(ascendant)
	TEST_ASSERT_EQUAL(altar.corruption_value, 0, "Removed offering left corruption behind")
	altar.attackby(corrupt, ascendant)
	var/starting_favor = GLOB.church_favor.favor
	var/previous_cooldown = GLOB.church_favor.next_consecration
	var/tennite_will = tennite.get_stat(STATKEY_WIL)
	var/tennite_fortune = tennite.get_stat(STATKEY_LCK)
	var/ascendant_will = ascendant.get_stat(STATKEY_WIL)
	var/ascendant_fortune = ascendant.get_stat(STATKEY_LCK)
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(!altar.consecrate(ascendant), "An unauthorized donor consecrated offerings")
	TEST_ASSERT(altar.consecrate(tennite), "Equal corruption did not resolve")
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_corrupted", "Corrupted consecration did not change the altar's appearance")
	TEST_ASSERT(QDELETED(regular) && QDELETED(corrupt), "Corrupted offerings were not devoured")
	TEST_ASSERT(!length(vault.contents), "Devoured offerings reached the vault")
	TEST_ASSERT_EQUAL(GLOB.church_favor.favor, starting_favor, "Corrupted consecration granted favor")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "Devoured offerings remained in the altar")
	TEST_ASSERT(tennite.has_stress_event(/datum/stressevent/altar_corruption), "Tennite donor did not receive the negative moodlet")
	TEST_ASSERT(ascendant.has_stress_event(/datum/stressevent/altar_ascendant), "Ascendant donor did not receive the positive moodlet")
	var/datum/status_effect/curse = tennite.has_status_effect(/datum/status_effect/debuff/altar_corruption)
	var/datum/status_effect/boon = ascendant.has_status_effect(/datum/status_effect/buff/altar_ascendant_favor)
	TEST_ASSERT(curse && boon, "Corrupted consecration did not grant both effects")
	TEST_ASSERT_EQUAL(curse.duration, world.time + 12.5 MINUTES, "Curse duration did not scale with total value")
	TEST_ASSERT_EQUAL(boon.duration, curse.duration, "Donor effect durations did not match")
	TEST_ASSERT_EQUAL(tennite.get_stat(STATKEY_WIL), tennite_will - 1, "The curse did not reduce willpower")
	TEST_ASSERT_EQUAL(tennite.get_stat(STATKEY_LCK), tennite_fortune - 1, "The curse did not reduce fortune")
	TEST_ASSERT_EQUAL(ascendant.get_stat(STATKEY_WIL), ascendant_will + 1, "The boon did not increase willpower")
	TEST_ASSERT_EQUAL(ascendant.get_stat(STATKEY_LCK), ascendant_fortune + 1, "The boon did not increase fortune")
	GLOB.church_favor.next_consecration = previous_cooldown

/datum/unit_test/church_offering_mixed
	parent_type = /datum/unit_test/church_offering_scenario

/datum/unit_test/church_offering_mixed/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/obj/structure/roguemachine/offering_vault/vault = allocate(/obj/structure/roguemachine/offering_vault)
	var/mob/living/carbon/human/tennite = allocate(/mob/living/carbon/human)
	tennite.set_species(/datum/species/human/northern)
	tennite.mind_initialize()
	tennite.job = "Bishop"
	tennite.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/mob/living/carbon/human/ascendant = allocate(/mob/living/carbon/human)
	ascendant.set_species(/datum/species/human/northern)
	ascendant.mind_initialize()
	ascendant.patron = GLOB.patronlist[/datum/patron/inhumen/baotha]
	var/obj/item/roguegem/ruby/regular = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/corrupt = allocate(/obj/item/roguegem/ruby)
	regular.static_price = TRUE
	corrupt.static_price = TRUE
	regular.sellprice = 600
	corrupt.sellprice = 400
	TEST_ASSERT(tennite.put_in_hands(regular), "Could not hold the regular offering")
	TEST_ASSERT(ascendant.put_in_hands(corrupt), "Could not hold the corrupt offering")
	altar.attackby(regular, tennite)
	altar.attackby(corrupt, ascendant)
	var/list/data = altar.ui_data(tennite)
	TEST_ASSERT(!("corruption_value" in data), "The UI exposed the corruption pool")
	var/starting_favor = GLOB.church_favor.favor
	var/previous_cooldown = GLOB.church_favor.next_consecration
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(altar.consecrate(tennite), "Consecration with a smaller corruption pool failed")
	TEST_ASSERT_EQUAL(regular.loc, vault, "Regular offering did not reach the vault")
	TEST_ASSERT_EQUAL(corrupt.loc, vault, "Ascendant offering did not reach the vault")
	TEST_ASSERT_EQUAL(GLOB.church_favor.favor - starting_favor, 100, "Mixed offerings granted the wrong favor")
	TEST_ASSERT(tennite.has_stress_event(/datum/stressevent/altar_consecration), "Tennite donor did not receive a positive moodlet")
	TEST_ASSERT(ascendant.has_stress_event(/datum/stressevent/altar_consecration), "Ascendant donor did not receive a positive moodlet")
	TEST_ASSERT(ascendant.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "Ascendant donor did not receive a blessing")

	var/obj/item/roguegem/ruby/large_corrupt = allocate(/obj/item/roguegem/ruby)
	large_corrupt.static_price = TRUE
	large_corrupt.sellprice = 2000
	TEST_ASSERT(ascendant.put_in_hands(large_corrupt), "Could not hold the large offering")
	altar.attackby(large_corrupt, ascendant)
	GLOB.church_favor.next_consecration = 0
	TEST_ASSERT(altar.consecrate(tennite), "A greater corruption pool did not resolve")
	TEST_ASSERT_EQUAL(altar.icon_state, "altar_corrupted", "A later corrupted consecration did not replace the successful appearance")
	TEST_ASSERT(QDELETED(large_corrupt), "A corrupt-only offering was not devoured")
	var/datum/status_effect/boon = ascendant.has_status_effect(/datum/status_effect/buff/altar_ascendant_favor)
	TEST_ASSERT(boon, "Ascendant donor did not receive a boon")
	TEST_ASSERT_EQUAL(boon.duration, world.time + 20 MINUTES, "Boon duration exceeded the upper clamp")
	TEST_ASSERT_EQUAL(GLOB.church_favor.favor - starting_favor, 100, "Corrupted consecration granted favor")
	GLOB.church_favor.favor = starting_favor
	GLOB.church_favor.next_consecration = previous_cooldown

/datum/unit_test/church_offering_faith/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	for(var/faith in list(/datum/patron/godless, /datum/patron/old_god))
		user.patron = GLOB.patronlist[faith]
		altar.attackby(gem, user)
		TEST_ASSERT_EQUAL(gem.loc, user, "An ineligible faith could donate")

/datum/unit_test/church_offering_vault/Run()
	var/obj/structure/roguemachine/offering_vault/vault = allocate(/obj/structure/roguemachine/offering_vault)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.used_intent = new /datum/intent/food
	user.patron = GLOB.patronlist[/datum/patron/godless]
	var/obj/item/roguegem/ruby/first = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/second = allocate(/obj/item/roguegem/ruby)
	first.unmintable = TRUE
	second.unmintable = TRUE
	first.forceMove(vault)
	second.forceMove(vault)
	var/list/data = vault.ui_data(user)
	var/list/offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 2, "The vault did not list both offerings")
	var/list/entry = offerings[1]
	TEST_ASSERT(entry["icon"], "The vault did not show an offering sprite")
	var/obj/item/rogueweapon/sword/weapon = allocate(/obj/item/rogueweapon/sword)
	vault.attackby(weapon, user)
	TEST_ASSERT_EQUAL(first.loc, get_turf(vault), "The first strike did not eject an offering")
	TEST_ASSERT_EQUAL(second.loc, vault, "One strike ejected more than one offering")
	TEST_ASSERT(first.unmintable, "The ejected offering lost its town-property flag")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/robbed_offering_vault), "A non-Tennite received the robbery moodlet")
	data = vault.ui_data(user)
	offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 1, "The ejected offering remained in the vault UI")
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	user.job = "Bishop"
	vault.attackby(weapon, user)
	TEST_ASSERT_EQUAL(second.loc, get_turf(vault), "The second strike did not eject the remaining offering")
	var/datum/stressevent/mood = user.get_stress_event(/datum/stressevent/robbed_offering_vault)
	TEST_ASSERT(mood, "A Tennite Bishop did not receive the robbery moodlet")
	TEST_ASSERT_EQUAL(mood.stressadd, 10, "The robbery moodlet was not strongly negative")
	TEST_ASSERT_EQUAL(mood.timer, 20 MINUTES, "The robbery moodlet had the wrong duration")
	user.remove_stress(/datum/stressevent/robbed_offering_vault)
	vault.attackby(weapon, user)
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/robbed_offering_vault), "Striking an empty vault did not penalize a Tennite")
	data = vault.ui_data(user)
	offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 0, "The empty vault still listed offerings")
	qdel(user.used_intent)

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
	TEST_ASSERT_EQUAL(first_entry["role"], "Acolyte", "The UI showed the wrong role for the Acolyte")
	TEST_ASSERT(!("portrait" in first_entry), "The UI still included a candidate portrait")
	TEST_ASSERT_EQUAL(second_entry["ref"], REF(voter.mind), "The UI listed the wrong second candidate")
	TEST_ASSERT_EQUAL(second_entry["votes"], 1, "The UI showed the wrong vote count for the second candidate")
	TEST_ASSERT_EQUAL(second_entry["role"], "Templar", "The UI showed the wrong role for the Templar")
	TEST_ASSERT_EQUAL(election_data["vote"], REF(candidate.mind), "The UI did not identify the voter's choice")
	altar.ui_act("start_vicar_election", list(), martyr_ui, altar.ui_state(martyr))
	var/list/martyr_data = altar.ui_data(candidate)
	var/list/martyr_entries = martyr_data["candidates"]
	TEST_ASSERT_EQUAL(length(martyr_entries), 3, "The Martyr could not stand for vicar")
	var/list/martyr_entry = martyr_entries[3]
	TEST_ASSERT_EQUAL(martyr_entry["role"], "Martyr", "The UI showed the wrong role for the Martyr")
	martyr.stat = DEAD
	election.update_state()
	martyr.stat = CONSCIOUS
	election.election_ends = world.time - 1
	altar.ui_act("vote_vicar", list("candidate" = REF(candidate.mind)), voter_ui, altar.ui_state(voter))
	TEST_ASSERT(election.vicar in list(candidate.mind, voter.mind), "A tied election did not choose a tied candidate")
	TEST_ASSERT(!length(election.candidates), "An expired election accepted a late vote")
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
	TEST_ASSERT_EQUAL(length(election.votes), 0, "Votes for an ineligible candidate were not cleared")
	TEST_ASSERT_EQUAL(election.election_ends, world.time + 15 MINUTES, "Losing one candidate cancelled the election")
	voter.stat = CONSCIOUS
	candidate.stat = DEAD
	election.update_state()
	TEST_ASSERT(!length(election.candidates) && !election.election_ends, "An election with no eligible candidates was not cancelled")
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
