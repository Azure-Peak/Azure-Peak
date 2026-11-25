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
	TEST_ASSERT_EQUAL(first_data["divine_favor"], floor((starting_favor + 3.91) * 10) / 10, "Altar did not round down the church's favor")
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
	TEST_ASSERT_EQUAL(entry["value"], 119, "The offering's value was incorrect")
	TEST_ASSERT_EQUAL(entry["favor_per_minute"], 1.1, "The offering's rate was not rounded down")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 1.1, "The displayed total rate was incorrect")
	TEST_ASSERT(entry["icon"], "The offering had no sprite preview")
	TEST_ASSERT(user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A Tennite did not receive a blessing for the offering")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/gave_altar_offering), "A Tennite did not receive the offering moodlet")

	var/datum/tgui/ui = new(user, altar, "ChurchAltar")
	ui.status = UI_UPDATE
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, altar, "A non-interactive user removed an offering")
	TEST_ASSERT(user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A failed retrieval removed the blessing")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/gave_altar_offering), "A failed retrieval removed the offering moodlet")

	var/obj/item/roguegem/ruby/other_gem = allocate(/obj/item/roguegem/ruby)
	other_gem.static_price = TRUE
	other_gem.sellprice = 206
	var/starting_favor = GLOB.church_favor.favor
	altar.last_favor_update = world.time - 30 SECONDS
	TEST_ASSERT(user.put_in_hands(other_gem), "Could not hold the second offering")
	user.patron = GLOB.patronlist[/datum/patron/inhumen/matthios]
	altar.attackby(other_gem, user)
	TEST_ASSERT_EQUAL(other_gem.loc, altar, "A non-Tennite could not make an offering")
	TEST_ASSERT(abs(GLOB.church_favor.favor - starting_favor - 0.55) < 0.0001, "Adding an offering did not settle the earlier partial interval")
	data = altar.ui_data(user)
	TEST_ASSERT(abs(data["favor_per_minute"] - 3.1) < 0.0001, "The displayed rate did not sum the individual rates")
	TEST_ASSERT(altar in SSobj.processing, "The altar did not start processing")
	altar.last_favor_update = world.time - 1 MINUTES
	altar.process()
	TEST_ASSERT(abs(GLOB.church_favor.favor - starting_favor - 3.65) < 0.0001, "Offerings did not generate the correct favor")

	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	ui.status = UI_INTERACTIVE
	altar.last_favor_update = world.time - 30 SECONDS
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, user, "A user could not retrieve an offering")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/took_altar_offering), "A Tennite did not receive the theft penalty")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "Stealing an offering did not remove the blessing")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/gave_altar_offering), "Stealing an offering did not remove the positive moodlet")
	TEST_ASSERT(abs(GLOB.church_favor.favor - starting_favor - 5.2) < 0.0001, "Removing an offering did not settle the earlier partial interval")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 206, "A removed offering still generated favor")
	TEST_ASSERT(altar in SSobj.processing, "The remaining offering stopped generating favor")
	altar.last_favor_update = world.time - 30 SECONDS
	qdel(other_gem)
	TEST_ASSERT(abs(GLOB.church_favor.favor - starting_favor - 6.2) < 0.0001, "Deleting an offering did not settle the earlier partial interval")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 0, "A deleted offering still generated favor")
	TEST_ASSERT(!(altar in SSobj.processing), "The empty altar continued processing")
	var/after_removal = GLOB.church_favor.favor
	altar.last_favor_update = world.time - 1 MINUTES
	altar.process()
	TEST_ASSERT_EQUAL(GLOB.church_favor.favor, after_removal, "An empty altar generated favor")
	GLOB.church_favor.favor = starting_favor
	qdel(ui)

/datum/unit_test/church_offering_visuals/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/obj/item/rogueweapon/sword/decorated/weapon = allocate(/obj/item/rogueweapon/sword/decorated)
	weapon.static_price = TRUE
	weapon.sellprice = 100
	TEST_ASSERT(user.put_in_hands(weapon), "Could not hold the weapon offering")
	altar.attackby(weapon, user)
	TEST_ASSERT_EQUAL(weapon.loc, altar, "The altar rejected the weapon offering")
	TEST_ASSERT(!length(altar.managed_overlays), "The weapon appeared on the altar")
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 1, "The weapon was omitted from the offering list")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 1, "The weapon did not generate favor")
	var/list/gems = list()
	for(var/gem_type in list(/obj/item/roguegem/ruby, /obj/item/roguegem/green, /obj/item/roguegem/blue, /obj/item/roguegem/yellow))
		var/obj/item/roguegem/gem = allocate(gem_type)
		gem.static_price = TRUE
		gem.sellprice = 100
		TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
		altar.attackby(gem, user)
		gems += gem
	TEST_ASSERT_EQUAL(length(altar.managed_overlays), 3, "The altar did not limit its displayed offerings")
	TEST_ASSERT_EQUAL(length(altar.offering_values), 5, "The display limit rejected an offering")
	var/list/columns = list()
	var/list/rows = list()
	for(var/mutable_appearance/preview as anything in altar.managed_overlays)
		TEST_ASSERT(preview.pixel_x >= 48, "An offering appeared on the left side of the altar")
		columns |= "[preview.pixel_x]"
		rows |= "[preview.pixel_y]"
	TEST_ASSERT_EQUAL(length(columns), 3, "The offerings did not occupy three columns")
	TEST_ASSERT_EQUAL(length(rows), 1, "The offerings did not occupy one row")
	var/obj/item/first = gems[1]
	first.forceMove(run_loc_floor_bottom_left)
	TEST_ASSERT_EQUAL(length(altar.managed_overlays), 3, "A removed offering was not replaced in the display")
	var/mutable_appearance/last_preview = altar.managed_overlays[3]
	var/obj/item/fourth = gems[4]
	var/icon/displayed_icon = icon(last_preview.icon)
	var/icon/expected_icon = icon(altar.offering_sprites[fourth])
	TEST_ASSERT_EQUAL(displayed_icon.Width(), expected_icon.Width(), "The displayed offering has the wrong width")
	TEST_ASSERT_EQUAL(displayed_icon.Height(), expected_icon.Height(), "The displayed offering has the wrong height")
	for(var/x in 1 to expected_icon.Width())
		for(var/y in 1 to expected_icon.Height())
			TEST_ASSERT_EQUAL(displayed_icon.GetPixel(x, y), expected_icon.GetPixel(x, y), "The next offering did not appear")
	for(var/obj/item/gem as anything in gems)
		qdel(gem)
	TEST_ASSERT(!length(altar.managed_overlays), "Offerings remained visible after removal")
	TEST_ASSERT_EQUAL(weapon.loc, altar, "Removing visible offerings removed the weapon")

/datum/unit_test/church_offering_retrieval/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.job = "Bishop"
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	ADD_TRAIT(user, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/obj/item/roguegem/ruby/gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the offering")
	altar.attackby(gem, user)
	TEST_ASSERT_EQUAL(gem.loc, altar, "The Bishop could not donate an offering")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 100, "The Bishop's offering did not contribute favor")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "The Bishop received a blessing for donating")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/gave_altar_offering), "The Bishop received the offering moodlet")
	qdel(gem)
	user.job = "Watchman"
	gem = allocate(/obj/item/roguegem/ruby)
	gem.static_price = TRUE
	gem.sellprice = 100
	TEST_ASSERT(user.put_in_hands(gem), "Could not hold the second offering")
	altar.attackby(gem, user)
	user.job = "Bishop"
	var/datum/tgui/ui = new(user, altar, "ChurchAltar")
	ui.status = UI_INTERACTIVE
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, user, "The Bishop could not retrieve an offering")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/took_altar_offering), "The Bishop received the theft penalty")
	TEST_ASSERT(user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "The Bishop lost the blessing while retrieving an offering")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/gave_altar_offering), "The Bishop lost the offering moodlet while retrieving an offering")
	user.job = "Watchman"
	TEST_ASSERT(!altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user)), "A stale offering could be retrieved")
	TEST_ASSERT(user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A stale retrieval removed the blessing")
	TEST_ASSERT(user.has_stress_event(/datum/stressevent/gave_altar_offering), "A stale retrieval removed the offering moodlet")
	altar.attackby(gem, user)
	var/obj/item/roguecoin/gold/first_coin = allocate(/obj/item/roguecoin/gold)
	var/obj/item/roguecoin/gold/second_coin = allocate(/obj/item/roguecoin/gold)
	TEST_ASSERT(user.put_in_hands(first_coin), "Could not fill the first hand")
	TEST_ASSERT(user.put_in_hands(second_coin, merge_stacks = FALSE), "Could not fill the second hand")
	user.patron = GLOB.patronlist[/datum/patron/godless]
	altar.ui_act("remove_offering", list("ref" = REF(gem)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(gem.loc, get_turf(user), "An offering was not dropped when the thief's hands were full")
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A non-Tennite kept the blessing after taking an offering")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/gave_altar_offering), "A non-Tennite kept the offering moodlet after taking an offering")
	TEST_ASSERT(!user.has_stress_event(/datum/stressevent/took_altar_offering), "A non-Tennite received the Tennite theft penalty")
	qdel(ui)

/datum/unit_test/church_offering_blessing_once/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/obj/structure/altar/other_altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.job = "Watchman"
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	ADD_TRAIT(user, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/ui = new(user, altar, "ChurchAltar")
	ui.status = UI_INTERACTIVE
	var/obj/item/roguegem/ruby/first = allocate(/obj/item/roguegem/ruby)
	first.static_price = TRUE
	first.sellprice = 100
	TEST_ASSERT(user.put_in_hands(first), "Could not hold the first offering")
	altar.attackby(first, user)
	var/datum/status_effect/buff/altar_divine_favor/blessing = user.has_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT(blessing, "The first offering did not grant a blessing")
	blessing.duration = world.time + 1 MINUTES
	user.job = "Bishop"
	altar.ui_act("remove_offering", list("ref" = REF(first)), ui, altar.ui_state(user))
	TEST_ASSERT_EQUAL(first.loc, user, "Could not retrieve the first offering")
	user.job = "Watchman"
	other_altar.attackby(first, user)
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 1 MINUTES, "Redonating the same item refreshed the blessing")
	TEST_ASSERT_EQUAL(other_altar.total_offering_value, 100, "A redonated item stopped generating favor")

	var/obj/item/roguegem/ruby/second = allocate(/obj/item/roguegem/ruby)
	second.static_price = TRUE
	second.sellprice = 100
	TEST_ASSERT(user.put_in_hands(second), "Could not hold the second offering")
	altar.attackby(second, user)
	TEST_ASSERT_EQUAL(blessing.duration, world.time + 10 MINUTES, "A separate item did not refresh the blessing")
	user.remove_status_effect(/datum/status_effect/buff/altar_divine_favor)
	TEST_ASSERT(user.put_in_hands(first), "Could not retrieve the redonated offering")
	altar.attackby(first, user)
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A redonated item granted another blessing")

	var/obj/item/roguegem/ruby/third = allocate(/obj/item/roguegem/ruby)
	third.static_price = TRUE
	third.sellprice = 100
	user.patron = GLOB.patronlist[/datum/patron/godless]
	TEST_ASSERT(user.put_in_hands(third), "Could not hold the non-Tennite offering")
	altar.attackby(third, user)
	TEST_ASSERT(user.put_in_hands(third), "Could not retrieve the non-Tennite offering")
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	altar.attackby(third, user)
	TEST_ASSERT(!user.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "An item previously donated by a non-Tennite granted a blessing")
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
	var/obj/item/roguegem/ruby/vicar_offering = allocate(/obj/item/roguegem/ruby)
	vicar_offering.static_price = TRUE
	vicar_offering.sellprice = 100
	TEST_ASSERT(candidate.put_in_hands(vicar_offering), "The vicar could not hold an offering")
	altar.attackby(vicar_offering, candidate)
	TEST_ASSERT_EQUAL(vicar_offering.loc, altar, "The vicar could not donate an offering")
	TEST_ASSERT_EQUAL(altar.total_offering_value, 100, "The vicar's offering did not contribute favor")
	TEST_ASSERT(!candidate.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "The vicar received a blessing for donating")
	TEST_ASSERT(!candidate.has_stress_event(/datum/stressevent/gave_altar_offering), "The vicar received the offering moodlet")
	altar.ui_act("remove_offering", list("ref" = REF(vicar_offering)), candidate_ui, altar.ui_state(candidate))
	TEST_ASSERT_EQUAL(vicar_offering.loc, candidate, "The vicar could not retrieve an offering")
	TEST_ASSERT(!candidate.has_stress_event(/datum/stressevent/took_altar_offering), "The vicar received the theft penalty")
	candidate.job = "Watchman"
	TEST_ASSERT(!has_church_head_authority(candidate), "A former church member retained vicar authority")
	altar.attackby(vicar_offering, candidate)
	TEST_ASSERT(!candidate.has_status_effect(/datum/status_effect/buff/altar_divine_favor), "A vicar's offering granted a blessing when redonated")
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
