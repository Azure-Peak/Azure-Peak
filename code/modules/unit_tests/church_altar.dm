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

/datum/unit_test/church_devotion/Run()
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_favor/previous_favor = GLOB.church_favor
	var/datum/church_devotion/devotion = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	pool.add(1800)
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/obj/structure/altar/other_altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.job = "Bishop"
	ADD_TRAIT(bishop, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/mob/living/carbon/human/outsider = allocate(/mob/living/carbon/human)
	outsider.job = "Watchman"
	ADD_TRAIT(outsider, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/bishop_ui = new(bishop, altar, "ChurchAltar")
	var/datum/tgui/outsider_ui = new(outsider, altar, "ChurchAltar")
	bishop_ui.status = UI_INTERACTIVE
	outsider_ui.status = UI_INTERACTIVE

	var/rejected_outsider = !altar.ui_act("select_devotion_path", list("path" = "undivided"), outsider_ui, altar.ui_state(outsider))
	var/rejected_invalid_path = !altar.ui_act("select_devotion_path", list("path" = "invalid"), bishop_ui, altar.ui_state(bishop))
	var/unchanged_icon = altar.icon_state == "altar" && other_altar.icon_state == "altar"
	bishop_ui.status = UI_UPDATE
	var/rejected_noninteractive = !altar.ui_act("select_devotion_path", list("path" = "undivided"), bishop_ui, altar.ui_state(bishop))
	bishop_ui.status = UI_INTERACTIVE
	var/selected = altar.ui_act("select_devotion_path", list("path" = "undivided"), bishop_ui, altar.ui_state(bishop))
	var/obj/structure/altar/late_altar = allocate(/obj/structure/altar)
	var/updated_icons = altar.icon_state == "altar_undivided" && other_altar.icon_state == "altar_undivided" && late_altar.icon_state == "altar_undivided"
	var/rejected_switch = !altar.ui_act("select_devotion_path", list("path" = "fragmented"), bishop_ui, altar.ui_state(bishop))
	var/list/shared_data = other_altar.ui_data(outsider)
	var/list/shared_devotion = shared_data["devotion"]
	var/list/upgrades = shared_devotion["upgrades"]
	var/rejected_outsider_purchase = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_heavens"), outsider_ui, altar.ui_state(outsider))
	var/rejected_locked = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_shepherd"), bishop_ui, altar.ui_state(bishop))
	var/rejected_unknown = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "invalid"), bishop_ui, altar.ui_state(bishop))
	var/first = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_heavens"), bishop_ui, altar.ui_state(bishop))
	var/rejected_duplicate = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_heavens"), bishop_ui, altar.ui_state(bishop))
	var/second = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_shepherd"), bishop_ui, altar.ui_state(bishop))
	var/third = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "voice_dead"), bishop_ui, altar.ui_state(bishop))
	var/rejected_insufficient = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "requisitions"), bishop_ui, altar.ui_state(bishop))
	var/final_favor = pool.favor
	var/list/final_data = other_altar.ui_data(outsider)
	var/list/final_devotion = final_data["devotion"]
	var/list/final_upgrades = final_devotion["upgrades"]
	var/list/first_upgrade = final_upgrades[1]
	pool.add(10000)
	var/list/branches = list(
		list("requisitions", "concord", "armaments"),
		list("sacred_grounds_1", "sacred_grounds_2", "sanctuary"),
		list("sunlight_1", "sunlight_2", "let_there_be_light"),
	)
	var/branches_work = TRUE
	for(var/list/branch as anything in branches)
		if(devotion.purchase(branch[2], bishop) || devotion.purchase(branch[3], bishop))
			branches_work = FALSE
		if(!devotion.purchase(branch[1], bishop) || devotion.purchase(branch[3], bishop))
			branches_work = FALSE
		if(!devotion.purchase(branch[2], bishop))
			branches_work = FALSE
		if(branch[3] != "let_there_be_light" && !devotion.purchase(branch[3], bishop))
			branches_work = FALSE
	var/datum/church_devotion/fragmented = new
	var/selected_fragmented = fragmented.select_path("fragmented", bishop)
	var/list/fragmented_data = fragmented.get_ui_data()
	var/list/fragmented_upgrades = fragmented_data["upgrades"]
	var/rejected_fragmented_upgrade = !fragmented.purchase("voice_heavens", bishop)
	GLOB.church_devotion = previous_devotion
	GLOB.church_favor = previous_favor
	qdel(devotion)
	qdel(fragmented)
	qdel(pool)
	qdel(bishop_ui)
	qdel(outsider_ui)

	TEST_ASSERT(rejected_outsider && rejected_invalid_path && rejected_noninteractive, "An invalid or unauthorized path selection succeeded")
	TEST_ASSERT(unchanged_icon && updated_icons, "Path selection did not update existing and newly created altar sprites correctly")
	TEST_ASSERT(selected && rejected_switch, "The path selection was not permanent")
	TEST_ASSERT_EQUAL(shared_devotion["selected_path"], "undivided", "Altars did not share the chosen path")
	TEST_ASSERT_EQUAL(length(upgrades), 12, "The Undivided tree did not expose all upgrades")
	TEST_ASSERT(rejected_outsider_purchase && rejected_locked && rejected_unknown && rejected_duplicate, "An invalid upgrade purchase succeeded")
	TEST_ASSERT(first && second && third, "The prerequisite chain could not be unlocked")
	TEST_ASSERT(rejected_insufficient, "An unaffordable upgrade was purchased")
	TEST_ASSERT_EQUAL(final_favor, 0, "Purchases or rejected transactions changed the wrong amount of favor")
	TEST_ASSERT(first_upgrade["purchased"], "The purchased upgrade was not visible at the other altar")
	TEST_ASSERT(branches_work, "An Undivided branch did not enforce its prerequisite chain")
	TEST_ASSERT(selected_fragmented && length(fragmented_upgrades) == 98 && rejected_fragmented_upgrade, "The Fragmented path did not have its own deity trees")

/datum/unit_test/church_fragmented_devotion/Run()
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_favor/previous_favor = GLOB.church_favor
	var/datum/church_devotion/devotion = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	pool.add(1400)
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.job = "Bishop"
	ADD_TRAIT(bishop, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/mob/living/carbon/human/outsider = allocate(/mob/living/carbon/human)
	outsider.job = "Watchman"
	ADD_TRAIT(outsider, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/bishop_ui = new(bishop, altar, "ChurchAltar")
	var/datum/tgui/outsider_ui = new(outsider, altar, "ChurchAltar")
	bishop_ui.status = UI_INTERACTIVE
	outsider_ui.status = UI_INTERACTIVE
	var/selected = altar.ui_act("select_devotion_path", list("path" = "fragmented"), bishop_ui, altar.ui_state(bishop))
	var/list/tree_data = devotion.get_ui_data()
	var/list/groups = tree_data["groups"]
	var/list/upgrades = tree_data["upgrades"]
	var/list/expected_ids = list("miracles", "faith", "revival", "arms", "miracles_2", "faith_2", "revival_2", "arms_2", "faith_3", "arms_3")
	var/list/expected_costs = list(50, 50, 100, 100, 100, 100, 250, 250, 500, 500)
	var/list/expected_tiers = list(1, 1, 1, 1, 2, 2, 2, 2, 3, 3)
	var/list/expected_prerequisites = list("", "", "", "", "miracles", "faith", "revival", "arms", "faith_2", "arms_2")
	var/list/expected_groups = list("astrata", "noc", "abyssor", "dendor", "eora", "malum", "necra", "pestra", "ravox", "xylix")
	var/catalog_correct = length(groups) == 10 && length(upgrades) == 98
	var/descriptions_correct = TRUE
	var/abyssor_arms_description
	for(var/list/entry as anything in upgrades)
		var/group_name = devotion.selected_path.groups[entry["group_id"]]
		var/description = entry["description"]
		var/is_astrata_revival = entry["id"] in list("astrata:revival", "astrata:revival_2")
		if((!is_astrata_revival && !findtext(description, group_name)) || findtext(description, "%PATRON%") || findtext(description, "this patron") || findtext(description, "that patron"))
			descriptions_correct = FALSE
		if(entry["id"] == "abyssor:arms_2")
			abyssor_arms_description = description
	for(var/list/group as anything in groups)
		var/group_id = group["id"]
		if(!(group_id in expected_groups))
			catalog_correct = FALSE
		for(var/index in 1 to length(expected_ids))
			var/datum/church_devotion_upgrade/upgrade = devotion.selected_path.upgrades["[group_id]:[expected_ids[index]]"]
			if(group_id == "necra" && (expected_ids[index] in list("revival", "revival_2")))
				if(upgrade)
					catalog_correct = FALSE
				continue
			if(!upgrade || upgrade.group_id != group_id || upgrade.cost != expected_costs[index] || upgrade.tier != expected_tiers[index])
				catalog_correct = FALSE
				continue
			var/expected_requirement = expected_prerequisites[index]
			if(expected_requirement ? (length(upgrade.prerequisites) != 1 || upgrade.prerequisites[1] != "[group_id]:[expected_requirement]") : length(upgrade.prerequisites))
				catalog_correct = FALSE
	var/datum/church_devotion_upgrade/astrata_revival = devotion.selected_path.upgrades["astrata:revival"]
	var/datum/church_devotion_upgrade/astrata_revival_2 = devotion.selected_path.upgrades["astrata:revival_2"]
	var/astrata_descriptions = findtext(astrata_revival.description, "blindness") && findtext(astrata_revival_2.description, "cooldown") && findtext(astrata_revival_2.description, "psycross")
	var/rejected_outsider = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "astrata:revival"), outsider_ui, altar.ui_state(outsider))
	var/rejected_unknown = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "other:revival"), bishop_ui, altar.ui_state(bishop))
	var/rejected_locked = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "astrata:revival_2"), bishop_ui, altar.ui_state(bishop))
	var/astrata_first = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "astrata:revival"), bishop_ui, altar.ui_state(bishop))
	var/rejected_duplicate = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "astrata:revival"), bishop_ui, altar.ui_state(bishop))
	var/astrata_second = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "astrata:revival_2"), bishop_ui, altar.ui_state(bishop))
	var/ravox_still_locked = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:revival_2"), bishop_ui, altar.ui_state(bishop))
	var/list/mid_data = devotion.get_ui_data()
	var/list/mid_upgrades = mid_data["upgrades"]
	var/astrata_visible = FALSE
	var/ravox_visible = FALSE
	for(var/list/entry as anything in mid_upgrades)
		if(entry["id"] == "astrata:revival_2")
			astrata_visible = entry["purchased"]
		if(entry["id"] == "ravox:revival_2")
			ravox_visible = !entry["purchased"] && !entry["unlocked"]
	var/ravox_first = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:revival"), bishop_ui, altar.ui_state(bishop))
	var/ravox_second = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:revival_2"), bishop_ui, altar.ui_state(bishop))
	var/ravox_arms = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:arms"), bishop_ui, altar.ui_state(bishop))
	var/ravox_arms_2 = altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:arms_2"), bishop_ui, altar.ui_state(bishop))
	var/rejected_unaffordable = !altar.ui_act("purchase_devotion_upgrade", list("upgrade" = "ravox:arms_3"), bishop_ui, altar.ui_state(bishop))
	var/final_favor = pool.favor
	GLOB.church_devotion = previous_devotion
	GLOB.church_favor = previous_favor
	qdel(devotion)
	qdel(pool)
	qdel(bishop_ui)
	qdel(outsider_ui)

	TEST_ASSERT(selected && catalog_correct, "The Fragmented catalog did not expose the expected deity trees")
	TEST_ASSERT(descriptions_correct, "A Fragmented UI description did not identify its deity")
	TEST_ASSERT_EQUAL(abyssor_arms_description, "Abyssor's relic weapons are gifted with the divine power of silver.", "The deity name was not substituted in the relic description")
	TEST_ASSERT(astrata_descriptions, "Astrata's revival exceptions were not displayed")
	TEST_ASSERT(rejected_outsider && rejected_unknown && rejected_locked && rejected_duplicate, "An invalid Fragmented purchase succeeded")
	TEST_ASSERT(astrata_first && astrata_second && ravox_still_locked && ravox_first && ravox_second, "Deity prerequisite chains were not independent")
	TEST_ASSERT(astrata_visible && ravox_visible, "The UI did not expose independent deity upgrade states")
	TEST_ASSERT(ravox_arms && ravox_arms_2 && rejected_unaffordable && final_favor == 350, "Fragmented purchases or rejected requests spent the wrong favor")

/datum/unit_test/church_devotion_layout/Run()
	var/datum/church_devotion/undivided = new
	var/datum/church_devotion/fragmented = new
	undivided.select_path("undivided", null)
	fragmented.select_path("fragmented", null)
	var/list/undivided_data = undivided.get_ui_data()
	var/list/fragmented_data = fragmented.get_ui_data()
	var/list/undivided_upgrades = undivided_data["upgrades"]
	var/list/fragmented_upgrades = fragmented_data["upgrades"]
	var/list/first_fragmented = fragmented_upgrades[1]
	var/list/second_fragmented = fragmented_upgrades[2]
	var/list/third_fragmented = fragmented_upgrades[3]
	var/list/entries = list()
	var/all_have_branches = TRUE
	for(var/list/entry as anything in undivided_upgrades + fragmented_upgrades)
		entries[entry["id"]] = entry
		if(!entry["branch"])
			all_have_branches = FALSE
	var/list/shepherd = entries["voice_shepherd"]
	var/list/shepherd_requirements = shepherd["prerequisite_ids"]
	var/list/ravox_revival = entries["ravox:revival_2"]
	var/list/ravox_requirements = ravox_revival["prerequisite_ids"]
	qdel(undivided)
	qdel(fragmented)

	TEST_ASSERT(all_have_branches, "An upgrade was missing its branch heading")
	TEST_ASSERT_EQUAL(shepherd["branch"], "Communication", "The Undivided communication branch was not exposed")
	TEST_ASSERT_EQUAL(shepherd_requirements[1], "voice_heavens", "The Undivided tree did not expose its prerequisite ID")
	TEST_ASSERT_EQUAL(ravox_revival["branch"], "Revival", "The deity's revival branch was not exposed")
	TEST_ASSERT_EQUAL(ravox_requirements[1], "ravox:revival", "The deity tree did not expose its scoped prerequisite ID")
	TEST_ASSERT_EQUAL(first_fragmented["branch"], "Miracles", "Miracles was not the first Fragmented branch")
	TEST_ASSERT_EQUAL(second_fragmented["branch"], "Revival", "Revival was not the second Fragmented branch")
	TEST_ASSERT_EQUAL(third_fragmented["branch"], "Faith", "Faith was not the third Fragmented branch")

/datum/church_devotion/test_voices
	var/list/messages = list()

/datum/church_devotion/test_voices/notify_clergy(message)
	messages += message
	return ..()

/datum/unit_test/church_devotion_voices/Run()
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_favor/previous_favor = GLOB.church_favor
	var/datum/church_election/previous_election = GLOB.church_election
	var/datum/church_devotion/test_voices/devotion = new
	var/datum/church_favor/pool = new
	var/datum/church_election/election = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	GLOB.church_election = election
	pool.add(1800)

	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.set_species(/datum/species/human/northern)
	bishop.mind_initialize()
	bishop.job = "Bishop"
	var/mob/living/carbon/human/thief = allocate(/mob/living/carbon/human)
	thief.set_species(/datum/species/human/northern)
	thief.mind_initialize()
	thief.job = "Watchman"
	ADD_TRAIT(thief, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/thief_ui = new(thief, altar, "ChurchAltar")
	thief_ui.status = UI_INTERACTIVE
	var/obj/item/roguegem/ruby/offering = allocate(/obj/item/roguegem/ruby)
	offering.static_price = TRUE
	offering.sellprice = 100
	var/offering_name = html_encode(offering.name)
	thief.put_in_hands(offering)
	altar.attackby(offering, thief)
	altar.ui_act("remove_offering", list("ref" = REF(offering)), thief_ui, altar.ui_state(thief))
	var/no_early_theft_alert = !length(devotion.messages)
	altar.attackby(offering, thief)
	devotion.select_path("undivided", bishop)
	devotion.purchase("voice_heavens", bishop)
	altar.ui_act("remove_offering", list("ref" = REF(offering)), thief_ui, altar.ui_state(thief))
	var/theft_alert = devotion.messages[1]
	thief.job = "Bishop"
	altar.attackby(offering, thief)
	altar.ui_act("remove_offering", list("ref" = REF(offering)), thief_ui, altar.ui_state(thief))
	var/no_authorized_alert = length(devotion.messages) == 1
	thief.job = "Watchman"

	var/verb_path = /mob/living/carbon/human/proc/voice_of_the_shepherd
	var/no_early_verb = !(verb_path in bishop.verbs)
	devotion.purchase("voice_shepherd", bishop)
	var/bishop_granted = (verb_path in bishop.verbs)
	var/sent = devotion.send_shepherd_message(bishop, "Gather at the altar.")
	var/shepherd_alert = devotion.messages[2]
	var/rejected_outsider = !devotion.send_shepherd_message(thief, "No")
	bishop.stat = DEAD
	var/rejected_dead = !devotion.send_shepherd_message(bishop, "No")
	bishop.stat = CONSCIOUS

	var/mob/living/carbon/human/deceased = allocate(/mob/living/carbon/human)
	deceased.set_species(/datum/species/human/northern)
	deceased.mind_initialize()
	deceased.job = "Keeper"
	deceased.real_name = "Test Keeper"
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_MOB_DEATH, deceased, FALSE)
	var/no_early_death_alert = length(devotion.messages) == 2
	devotion.purchase("voice_dead", bishop)
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_MOB_DEATH, thief, FALSE)
	var/no_outsider_death_alert = length(devotion.messages) == 2
	deceased.death(FALSE, TRUE)
	var/death_alert = devotion.messages[3]
	deceased.death(FALSE, TRUE)
	var/no_repeat_death_alert = length(devotion.messages) == 3
	var/church_roles = is_church_member(deceased) && !is_church_member(thief)

	bishop.job = "Watchman"
	var/mob/living/carbon/human/vicar = allocate(/mob/living/carbon/human)
	vicar.set_species(/datum/species/human/northern)
	vicar.mind_initialize()
	vicar.job = "Acolyte"
	election.appoint_vicar(vicar.mind)
	var/vicar_granted = (verb_path in vicar.verbs)
	var/vicar_sent = devotion.send_shepherd_message(vicar, "Be vigilant.")
	bishop.job = "Bishop"
	var/vicar_rejected_after_return = !devotion.send_shepherd_message(vicar, "No")
	election.update_state()
	var/vicar_removed = !(verb_path in vicar.verbs)

	GLOB.church_devotion = previous_devotion
	GLOB.church_favor = previous_favor
	GLOB.church_election = previous_election
	qdel(devotion)
	qdel(pool)
	qdel(election)
	qdel(thief_ui)

	TEST_ASSERT(no_early_theft_alert && no_authorized_alert, "The altar alerted clergy before purchase or for authorized retrieval")
	TEST_ASSERT_EQUAL(theft_alert, "An ethereal voice rings through your head: [offering_name] has been stolen from the altar.", "The altar theft message was incorrect")
	TEST_ASSERT(no_early_verb && bishop_granted && sent && rejected_outsider && rejected_dead, "Shepherd authority or verb granting was incorrect")
	TEST_ASSERT_EQUAL(shepherd_alert, "The voice of the shepherd echos through your mind: Gather at the altar.", "The shepherd message was incorrect")
	TEST_ASSERT(no_early_death_alert && no_outsider_death_alert && no_repeat_death_alert && church_roles, "A non-church death, repeated death, or death before purchase triggered an alert")
	TEST_ASSERT_EQUAL(death_alert, "You can feel the life force of Test Keeper fade away...", "The church death message was incorrect")
	TEST_ASSERT(vicar_granted && vicar_sent && vicar_rejected_after_return && vicar_removed, "The Vicar's shepherd authority was not granted or revoked")

/datum/unit_test/church_shepherd_succession/Run()
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_favor/previous_favor = GLOB.church_favor
	var/datum/church_election/previous_election = GLOB.church_election
	var/datum/church_devotion/test_voices/devotion = new
	var/datum/church_favor/pool = new
	var/datum/church_election/election = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	GLOB.church_election = election
	pool.add(800)
	var/mob/living/carbon/human/vicar = allocate(/mob/living/carbon/human)
	vicar.set_species(/datum/species/human/northern)
	vicar.mind_initialize()
	vicar.job = "Templar"
	election.appoint_vicar(vicar.mind)
	var/verb_path = /mob/living/carbon/human/proc/voice_of_the_shepherd
	var/no_early_verb = !(verb_path in vicar.verbs)
	devotion.select_path("undivided", vicar)
	devotion.purchase("voice_heavens", vicar)
	devotion.purchase("voice_shepherd", vicar)
	var/granted_on_purchase = (verb_path in vicar.verbs) && (verb_path in election.granted_verbs)
	var/sent = devotion.send_shepherd_message(vicar, "<b>Attention</b>")
	var/escaped_message = devotion.messages[1]
	var/rejected_empty = !devotion.send_shepherd_message(vicar, "   ")
	election.remove_vicar()
	var/removed = !(verb_path in vicar.verbs)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	bishop.set_species(/datum/species/human/northern)
	bishop.mind_initialize()
	bishop.job = "Bishop"
	devotion.grant_shepherd_verb(bishop)
	var/late_bishop_granted = (verb_path in bishop.verbs)

	GLOB.church_devotion = previous_devotion
	GLOB.church_favor = previous_favor
	GLOB.church_election = previous_election
	qdel(devotion)
	qdel(pool)
	qdel(election)
	TEST_ASSERT(no_early_verb && granted_on_purchase && removed && late_bishop_granted, "The shepherd verb was not granted or revoked on succession")
	TEST_ASSERT(sent && rejected_empty, "A valid shepherd message was rejected or an empty message accepted")
	TEST_ASSERT_EQUAL(escaped_message, "The voice of the shepherd echos through your mind: &lt;b&gt;Attention&lt;/b&gt;", "The shepherd message was not sanitized")

/datum/church_requisition_category/test_supplies
	id = "test_supplies"
	name = "Test Supplies"
	required_upgrade = "concord"
	locked_message = "Unlock test supplies."
	order = 3

/datum/church_requisition/test_supplies
	id = "test_supply"
	name = "Test Supply"
	category = "test_supplies"
	cost = 7
	required_upgrade = "armaments"
	item_type = /obj/item/rogueweapon/surgery/scalpel

/datum/unit_test/church_requisitions/Run()
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_favor/previous_favor = GLOB.church_favor
	var/list/previous_areas = GLOB.sortedAreas
	var/area/previous_import = GLOB.areas_by_type[/area/rogue/indoors/town/church/import]
	var/datum/church_devotion/devotion = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	GLOB.sortedAreas = list()
	pool.add(3000)
	var/obj/structure/roguemachine/churchvendor/vendor = allocate(/obj/structure/roguemachine/churchvendor)
	var/mob/living/carbon/human/member = allocate(/mob/living/carbon/human)
	member.set_species(/datum/species/human/northern)
	member.mind_initialize()
	member.job = "Keeper"
	ADD_TRAIT(member, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/ui = new(member, vendor, "ChurchVendor")
	ui.status = UI_INTERACTIVE
	var/list/locked_data = vendor.ui_data(member)
	var/rejected_locked = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member))
	devotion.select_path("undivided", member)
	devotion.purchase("requisitions", member)
	var/after_unlock = pool.favor
	var/no_delivery_area = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member)) && pool.favor == after_unlock

	var/turf/delivery_floor = run_loc_floor_top_right
	var/area/original_area = get_area(delivery_floor)
	var/area/rogue/indoors/town/church/import/import_area = new
	import_area.contents += delivery_floor
	GLOB.sortedAreas += import_area
	var/list/open_data = vendor.ui_data(member)
	var/test_category_locked = FALSE
	var/armory_locked_in_ui = FALSE
	for(var/list/category as anything in open_data["categories"])
		if(category["id"] == "armory")
			armory_locked_in_ui = !category["unlocked"]
		if(category["id"] == "test_supplies")
			test_category_locked = !category["unlocked"]
	var/test_item_found = FALSE
	var/general_requirement_correct = FALSE
	var/ring_requirement_correct = FALSE
	for(var/list/item as anything in open_data["items"])
		if(item["id"] == "test_supply")
			test_item_found = item["category"] == "test_supplies" && !item["unlocked"]
		if(item["id"] == "surgery_bag")
			general_requirement_correct = item["requirement"] == "Divine Requisitions"
		if(item["id"] == "communion_ring")
			ring_requirement_correct = item["requirement"] == "The Divine Concord"
	var/ring_locked = !vendor.ui_act("purchase", list("id" = "communion_ring"), ui, vendor.ui_state(member))
	var/armor_locked = !vendor.ui_act("purchase", list("id" = "gambeson"), ui, vendor.ui_state(member))
	var/test_category_rejected = !vendor.ui_act("purchase", list("id" = "test_supply"), ui, vendor.ui_state(member))
	var/unknown_rejected = !vendor.ui_act("purchase", list("id" = "invalid"), ui, vendor.ui_state(member))
	member.job = "Watchman"
	var/outsider_rejected = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member))
	member.job = "Keeper"
	ui.status = UI_UPDATE
	var/noninteractive_rejected = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member))
	ui.status = UI_INTERACTIVE
	member.forceMove(run_loc_floor_top_right)
	var/remote_rejected = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member))
	member.forceMove(get_turf(vendor))
	var/surgery_ordered = vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member))
	sleep(1)
	var/obj/item/storage/belt/rogue/surgery_bag/full/bag = locate() in delivery_floor
	var/bag_full = bag && (locate(/obj/item/rogueweapon/surgery/scalpel) in bag.contents)
	var/correct_surgery_cost = pool.favor == after_unlock - 20
	devotion.purchase("concord", member)
	var/list/concord_data = vendor.ui_data(member)
	var/test_category_unlocked = FALSE
	var/test_requirement_correct = FALSE
	for(var/list/category as anything in concord_data["categories"])
		if(category["id"] == "test_supplies")
			test_category_unlocked = category["unlocked"]
	for(var/list/item as anything in concord_data["items"])
		if(item["id"] == "test_supply")
			test_requirement_correct = item["requirement"] == "Divine Armaments" && !item["unlocked"]
	var/test_upgrade_rejected = !vendor.ui_act("purchase", list("id" = "test_supply"), ui, vendor.ui_state(member))
	var/ring_ordered = vendor.ui_act("purchase", list("id" = "communion_ring"), ui, vendor.ui_state(member))
	var/obj/item/scomstone/church/ring = locate() in delivery_floor
	var/correct_ring_cost = pool.favor == after_unlock - 20 - 500 - 30
	devotion.purchase("armaments", member)
	var/list/armory_data = vendor.ui_data(member)
	var/armory_unlocked_in_ui = FALSE
	for(var/list/category as anything in armory_data["categories"])
		if(category["id"] == "armory")
			armory_unlocked_in_ui = category["unlocked"]
	var/gambeson_ordered = vendor.ui_act("purchase", list("id" = "gambeson"), ui, vendor.ui_state(member))
	var/hauberk_ordered = vendor.ui_act("purchase", list("id" = "hauberk"), ui, vendor.ui_state(member))
	var/gambeson_delivered = (locate(/obj/item/clothing/suit/roguetown/armor/gambeson) in delivery_floor)
	var/hauberk_delivered = (locate(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk) in delivery_floor)
	var/correct_armor_cost = pool.favor == after_unlock - 20 - 500 - 30 - 1000 - 40 - 50
	var/test_ordered = vendor.ui_act("purchase", list("id" = "test_supply"), ui, vendor.ui_state(member))
	var/test_delivered = locate(/obj/item/rogueweapon/surgery/scalpel) in delivery_floor
	var/test_cost_correct = pool.favor == after_unlock - 20 - 500 - 30 - 1000 - 40 - 50 - 7
	pool.favor = 19
	var/insufficient_rejected = !vendor.ui_act("purchase", list("id" = "surgery_bag"), ui, vendor.ui_state(member)) && pool.favor == 19

	original_area.contents += delivery_floor
	GLOB.sortedAreas = previous_areas
	qdel(import_area)
	GLOB.areas_by_type[/area/rogue/indoors/town/church/import] = previous_import
	GLOB.church_devotion = previous_devotion
	GLOB.church_favor = previous_favor
	qdel(devotion)
	qdel(pool)
	qdel(ui)

	TEST_ASSERT(!locked_data["unlocked"] && rejected_locked && no_delivery_area, "The locked vendor or missing delivery area accepted an order")
	TEST_ASSERT(open_data["unlocked"] && armory_locked_in_ui && armory_unlocked_in_ui, "The vendor did not expose its unlock states")
	TEST_ASSERT(ring_locked && armor_locked && unknown_rejected && outsider_rejected && noninteractive_rejected && remote_rejected && insufficient_rejected, "An invalid requisition was accepted")
	TEST_ASSERT(surgery_ordered && bag_full && correct_surgery_cost, "The full surgery bag was not delivered for 20 favor")
	TEST_ASSERT(ring_ordered && ring && correct_ring_cost, "The ring was not delivered for 30 favor")
	TEST_ASSERT(gambeson_ordered && hauberk_ordered && gambeson_delivered && hauberk_delivered && correct_armor_cost, "The armory items were not delivered for their correct costs")
	TEST_ASSERT(general_requirement_correct && ring_requirement_correct && test_requirement_correct, "The catalog did not expose the correct upgrade names")
	TEST_ASSERT(test_category_locked && test_category_unlocked && test_item_found && test_category_rejected && test_upgrade_rejected && test_ordered && test_delivered && test_cost_correct, "A new catalog category and item did not respect their independent upgrade requirements")

/obj/item/scomstone/church/test_listener
	var/last_message

/obj/item/scomstone/church/test_listener/say(message, bubble_type, list/spans = list(), sanitize = TRUE, datum/language/language = null, ignore_spam = FALSE, forced = null)
	last_message = message

/obj/item/scomstone/test_listener
	var/last_message

/obj/item/scomstone/test_listener/repeat_message(message, atom/source, tcolor, message_language)
	last_message = message

/datum/unit_test/church_communion_rings/Run()
	var/mob/living/carbon/human/wearer = allocate(/mob/living/carbon/human)
	var/obj/item/scomstone/church/test_listener/sender = allocate(/obj/item/scomstone/church/test_listener, wearer)
	var/obj/item/scomstone/church/test_listener/recipient = allocate(/obj/item/scomstone/church/test_listener, wearer)
	var/obj/item/scomstone/test_listener/public_ring = allocate(/obj/item/scomstone/test_listener, wearer)
	var/usable_when_worn = wearer.canUseTopic(sender, BE_CLOSE)
	sender.transmit_church_message("Church only", null)
	var/church_received = recipient.last_message == span_honeyyellow("Church only")
	var/public_not_received = !public_ring.last_message
	recipient.last_message = null
	recipient.repeat_message("Public", public_ring)
	var/public_not_heard = !recipient.last_message
	recipient.speaking = FALSE
	sender.transmit_church_message("Muted", null)
	var/mute_works = !recipient.last_message
	TEST_ASSERT(church_received && public_not_received && public_not_heard && mute_works && usable_when_worn, "Rings of Communion did not use an accessible, isolated church channel")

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

	var/obj/item/roguegem/green/other_gem = allocate(/obj/item/roguegem/green)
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

/datum/unit_test/church_offering_duplicates/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.job = "Bishop"
	var/obj/item/roguegem/ruby/first = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/expensive = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/third = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/ruby/fourth = allocate(/obj/item/roguegem/ruby)
	var/obj/item/roguegem/green/different = allocate(/obj/item/roguegem/green)
	first.static_price = TRUE
	expensive.static_price = TRUE
	third.static_price = TRUE
	fourth.static_price = TRUE
	different.static_price = TRUE
	first.sellprice = 100
	expensive.sellprice = 200
	third.sellprice = 100
	fourth.sellprice = 100
	different.sellprice = 100
	var/starting_favor = GLOB.church_favor.favor
	TEST_ASSERT(user.put_in_hands(first), "Could not hold the first offering")
	altar.attackby(first, user)
	altar.last_favor_update = world.time - 1 MINUTES
	TEST_ASSERT(user.put_in_hands(expensive), "Could not hold the expensive duplicate")
	altar.attackby(expensive, user)
	var/after_second = GLOB.church_favor.favor - starting_favor
	altar.last_favor_update = world.time - 1 MINUTES
	TEST_ASSERT(user.put_in_hands(third), "Could not hold the third duplicate")
	altar.attackby(third, user)
	var/after_third = GLOB.church_favor.favor - starting_favor
	altar.last_favor_update = world.time - 1 MINUTES
	TEST_ASSERT(user.put_in_hands(fourth), "Could not hold the fourth duplicate")
	altar.attackby(fourth, user)
	var/after_fourth = GLOB.church_favor.favor - starting_favor
	altar.last_favor_update = world.time - 1 MINUTES
	TEST_ASSERT(user.put_in_hands(different), "Could not hold a different offering")
	altar.attackby(different, user)
	var/after_different = GLOB.church_favor.favor - starting_favor
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	var/list/first_entry = offerings[1]
	var/list/second_entry = offerings[2]
	var/list/third_entry = offerings[3]
	var/list/fourth_entry = offerings[4]
	var/list/fifth_entry = offerings[5]
	altar.last_favor_update = world.time - 1 MINUTES
	expensive.forceMove(run_loc_floor_bottom_left)
	var/after_removal = GLOB.church_favor.favor - starting_favor
	var/list/after_data = altar.ui_data(user)
	GLOB.church_favor.favor = starting_favor

	TEST_ASSERT_EQUAL(after_second, 1, "Adding a duplicate did not settle the earlier full rate")
	TEST_ASSERT_EQUAL(after_third, 3.5, "The more valuable duplicate did not receive the full rate")
	TEST_ASSERT_EQUAL(after_fourth, 6.25, "The third duplicate did not generate one quarter of its rate")
	TEST_ASSERT_EQUAL(after_different, 9.125, "The fourth duplicate did not generate one eighth of its rate")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 3.875, "The different item did not generate its full rate")
	TEST_ASSERT_EQUAL(first_entry["ref"], REF(expensive), "The offering list was not sorted by value")
	TEST_ASSERT_EQUAL(first_entry["favor_per_minute"], 2, "The most valuable duplicate did not get the full rate")
	TEST_ASSERT_EQUAL(second_entry["ref"], REF(first), "Equal-value offerings did not retain their order")
	TEST_ASSERT_EQUAL(second_entry["favor_per_minute"], 0.5, "The second duplicate did not get half its rate")
	TEST_ASSERT_EQUAL(third_entry["ref"], REF(third), "The third duplicate was not in value order")
	TEST_ASSERT_EQUAL(third_entry["favor_per_minute"], 0.25, "The third duplicate did not get one quarter of its rate")
	TEST_ASSERT_EQUAL(fourth_entry["ref"], REF(fourth), "The fourth duplicate was not in value order")
	TEST_ASSERT_EQUAL(fourth_entry["favor_per_minute"], 0.125, "The fourth duplicate did not get one eighth of its rate")
	TEST_ASSERT_EQUAL(fifth_entry["ref"], REF(different), "The different item was not in value order")
	TEST_ASSERT_EQUAL(fifth_entry["favor_per_minute"], 1, "A different item was treated as a duplicate")
	TEST_ASSERT_EQUAL(after_removal, 13, "Removing a duplicate did not settle the previous rate")
	TEST_ASSERT_EQUAL(after_data["favor_per_minute"], 2.75, "Remaining duplicates were not promoted after removal")

/datum/unit_test/church_offering_visuals/Run()
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	user.set_species(/datum/species/human/northern)
	user.mind_initialize()
	user.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/obj/item/rogueweapon/sword/decorated/weapon = allocate(/obj/item/rogueweapon/sword/decorated)
	weapon.static_price = TRUE
	weapon.sellprice = 1000
	TEST_ASSERT(user.put_in_hands(weapon), "Could not hold the weapon offering")
	altar.attackby(weapon, user)
	TEST_ASSERT_EQUAL(weapon.loc, altar, "The altar rejected the weapon offering")
	TEST_ASSERT(!length(altar.managed_overlays), "The weapon appeared on the altar")
	var/list/data = altar.ui_data(user)
	var/list/offerings = data["offerings"]
	TEST_ASSERT_EQUAL(length(offerings), 1, "The weapon was omitted from the offering list")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 10, "The weapon did not generate favor")
	var/list/gems = list()
	var/list/gem_values = list(100, 400, 300, 200)
	for(var/gem_type in list(/obj/item/roguegem/ruby, /obj/item/roguegem/green, /obj/item/roguegem/blue, /obj/item/roguegem/yellow))
		var/obj/item/roguegem/gem = allocate(gem_type)
		gem.static_price = TRUE
		gem.sellprice = gem_values[length(gems) + 1]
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
	data = altar.ui_data(user)
	offerings = data["offerings"]
	var/list/most_expensive_entry = offerings[1]
	TEST_ASSERT_EQUAL(most_expensive_entry["ref"], REF(weapon), "The most valuable weapon was not first in the UI")
	for(var/slot in 1 to 3)
		var/mutable_appearance/preview = altar.managed_overlays[slot]
		var/obj/item/expected = gems[slot + 1]
		var/icon/displayed_icon = icon(preview.icon)
		var/icon/expected_icon = icon(altar.offering_sprites[expected])
		for(var/x in 1 to expected_icon.Width())
			for(var/y in 1 to expected_icon.Height())
				TEST_ASSERT_EQUAL(displayed_icon.GetPixel(x, y), expected_icon.GetPixel(x, y), "The highest-value non-weapons were not displayed in order")
	var/obj/item/most_expensive_gem = gems[2]
	most_expensive_gem.forceMove(run_loc_floor_bottom_left)
	TEST_ASSERT_EQUAL(length(altar.managed_overlays), 3, "A removed offering was not replaced in the display")
	var/mutable_appearance/last_preview = altar.managed_overlays[3]
	var/obj/item/first = gems[1]
	var/icon/displayed_icon = icon(last_preview.icon)
	var/icon/expected_icon = icon(altar.offering_sprites[first])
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
	TEST_ASSERT_EQUAL(after_hungry_bite, 1, "A hungry eater did not generate 1 divine favor")
	TEST_ASSERT_EQUAL(after_shared_bite, 1, "A shared or reblessed food generated favor more than once")
	TEST_ASSERT_EQUAL(after_no_hunger, 1, "An eater who cannot get hungry generated divine favor")
	TEST_ASSERT_EQUAL(after_caster_bite, 2, "A hungry caster did not generate favor from a different blessed food")
	TEST_ASSERT(!empty_bite, "Empty food was consumed")
	TEST_ASSERT_EQUAL(after_empty_bite, 2, "Empty food generated divine favor")

/datum/unit_test/church_burial_favor/Run()
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/datum/church_favor/pool = new
	GLOB.church_favor = pool
	var/obj/structure/closet/dirthole/hole = allocate(/obj/structure/closet/dirthole/closed)
	var/obj/structure/closet/crate/coffin/coffin = allocate(/obj/structure/closet/crate/coffin)
	coffin.forceMove(hole)
	var/mob/living/carbon/human/corpse = allocate(/mob/living/carbon/human)
	corpse.mind_initialize()
	corpse.mind.key = "burialtest"
	corpse.stat = DEAD
	ADD_TRAIT(corpse, TRAIT_DNR, TRAIT_GENERIC)
	corpse.forceMove(coffin)
	var/mob/living/carbon/human/ordinary = allocate(/mob/living/carbon/human)
	ordinary.mind_initialize()
	ordinary.mind.key = "ordinarytest"
	ordinary.stat = DEAD
	var/obj/structure/closet/burial_shroud/shroud = allocate(/obj/structure/closet/burial_shroud)
	shroud.forceMove(hole)
	ordinary.forceMove(shroud)
	var/mob/living/carbon/human/npc = allocate(/mob/living/carbon/human)
	npc.stat = DEAD
	ADD_TRAIT(npc, TRAIT_DNR, TRAIT_GENERIC)
	npc.forceMove(hole)
	var/mob/living/carbon/human/user = allocate(/mob/living/carbon/human)
	var/obj/structure/gravemarker/marker = allocate(/obj/structure/gravemarker)
	marker.forceMove(get_turf(hole))
	hole.stage = 3
	marker.OnCrafted(SOUTH, user)
	var/open_favor = pool.favor
	hole.stage = 4
	marker.OnCrafted(SOUTH, user)
	var/first_favor = pool.favor
	marker.OnCrafted(SOUTH, user)
	var/repeated_favor = pool.favor
	var/mob/dead/observer/ghost = allocate(/mob/dead/observer)
	ghost.mind = ordinary.mind
	ghost.can_reenter_corpse = FALSE
	marker.OnCrafted(SOUTH, user)
	var/ghost_favor = pool.favor
	var/repeated_award = marker.award_burial_favor(hole)
	var/mob/living/carbon/human/another = allocate(/mob/living/carbon/human)
	another.mind_initialize()
	another.mind.key = "anotherburialtest"
	another.stat = DEAD
	ADD_TRAIT(another, TRAIT_DNR, TRAIT_GENERIC)
	another.forceMove(coffin)
	var/new_award = marker.award_burial_favor(hole)
	ghost.mind = null
	GLOB.church_favor = old_pool
	qdel(pool)
	TEST_ASSERT_EQUAL(open_favor, 0, "An uncovered grave generated favor")
	TEST_ASSERT_EQUAL(first_favor, 50, "A DNR player in a coffin did not generate 50 favor, or an ineligible corpse did")
	TEST_ASSERT_EQUAL(repeated_favor, 50, "A repeated burial generated favor")
	TEST_ASSERT_EQUAL(ghost_favor, 100, "A player who opted to stay dead did not generate favor")
	TEST_ASSERT(!repeated_award && new_award, "Burial feedback did not track newly awarded favor")

/datum/unit_test/church_heartbeast_favor/Run()
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/datum/church_favor/pool = new
	GLOB.church_favor = pool
	var/datum/chimeric_tech_node/first = SSchimeric_tech.all_tech_nodes["DIVINE_FAVOR_TIER1"]
	var/datum/chimeric_tech_node/second = SSchimeric_tech.all_tech_nodes["DIVINE_FAVOR_TIER2"]
	var/datum/chimeric_tech_node/third = SSchimeric_tech.all_tech_nodes["DIVINE_FAVOR_TIER3"]
	var/list/old_status = list(first.unlocked, second.unlocked, third.unlocked)
	var/list/old_choices = SSchimeric_tech.cached_choices
	var/list/old_choice_paths = SSchimeric_tech.cached_choices_paths
	first.unlocked = FALSE
	second.unlocked = FALSE
	third.unlocked = FALSE
	var/obj/structure/roguemachine/chimeric_heart_beast/beast = allocate(/obj/structure/roguemachine/chimeric_heart_beast)
	var/datum/component/chimeric_heart_beast/component = beast.GetComponent(/datum/component/chimeric_heart_beast)
	component.tech_points = 100
	component.language_tier = 3
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	altar.total_offering_value = 100
	altar.total_favor_per_minute = 1
	altar.last_favor_update = world.time - 1 MINUTES
	SSchimeric_tech.unlock_node("DIVINE_FAVOR_TIER2", component)
	var/rejected_without_prerequisite = !second.unlocked
	SSchimeric_tech.unlock_node("DIVINE_FAVOR_TIER1", component)
	var/old_rate_favor = pool.favor
	var/tier_one = pool.generation_multiplier()
	altar.last_favor_update = world.time - 1 MINUTES
	SSchimeric_tech.unlock_node("DIVINE_FAVOR_TIER2", component)
	var/tier_one_favor = pool.favor - old_rate_favor
	var/tier_two = pool.generation_multiplier()
	var/remaining_points = component.tech_points
	var/list/data = altar.ui_data(null)
	SSchimeric_tech.admin_force_unlock("DIVINE_FAVOR_TIER3", TRUE)
	var/tier_three = pool.generation_multiplier()
	var/before_earn = pool.favor
	pool.earn(10)
	pool.add(10)
	var/earned_and_refunded = pool.favor - before_earn
	altar.total_offering_value = 0
	first.unlocked = old_status[1]
	second.unlocked = old_status[2]
	third.unlocked = old_status[3]
	SSchimeric_tech.cached_choices = old_choices
	SSchimeric_tech.cached_choices_paths = old_choice_paths
	GLOB.church_favor = old_pool
	qdel(pool)
	TEST_ASSERT(rejected_without_prerequisite && remaining_points == 50, "Heartbeast research did not enforce its prerequisite or costs")
	TEST_ASSERT(abs(old_rate_favor - 1) < 0.0001 && abs(tier_one_favor - 1.2) < 0.0001, "Unlocking retroactively changed accrued altar favor")
	TEST_ASSERT(tier_one == 1.2 && tier_two == 1.5 && tier_three == 2, "Heartbeast tiers did not use the highest multiplier")
	TEST_ASSERT_EQUAL(data["favor_per_minute"], 1.5, "The altar did not display the boosted rate")
	TEST_ASSERT_EQUAL(earned_and_refunded, 30, "Generated favor or unboosted credits were incorrect")

/mob/living/carbon/human/church_sanctuary_listener
	var/mock_deaf = FALSE
	var/announcement_sounds = 0
	var/announcement_sound_file

/mob/living/carbon/human/church_sanctuary_listener/can_hear()
	return !mock_deaf

/mob/living/carbon/human/church_sanctuary_listener/playsound_local(atom/turf_source, soundin, vol as num, vary, frequency, falloff, channel, pressure_affected = TRUE, sound/S, repeat, muffled)
	var/sound/played_sound = soundin
	announcement_sounds++
	announcement_sound_file = played_sound.file

/datum/unit_test/church_sanctuary/Run()
	var/datum/church_devotion/old_devotion = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/area/old_church_area = GLOB.areas_by_type[/area/rogue/indoors/town/church/chapel]
	var/datum/church_devotion/devotion = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = devotion
	GLOB.church_favor = pool
	pool.add(1800)
	var/turf/inside = run_loc_floor_top_right
	var/turf/outside = run_loc_floor_bottom_left
	var/area/original_area = get_area(inside)
	var/area/rogue/indoors/town/church/chapel/church_area = new
	church_area.contents += inside
	var/mob/living/carbon/human/templar = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/keeper = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/visitor = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/inside_visitor = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/church_sanctuary_listener/deaf_listener = allocate(/mob/living/carbon/human/church_sanctuary_listener)
	var/mob/living/carbon/human/church_sanctuary_listener/hearing_listener = allocate(/mob/living/carbon/human/church_sanctuary_listener)
	templar.job = "Templar"
	keeper.job = "Keeper"
	visitor.job = "Watchman"
	inside_visitor.job = "Watchman"
	templar.forceMove(inside)
	keeper.forceMove(inside)
	inside_visitor.forceMove(inside)
	var/base_con = templar.STACON
	var/base_will = templar.STAWIL
	var/base_fortune = templar.STALUC
	var/keeper_con = keeper.STACON
	var/keeper_will = keeper.STAWIL
	var/keeper_fortune = keeper.STALUC
	devotion.select_path("undivided", templar)
	var/early_sanctuary_rejected = !devotion.purchase("sanctuary", templar)
	var/first_bought = devotion.purchase("sacred_grounds_1", templar)
	var/first_correct = templar.STACON == base_con + 1 && templar.STAWIL == base_will + 1 && templar.STALUC == base_fortune && keeper.STACON == keeper_con
	templar.forceMove(outside)
	var/exit_correct = templar.STACON == base_con && templar.STAWIL == base_will
	templar.forceMove(inside)
	var/reentry_correct = templar.STACON == base_con + 1 && templar.STAWIL == base_will + 1
	var/second_bought = devotion.purchase("sacred_grounds_2", templar)
	var/second_correct = templar.STACON == base_con + 1 && templar.STAWIL == base_will + 1 && templar.STALUC == base_fortune + 1 && keeper.STACON == keeper_con + 1 && keeper.STAWIL == keeper_will + 1 && keeper.STALUC == keeper_fortune + 1
	keeper.job = "Watchman"
	devotion.process()
	var/role_loss_correct = keeper.STACON == keeper_con && keeper.STAWIL == keeper_will && keeper.STALUC == keeper_fortune
	keeper.job = "Keeper"
	devotion.process()
	var/role_gain_correct = keeper.STACON == keeper_con + 1 && keeper.STALUC == keeper_fortune + 1
	ADD_TRAIT(visitor, TRAIT_PACIFISM, TRAIT_GENERIC)
	deaf_listener.mock_deaf = TRUE
	GLOB.player_list.Insert(1, deaf_listener, hearing_listener)
	var/activated = devotion.purchase("sanctuary", templar)
	GLOB.player_list -= deaf_listener
	GLOB.player_list -= hearing_listener
	var/announcement_correct = deaf_listener.announcement_sounds == 1 && hearing_listener.announcement_sounds == 1 && hearing_listener.announcement_sound_file == 'sound/misc/bell.ogg'
	var/correct_duration = devotion.sanctuary_until == world.time + 10 MINUTES
	var/inside_correct = HAS_TRAIT_FROM(inside_visitor, TRAIT_PACIFISM, "church_sanctuary") && !HAS_TRAIT(keeper, TRAIT_PACIFISM)
	var/outside_correct = !HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, "church_sanctuary")
	var/obj/structure/closet/container = allocate(/obj/structure/closet)
	visitor.forceMove(container)
	container.forceMove(inside)
	var/nested_entry_correct = HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, "church_sanctuary")
	container.forceMove(outside)
	var/nested_exit_correct = !HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, "church_sanctuary") && HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, TRAIT_GENERIC)
	visitor.forceMove(inside)
	var/direct_entry_correct = HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, "church_sanctuary")
	inside_visitor.job = "Acolyte"
	devotion.process()
	var/role_immunity_correct = !HAS_TRAIT_FROM(inside_visitor, TRAIT_PACIFISM, "church_sanctuary") && inside_visitor.has_status_effect(/datum/status_effect/buff/sacred_grounds)
	inside_visitor.job = "Watchman"
	devotion.process()
	var/role_pacification_correct = HAS_TRAIT_FROM(inside_visitor, TRAIT_PACIFISM, "church_sanctuary") && !inside_visitor.has_status_effect(/datum/status_effect/buff/sacred_grounds)
	devotion.sanctuary_until = world.time
	devotion.process()
	var/expiry_correct = !HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, "church_sanctuary") && !HAS_TRAIT_FROM(inside_visitor, TRAIT_PACIFISM, "church_sanctuary") && HAS_TRAIT_FROM(visitor, TRAIT_PACIFISM, TRAIT_GENERIC) && templar.STALUC == base_fortune + 1
	var/repeated_rejected = !devotion.purchase("sanctuary", templar) && pool.favor == 0
	qdel(devotion)
	var/cleanup_correct = templar.STACON == base_con && templar.STAWIL == base_will && templar.STALUC == base_fortune && keeper.STACON == keeper_con
	original_area.contents += inside
	qdel(church_area)
	GLOB.areas_by_type[/area/rogue/indoors/town/church/chapel] = old_church_area
	GLOB.church_devotion = old_devotion
	GLOB.church_favor = old_pool
	qdel(pool)
	TEST_ASSERT(early_sanctuary_rejected && first_bought && second_bought && activated && repeated_rejected, "Sanctuary purchases did not enforce the prerequisite chain and one-time use")
	TEST_ASSERT(first_correct && exit_correct && reentry_correct && second_correct, "Sacred Grounds stats were incorrect on purchase, entry, exit, or upgrade")
	TEST_ASSERT(role_loss_correct && role_gain_correct && cleanup_correct, "Sacred Grounds did not follow role changes or clean up its buffs")
	TEST_ASSERT(announcement_correct, "Sanctuary did not send a bell announcement to all listeners")
	TEST_ASSERT(role_immunity_correct && role_pacification_correct, "Sanctuary did not update pacification when a role changed")
	TEST_ASSERT(correct_duration && inside_correct && outside_correct && nested_entry_correct && nested_exit_correct && direct_entry_correct && expiry_correct, "Sanctuary pacification did not follow its area, duration, or independent trait sources")

/datum/unit_test/church_raise_sun/Run()
	var/datum/church_devotion/old_devotion = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/old_tod = GLOB.tod
	var/old_override = GLOB.todoverride
	var/old_offset = SSticker.gametime_offset
	var/old_days = GLOB.dayspassed
	var/old_nightshift = SSnightshift.current_tod
	var/datum/church_devotion/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	GLOB.dayspassed = 0
	pool.add(1800)
	var/mob/living/carbon/human/bishop = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/church_sanctuary_listener/listener = allocate(/mob/living/carbon/human/church_sanctuary_listener)
	listener.mock_deaf = TRUE
	GLOB.player_list += listener
	church.select_path("undivided", bishop)
	var/early_rejected = !church.purchase("let_there_be_light", bishop)
	church.purchase("sunlight_1", bishop)
	church.purchase("sunlight_2", bishop)
	GLOB.tod = "day"
	var/day_rejected = !church.purchase("let_there_be_light", bishop)
	GLOB.tod = "dawn"
	var/dawn_rejected = !church.purchase("let_there_be_light", bishop)
	GLOB.tod = "dusk"
	var/dusk_rejected = !church.purchase("let_there_be_light", bishop)
	var/rejected_without_charge = pool.favor == 1000 && !church.has_undivided_upgrade("let_there_be_light")
	var/elapsed = (world.time - SSticker.round_start_time) * SSticker.station_time_rate_multiplier
	SSticker.gametime_offset = ((12 HOURS - elapsed) % (24 HOURS) + 24 HOURS) % (24 HOURS)
	GLOB.todoverride = "night"
	GLOB.tod = "night"
	var/activated = church.purchase("let_there_be_light", bishop)
	var/forced_night_ended = !GLOB.todoverride && GLOB.tod == "dawn" && station_time() == SSnightshift.nightshift_dawn_start + 1
	var/daylight_updated = SSnightshift.current_tod == "dawn" && istype(SSoutdoor_effects.current_step_datum, /datum/time_of_day/dawn)
	var/announced = listener.announcement_sounds == 1 && listener.announcement_sound_file == 'sound/misc/bell.ogg'
	var/repeat_rejected = !church.purchase("let_there_be_light", bishop) && pool.favor == 0
	settod()
	var/dawn_persists = GLOB.tod == "dawn"
	SSticker.gametime_offset += SSnightshift.nightshift_day_start + 1 - station_time()
	settod()
	var/cycle_resumes = GLOB.tod == "day"
	qdel(church)
	church = new
	GLOB.church_devotion = church
	pool.add(1800)
	church.select_path("undivided", bishop)
	church.purchase("sunlight_1", bishop)
	church.purchase("sunlight_2", bishop)
	elapsed = (world.time - SSticker.round_start_time) * SSticker.station_time_rate_multiplier
	SSticker.gametime_offset = ((20 HOURS - elapsed) % (24 HOURS) + 24 HOURS) % (24 HOURS)
	GLOB.todoverride = null
	GLOB.tod = "night"
	var/before_dawn_days = GLOB.dayspassed
	var/ordinary_activated = church.purchase("let_there_be_light", bishop)
	var/ordinary_sunrise = ordinary_activated && GLOB.tod == "dawn" && !GLOB.todoverride && station_time() == SSnightshift.nightshift_dawn_start + 1
	var/dawn_count_correct = GLOB.dayspassed == before_dawn_days + (SSticker.current_state == GAME_STATE_PLAYING ? 1 : 0)
	var/ordinary_announced = listener.announcement_sounds == 2
	GLOB.player_list -= listener
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_devotion
	GLOB.church_favor = old_pool
	GLOB.tod = old_tod
	GLOB.todoverride = old_override
	GLOB.dayspassed = old_days
	SSticker.gametime_offset = old_offset
	SSnightshift.current_tod = old_nightshift
	SSoutdoor_effects.get_time_of_day()
	TEST_ASSERT(early_rejected && day_rejected && dawn_rejected && dusk_rejected && rejected_without_charge, "Sunrise was purchasable without its prerequisites or outside nighttime")
	TEST_ASSERT(activated && forced_night_ended && daylight_updated && dawn_persists && cycle_resumes && repeat_rejected, "Sunrise did not end forced night, advance to dawn, or resume the normal cycle")
	TEST_ASSERT(ordinary_sunrise && dawn_count_correct, "Sunrise did not advance an ordinary night to dawn")
	TEST_ASSERT(announced && ordinary_announced, "Sunrise did not announce to deaf players with the church bell")

/datum/unit_test/church_radiance/Run()
	var/datum/church_devotion/old_devotion = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/old_tod = GLOB.tod
	var/datum/church_devotion/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	GLOB.tod = "day"
	pool.add(800)
	var/mob/living/carbon/human/cleric = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/follower = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/outsider = allocate(/mob/living/carbon/human)
	cleric.patron = GLOB.patronlist[/datum/patron/divine/noc]
	follower.patron = GLOB.patronlist[/datum/patron/divine/undivided]
	outsider.patron = GLOB.patronlist[/datum/patron/inhumen/zizo]
	var/datum/devotion/faith = new(cleric, cleric.patron)
	var/datum/devotion/other_faith = new(outsider, outsider.patron)
	faith.passive_devotion_gain = 1
	faith.passive_progression_gain = 1
	other_faith.passive_devotion_gain = 1
	other_faith.passive_progression_gain = 1
	church.select_path("undivided", cleric)
	faith.process()
	var/before_upgrade = faith.devotion
	var/first_bought = church.purchase("sunlight_1", cleric)
	faith.process()
	other_faith.process()
	var/day_gain = faith.devotion - before_upgrade
	var/day_progression = faith.progression
	var/outsider_gain = other_faith.devotion
	GLOB.tod = "night"
	var/before_night = faith.devotion
	faith.process()
	var/night_gain = faith.devotion - before_night
	GLOB.tod = "dawn"
	var/before_dawn = faith.devotion
	faith.process()
	var/dawn_gain = faith.devotion - before_dawn
	GLOB.tod = "day"
	follower.update_stress()
	var/no_early_mood = !follower.has_stress_event(/datum/stressevent/glorious_sunlight)
	var/second_bought = church.purchase("sunlight_2", cleric)
	follower.update_stress()
	outsider.update_stress()
	var/datum/stressevent/sunlight = follower.get_stress_event(/datum/stressevent/glorious_sunlight)
	var/day_mood = sunlight && sunlight.get_stress(follower) == -5 && !outsider.has_stress_event(/datum/stressevent/glorious_sunlight)
	follower.update_stress()
	var/no_stacking = sunlight && sunlight.stacks == 1
	follower.patron = outsider.patron
	follower.update_stress()
	var/conversion_removed = !follower.has_stress_event(/datum/stressevent/glorious_sunlight)
	follower.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	follower.update_stress()
	var/conversion_added = follower.has_stress_event(/datum/stressevent/glorious_sunlight)
	GLOB.tod = "dusk"
	follower.update_stress()
	var/dusk_removed = !follower.has_stress_event(/datum/stressevent/glorious_sunlight)
	faith.devotion = 0
	faith.passive_devotion_gain = 0
	faith.passive_progression_gain = 0
	GLOB.tod = "day"
	faith.process()
	var/disabled_unchanged = faith.devotion == 0
	qdel(faith)
	qdel(other_faith)
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_devotion
	GLOB.church_favor = old_pool
	GLOB.tod = old_tod
	TEST_ASSERT(first_bought && second_bought, "Radiance upgrades could not be purchased")
	TEST_ASSERT(abs(before_upgrade - 1) < 0.0001 && abs(day_gain - 1.3) < 0.0001 && abs(day_progression - 2) < 0.0001, "Radiance did not add exactly 0.3 to passive devotion without boosting progression")
	TEST_ASSERT(abs(outsider_gain - 1) < 0.0001 && abs(night_gain - 1) < 0.0001 && abs(dawn_gain - 1) < 0.0001 && disabled_unchanged, "Radiance affected a non-Tennite, non-daytime, or disabled devotion regeneration")
	TEST_ASSERT(no_early_mood && day_mood && no_stacking && conversion_removed && conversion_added && dusk_removed, "Radiance mood did not follow its upgrade, faith, and daytime conditions")

/datum/church_devotion/test_patron_notifications
	var/list/patron_notices = list()
	var/list/fragmented_notices = list()
	var/list/chime_recipients = list()
	var/global_fragmented_notice = FALSE

/datum/church_devotion/test_patron_notifications/notify_patron_role(datum/patron/patron, role, message)
	patron_notices += list(list(
		"role" = role,
		"patron" = patron,
		"recipients" = get_patron_role_recipients(patron, role),
		"message" = message,
	))
	return ..()

/datum/church_devotion/test_patron_notifications/notify_fragmented(list/recipients, message)
	fragmented_notices += list(list("recipients" = recipients.Copy(), "message" = message))
	if(recipients == GLOB.clients)
		global_fragmented_notice = TRUE
	return ..()

/datum/church_devotion/test_patron_notifications/play_fragmented_chime(recipient)
	chime_recipients += recipient
	return ..()

/datum/unit_test/church_fragmented_notifications/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/datum/church_devotion/test_patron_notifications/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	pool.add(5000)
	var/datum/patron/astrata = GLOB.patronlist[/datum/patron/divine/astrata]
	var/datum/patron/noc = GLOB.patronlist[/datum/patron/divine/noc]
	var/mob/living/carbon/human/templar = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/acolyte = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/other_templar = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/other_acolyte = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/other_role = allocate(/mob/living/carbon/human)
	var/mob/living/simple_animal/other_follower = allocate(/mob/living/simple_animal)
	templar.job = "Templar"
	templar.patron = astrata
	acolyte.job = "Acolyte"
	acolyte.patron = astrata
	other_templar.job = "Templar"
	other_templar.patron = noc
	other_acolyte.job = "Acolyte"
	other_acolyte.patron = noc
	other_role.job = "Bishop"
	other_role.patron = astrata
	other_follower.patron = astrata
	church.select_path("fragmented", templar)
	var/rejected_locked = !church.purchase("astrata:arms_2", templar) && !length(church.patron_notices) && !length(church.chime_recipients)
	var/purchased = church.purchase("astrata:arms", templar) && church.purchase("astrata:arms_2", templar) && church.purchase("astrata:arms_3", templar) && church.purchase("astrata:revival", templar) && church.purchase("astrata:revival_2", templar)
	var/favor_before_rejections = pool.favor
	var/notice_count = length(church.fragmented_notices)
	var/chime_count = length(church.chime_recipients)
	var/rejected_duplicate = !church.purchase("astrata:arms", templar)
	var/rejected_necra = !church.purchase("necra:revival", templar) && !church.purchase("necra:revival_2", templar) && pool.favor == favor_before_rejections && length(church.fragmented_notices) == notice_count && length(church.chime_recipients) == chime_count
	var/independent = church.purchase("noc:arms", templar) && church.purchase("noc:revival", templar) && church.purchase("noc:revival_2", templar)
	var/correct_chimes = length(church.chime_recipients) == 14
	if(correct_chimes)
		var/list/chime_counts = list()
		for(var/recipient as anything in church.chime_recipients)
			chime_counts[recipient]++
		correct_chimes = chime_counts[templar] == 5 && chime_counts[acolyte] == 2 && chime_counts[other_role] == 2 && chime_counts[other_follower] == 2 && chime_counts[other_templar] == 1 && chime_counts[other_acolyte] == 2
	var/correct_notifications = length(church.patron_notices) == 6 && length(church.fragmented_notices) == 8
	var/other_patron_notifications = FALSE
	var/astrata_revival_notifications = FALSE
	if(correct_notifications)
		for(var/index in 1 to 3)
			var/list/notice = church.patron_notices[index]
			var/list/recipients = notice["recipients"]
			if(notice["patron"] != astrata || notice["role"] != "Templar" || !(templar in recipients) || (acolyte in recipients) || (other_templar in recipients) || (other_acolyte in recipients) || (other_role in recipients) || !findtext(notice["message"], "Astrata"))
				correct_notifications = FALSE
		var/list/first_revival = church.fragmented_notices[4]
		var/list/second_revival = church.fragmented_notices[5]
		var/list/first_recipients = first_revival["recipients"]
		var/list/second_recipients = second_revival["recipients"]
		astrata_revival_notifications = length(first_recipients) == 4 && length(second_recipients) == 4 && (templar in first_recipients) && (acolyte in first_recipients) && (other_role in first_recipients) && (other_follower in first_recipients) && (templar in second_recipients) && (acolyte in second_recipients) && (other_role in second_recipients) && (other_follower in second_recipients) && !(other_acolyte in first_recipients) && !(other_templar in second_recipients) && findtext(first_revival["message"], "blindness") && findtext(second_revival["message"], "twice as often")
		var/list/noc_notice = church.patron_notices[4]
		var/list/noc_recipients = noc_notice["recipients"]
		var/list/noc_revival = church.patron_notices[5]
		var/list/noc_revival_2 = church.patron_notices[6]
		var/list/noc_revival_recipients = noc_revival["recipients"]
		var/list/noc_revival_2_recipients = noc_revival_2["recipients"]
		other_patron_notifications = noc_notice["patron"] == noc && (other_templar in noc_recipients) && !(templar in noc_recipients) && noc_revival["role"] == "Acolyte" && noc_revival_2["role"] == "Acolyte" && (other_acolyte in noc_revival_recipients) && (other_acolyte in noc_revival_2_recipients) && !(other_templar in noc_revival_recipients)
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool
	TEST_ASSERT(rejected_locked && rejected_duplicate && rejected_necra && purchased && independent, "Purchases or rejected upgrades did not preserve favor and notifications")
	TEST_ASSERT(correct_notifications && astrata_revival_notifications && other_patron_notifications, "Patron notices targeted the wrong role or patron")
	TEST_ASSERT(correct_chimes, "Arms and revival chimes did not match their notification recipients")

/datum/unit_test/church_fragmented_chimes/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/list/old_storytellers = SSgamemode.storytellers
	var/datum/church_devotion/test_patron_notifications/church = new
	var/datum/church_favor/pool = new
	var/datum/storyteller/astrata/storyteller = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	SSgamemode.storytellers = list(/datum/storyteller/astrata = storyteller)
	pool.add(1000)
	var/mob/living/carbon/human/cleric = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/other_cleric = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/non_cleric = allocate(/mob/living/carbon/human)
	cleric.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	other_cleric.patron = GLOB.patronlist[/datum/patron/divine/noc]
	non_cleric.patron = cleric.patron
	var/datum/devotion/cleric_devotion = new(cleric, cleric.patron)
	var/datum/devotion/other_devotion = new(other_cleric, other_cleric.patron)
	church.select_path("fragmented", cleric)
	var/rejected_locked = !church.purchase("astrata:faith_2", cleric) && !length(church.chime_recipients)
	var/purchased = church.purchase("astrata:faith", cleric) && church.purchase("astrata:faith_2", cleric)
	var/correct_clerics = length(church.chime_recipients) == 2 && church.chime_recipients[1] == cleric && church.chime_recipients[2] == cleric
	var/rejected_duplicate = !church.purchase("astrata:faith", cleric) && length(church.chime_recipients) == 2
	var/third = church.purchase("astrata:faith_3", cleric)
	var/correct_global = church.global_fragmented_notice && length(church.chime_recipients) == 2 + length(GLOB.clients)
	for(var/client/player as anything in GLOB.clients)
		if(!(player in church.chime_recipients))
			correct_global = FALSE
	qdel(cleric_devotion)
	qdel(other_devotion)
	qdel(church)
	qdel(pool)
	qdel(storyteller)
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool
	SSgamemode.storytellers = old_storytellers
	TEST_ASSERT(rejected_locked && rejected_duplicate && purchased && third, "Faith chimes did not follow successful purchases and prerequisites")
	TEST_ASSERT(correct_clerics, "Faith chimes targeted the wrong clerics")
	TEST_ASSERT(correct_global, "Faith III chimes did not target all connected clients")

/datum/unit_test/church_fragmented_miracles/proc/heal_strength(datum/action/cooldown/spell/miracle/heal/spell, mob/living/carbon/human/target)
	spell.cast(target)
	var/datum/status_effect/buff/healing/aura = target.has_status_effect(/datum/status_effect/buff/healing)
	var/strength = aura?.healing_on_tick
	target.remove_status_effect(/datum/status_effect/buff/healing)
	return strength

/datum/unit_test/church_fragmented_miracles/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/old_tod = GLOB.tod
	var/datum/church_devotion/test_patron_notifications/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	pool.add(1000)
	var/datum/patron/astrata = GLOB.patronlist[/datum/patron/divine/astrata]
	var/datum/patron/noc = GLOB.patronlist[/datum/patron/divine/noc]
	var/mob/living/carbon/human/cleric = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/target = allocate(/mob/living/carbon/human)
	cleric.job = "Acolyte"
	cleric.patron = astrata
	cleric.mind_initialize()
	cleric.set_patron(astrata)
	var/no_spell_unchanged = !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)
	var/datum/devotion/cleric_devotion = new(cleric, astrata)
	var/datum/action/cooldown/spell/projectile/divine_bolt/bolt = new
	cleric.mind.AddSpell(bolt)
	cleric.set_patron(astrata)
	var/unupgraded_bolt_unchanged = cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)
	bolt.next_use_time = world.time + 30 SECONDS
	var/bolt_cooldown = bolt.next_use_time
	var/datum/action/cooldown/spell/miracle/heal/heal = new
	heal.owner = cleric
	var/heal_desc_before = !findtext(heal.get_display_desc(cleric), "<b>Miracles I:</b>")
	var/mob/living/carbon/human/other_acolyte = allocate(/mob/living/carbon/human)
	other_acolyte.job = "Acolyte"
	other_acolyte.patron = noc
	other_acolyte.mind_initialize()
	other_acolyte.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt)
	var/mob/living/carbon/human/other_role = allocate(/mob/living/carbon/human)
	other_role.job = "Bishop"
	other_role.patron = astrata
	other_role.mind_initialize()
	other_role.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_bolt)
	var/mob/living/carbon/human/herald = allocate(/mob/living/carbon/human)
	herald.job = "Acolyte"
	herald.patron = astrata
	herald.mind_initialize()
	herald.mind.AddSpell(new /datum/action/cooldown/spell/projectile/divine_blast)
	var/mob/living/carbon/human/templar = allocate(/mob/living/carbon/human)
	templar.job = "Templar"
	templar.patron = astrata
	var/datum/devotion/templar_devotion = new(templar, astrata)
	var/mob/living/carbon/human/other_bishop = allocate(/mob/living/carbon/human)
	other_bishop.job = "Bishop"
	other_bishop.patron = noc
	var/datum/devotion/other_devotion = new(other_bishop, noc)

	GLOB.tod = "day"
	var/tech_multiplier = SSchimeric_tech.get_healing_multiplier()
	var/baseline = heal_strength(heal, target)
	church.select_path("fragmented", cleric)
	var/rejected_locked = !church.purchase("astrata:miracles_2", cleric) && cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && !length(church.chime_recipients)
	var/first = church.purchase("astrata:miracles", cleric)
	var/heal_desc_upgraded = findtext(heal.get_display_desc(cleric), span_honeyyellow("<b>Miracles I:</b> Astrata's conditional healing bonus listed above is doubled, up to 33.33%."))
	var/first_notice = length(church.chime_recipients) == 2 && (cleric in church.chime_recipients) && (templar in church.chime_recipients)
	var/upgraded = heal_strength(heal, target)
	GLOB.tod = "night"
	var/no_condition = heal_strength(heal, target)
	cleric.patron = noc
	var/other_patron = heal_strength(heal, target)
	var/heal_desc_other_patron = !findtext(heal.get_display_desc(cleric), "<b>Miracles I:</b>")
	cleric.patron = astrata
	var/second = church.purchase("astrata:miracles_2", cleric)
	var/list/second_chimes = church.chime_recipients.Copy(3)
	var/second_notice = length(second_chimes) == 3 && (cleric in second_chimes) && (herald in second_chimes) && (other_role in second_chimes)
	var/rejected_duplicate = !church.purchase("astrata:miracles_2", cleric) && length(church.chime_recipients) == 5
	var/datum/action/cooldown/spell/projectile/divine_blast/blast = cleric.mind.get_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)
	var/replaced = blast && blast.church_replaces_divine_bolt && blast.next_use_time == bolt_cooldown && !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)
	var/blast_desc_upgraded = blast && findtext(blast.get_display_desc(cleric), span_honeyyellow("<b>Miracles II:</b> This replaces Divine Bolt for acolytes of Astrata."))
	var/unaffected = other_acolyte.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && other_role.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && herald.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)

	var/mob/living/carbon/human/late_acolyte = allocate(/mob/living/carbon/human)
	late_acolyte.job = "Acolyte"
	late_acolyte.patron = astrata
	late_acolyte.mind_initialize()
	var/datum/outfit/job/roguetown/monk/basic/outfit = new
	outfit.pre_equip(late_acolyte)
	var/late_upgraded = late_acolyte.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE) && !late_acolyte.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)

	cleric.set_patron(noc)
	var/datum/action/cooldown/spell/projectile/divine_bolt/restored_bolt = cleric.mind.get_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)
	var/restored = restored_bolt && restored_bolt.next_use_time == bolt_cooldown && !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)
	cleric.set_patron(astrata)
	var/reconverted = cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE) && !cleric.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)
	herald.set_patron(noc)
	var/native_blast_preserved = herald.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE) && !herald.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE)

	var/datum/patron/dendor = GLOB.patronlist[/datum/patron/divine/dendor]
	cleric.patron = dendor
	var/obj/structure/flora/roguegrass/grass = allocate(/obj/structure/flora/roguegrass, get_step(get_turf(cleric), EAST))
	var/partial_baseline = heal_strength(heal, target)
	var/dendor_first = church.purchase("dendor:miracles", cleric)
	var/partial_upgraded = heal_strength(heal, target)

	cleric.patron = astrata
	var/datum/action/cooldown/spell/projectile/divine_blast/faith_spell = new
	faith_spell.owner = cleric
	var/faith_desc_before = !findtext(faith_spell.get_display_desc(cleric), "<b>Faith I:</b>")
	var/faith_bought = church.purchase("astrata:faith", cleric)
	var/faith_desc_upgraded = findtext(faith_spell.get_display_desc(cleric), span_honeyyellow("<b>Faith I:</b> The dominant-faith cooldown reduction is doubled when this spell uses adjusted cooldowns."))
	cleric.patron = noc
	var/faith_desc_other_patron = !findtext(faith_spell.get_display_desc(cleric), "<b>Faith I:</b>")

	var/datum/antagonist/assassin/assassin = new
	assassin.owner = late_acolyte.mind
	assassin.change_patron(late_acolyte)
	var/assassin_conversion = late_acolyte.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_bolt, TRUE) && !late_acolyte.mind.has_spell(/datum/action/cooldown/spell/projectile/divine_blast, TRUE)

	qdel(late_acolyte.devotion)
	qdel(assassin)
	qdel(cleric_devotion)
	qdel(templar_devotion)
	qdel(other_devotion)
	qdel(grass)
	qdel(outfit)
	qdel(heal)
	qdel(faith_spell)
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool
	GLOB.tod = old_tod
	TEST_ASSERT(rejected_locked && rejected_duplicate && first && second, "Miracle upgrades did not follow their prerequisites")
	TEST_ASSERT(no_spell_unchanged && unupgraded_bolt_unchanged, "An acolyte without the upgrade had their spells changed")
	TEST_ASSERT(abs(baseline - 3.5 * tech_multiplier) < 0.001 && abs(upgraded - 4 * tech_multiplier) < 0.001, "Miracles I did not double the conditional healing bonus")
	TEST_ASSERT(abs(no_condition - 3 * tech_multiplier) < 0.001 && abs(other_patron - 3.5 * tech_multiplier) < 0.001, "Miracles I affected healing without the matching patron and condition")
	TEST_ASSERT(dendor_first && abs(partial_baseline - 3.1 * tech_multiplier) < 0.001 && abs(partial_upgraded - 3.2 * tech_multiplier) < 0.001, "Miracles I did not double a partially satisfied conditional bonus")
	TEST_ASSERT(replaced && unaffected && late_upgraded, "Miracles II did not replace Divine Bolt for the appropriate current and late acolytes")
	TEST_ASSERT(restored && reconverted && native_blast_preserved, "Divine Bolt replacement did not follow patron changes or preserve an existing Divine Blast")
	TEST_ASSERT(assassin_conversion, "Conversion removed the upgraded acolyte's original Divine Bolt")
	TEST_ASSERT(first_notice && second_notice, "Miracle upgrade notifications did not target the appropriate recipients")
	TEST_ASSERT(heal_desc_before && heal_desc_upgraded && heal_desc_other_patron && blast_desc_upgraded, "Miracle descriptions did not follow the caster's upgrades")
	TEST_ASSERT(faith_bought && faith_desc_before && faith_desc_upgraded && faith_desc_other_patron, "Faith cooldown descriptions did not follow the caster's patron")

/datum/unit_test/church_fragmented_arms/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/datum/church_devotion/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	pool.add(10000)
	var/mob/living/carbon/human/follower = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/outsider = allocate(/mob/living/carbon/human)
	follower.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	outsider.patron = GLOB.patronlist[/datum/patron/divine/noc]
	var/obj/item/rogueweapon/relic = allocate(/obj/item/rogueweapon/huntingknife/idagger/steel/astrata)
	var/obj/item/rogueweapon/other = allocate(/obj/item/rogueweapon/huntingknife/idagger/steel/noc_twilight)
	var/obj/item/rogueweapon/excluded = allocate(/obj/item/rogueweapon/huntingknife/idagger/steel/pestrasickle/keeper)
	var/obj/item/rogueweapon/blessed = allocate(/obj/item/rogueweapon/sword/long/exe/astrata)
	var/obj/item/rogueweapon/worn_dagger = allocate(/obj/item/rogueweapon/huntingknife/idagger/steel/astrata)
	follower.equip_to_slot(blessed, SLOT_BACK_R, TRUE)
	outsider.equip_to_slot(worn_dagger, SLOT_BELT_L, TRUE)
	var/datum/component/silverbless/existing = blessed.GetComponent(/datum/component/silverbless)
	if(!existing)
		existing = blessed.AddComponent(/datum/component/silverbless, BLESSING_NONE, SILVER_PSYDONIAN)
	existing.silver_type = SILVER_PSYDONIAN
	existing.apply_bless(BLESSING_PSYDONIAN)
	var/other_original_silver = other.is_silver
	var/mob/living/carbon/human/silver_weak = allocate(/mob/living/carbon/human)
	ADD_TRAIT(silver_weak, TRAIT_SILVER_WEAK, TRAIT_GENERIC)
	relic.do_special_attack_effect(follower, null, null, silver_weak, null)
	var/no_early_silver = !silver_weak.has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder)
	var/preexisting_held = outsider.put_in_hands(relic)
	var/list/before_hand_appearances = outsider.build_inhand_overlays(relic)
	var/mutable_appearance/before_hand = before_hand_appearances[INHAND_FRONT]
	var/mutable_appearance/before_hand_behind = before_hand_appearances[INHAND_BEHIND]
	var/mutable_appearance/before_worn = relic.build_worn_icon()
	var/list/before_back_appearances = follower.overlays_standing[BACK_LAYER]
	var/list/before_belt_appearances = outsider.overlays_standing[BELT_LAYER]
	var/mutable_appearance/before_back = before_back_appearances?[1]
	var/mutable_appearance/before_belt = before_belt_appearances?[1]
	var/selected = church.select_path("fragmented", follower)
	var/first = church.purchase("astrata:arms", follower)
	var/datum/component/overlay_lighting/light = relic.church_relic_light?.GetComponent(/datum/component/overlay_lighting)
	var/list/hand_appearances = outsider.build_inhand_overlays(relic)
	var/mutable_appearance/hand_appearance = hand_appearances[INHAND_FRONT]
	var/mutable_appearance/hand_behind = hand_appearances[INHAND_BEHIND]
	var/mutable_appearance/worn_appearance = relic.build_worn_icon()
	var/first_effects = relic.get_filter("church_relic_outline") && light?.current_holder == outsider && light?.visible_mask.alpha == 204 && !other.church_relic_light && !excluded.church_relic_light
	follower.update_inv_back()
	outsider.update_inv_belt()
	var/list/back_appearances = follower.overlays_standing[BACK_LAYER]
	var/list/belt_appearances = outsider.overlays_standing[BELT_LAYER]
	var/mutable_appearance/back_appearance = back_appearances?[1]
	var/mutable_appearance/belt_appearance = belt_appearances?[1]
	var/no_worn_outlines = hand_appearance && worn_appearance && back_appearance && belt_appearance && length(hand_appearance.filters) == length(before_hand?.filters) && length(hand_behind?.filters) == length(before_hand_behind?.filters) && length(worn_appearance.filters) == length(before_worn?.filters) && length(back_appearance.filters) == length(before_back?.filters) && length(belt_appearance.filters) == length(before_belt?.filters)
	var/second = church.purchase("astrata:arms_2", follower)
	var/datum/component/silverbless/new_blessing = relic.GetComponent(/datum/component/silverbless)
	relic.do_special_attack_effect(follower, null, null, silver_weak, null)
	var/silver_effect = no_early_silver && silver_weak.on_fire && silver_weak.has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder) && other.is_silver == other_original_silver
	var/blessing_correct = new_blessing && (new_blessing.silver_type & SILVER_TENNITE) && !new_blessing.is_blessed && relic.is_silver
	var/preserved_blessing = blessed.GetComponent(/datum/component/silverbless) == existing && existing.is_blessed == BLESSING_PSYDONIAN && (existing.silver_type & SILVER_PSYDONIAN) && (existing.silver_type & SILVER_TENNITE)
	var/third = church.purchase("astrata:arms_3", follower)
	var/immediate_rejection = outsider.on_fire && !outsider.is_holding(relic) && relic.loc == get_turf(outsider) && light?.current_holder == relic.church_relic_light && outsider.beltl == worn_dagger
	var/allowed_pickup = follower.put_in_hands(relic) && follower.is_holding(relic) && !follower.on_fire && light?.current_holder == follower
	follower.dropItemToGround(relic, force = TRUE)
	outsider.extinguish_mob()
	outsider.patron = null
	var/unworthy_pickup = outsider.put_in_hands(relic) && outsider.on_fire
	sleep(2)
	var/dropped_after_pickup = !outsider.is_holding(relic) && relic.loc == get_turf(outsider)
	var/obj/item/rogueweapon/late = allocate(/obj/item/rogueweapon/huntingknife/idagger/steel/astrata)
	var/datum/component/silverbless/late_blessing = late.GetComponent(/datum/component/silverbless)
	var/mob/living/carbon/human/late_silver_weak = allocate(/mob/living/carbon/human)
	ADD_TRAIT(late_silver_weak, TRAIT_SILVER_WEAK, TRAIT_GENERIC)
	late.do_special_attack_effect(follower, null, null, late_silver_weak, null)
	var/late_upgraded = late.get_filter("church_relic_outline") && late.church_relic_light && late_blessing && (late_blessing.silver_type & SILVER_TENNITE) && late.is_silver && late_silver_weak.on_fire && late.church_relic_guarded
	var/mob/living/carbon/human/silver_weak_picker = allocate(/mob/living/carbon/human)
	ADD_TRAIT(silver_weak_picker, TRAIT_SILVER_WEAK, TRAIT_GENERIC)
	var/silver_pickup_rejected = !silver_weak_picker.put_in_hands(late) && silver_weak_picker.has_status_effect(/datum/status_effect/fire_handler/fire_stacks/sunder)
	var/mob/living/carbon/human/late_outsider = allocate(/mob/living/carbon/human)
	late_outsider.patron = null
	var/late_rejection = late_outsider.put_in_hands(late) && late_outsider.on_fire
	sleep(2)
	late_rejection = late_rejection && !late_outsider.is_holding(late)
	var/independent = !church.purchase("noc:arms_2", follower) && !other.church_relic_light
	var/datum/church_devotion_path/fragmented/path = church.selected_path
	var/all_patron_daggers = TRUE
	for(var/group_id in path.patron_types)
		var/patron_type = path.patron_types[group_id]
		follower.patron = GLOB.patronlist[patron_type]
		var/dagger_type = get_templar_patron_dagger(follower)
		var/obj/item/rogueweapon/dagger = allocate(dagger_type)
		if(group_id != "astrata" && !church.purchase("[group_id]:arms", follower))
			all_patron_daggers = FALSE
		if(dagger.church_relic_patron != patron_type || !dagger.get_filter("church_relic_outline") || dagger.church_relic_light?.light_color != "[GLOB.church_relic_colors[patron_type]]CC")
			all_patron_daggers = FALSE
	var/all_relics_upgraded = TRUE
	for(var/relic_type in GLOB.church_relic_patrons)
		var/obj/item/rogueweapon/late_relic = allocate(relic_type)
		if(late_relic.church_relic_patron != GLOB.church_relic_patrons[relic_type] || !late_relic.church_relic_light)
			all_relics_upgraded = FALSE
	var/obj/effect/dummy/lighting_obj/church_relic/late_light = late.church_relic_light
	qdel(late)
	var/cleaned_up = QDELETED(late_light) && !(late in GLOB.church_relic_weapons)
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool

	TEST_ASSERT(selected && preexisting_held && first && second && third, "The Arms chain could not be purchased with a relic already held")
	TEST_ASSERT(first_effects && no_worn_outlines, "Tier I failed to illuminate and outline the relic object without changing held or worn overlays")
	TEST_ASSERT(silver_effect && blessing_correct && preserved_blessing, "Tier II failed to grant silver effects and blessing eligibility without changing an existing blessing")
	TEST_ASSERT(immediate_rejection && allowed_pickup && unworthy_pickup && dropped_after_pickup, "Tier III did not correctly reject non-followers or permit the matching follower")
	TEST_ASSERT(late_upgraded && late_rejection && silver_pickup_rejected, "A late relic did not receive and enforce silver and patron restrictions")
	TEST_ASSERT(independent && all_patron_daggers, "Patron dagger upgrades were not independent")
	TEST_ASSERT(all_relics_upgraded, "A templar relic did not receive its patron's upgrade")
	TEST_ASSERT(cleaned_up, "Deleting a relic left its light or registry entry behind")

/mob/living/carbon/human/church_faith_test
	var/test_holy_skill = 0

/mob/living/carbon/human/church_faith_test/get_skill_level(skill)
	if(skill == /datum/skill/magic/holy)
		return test_holy_skill
	return ..()

/datum/unit_test/church_fragmented_faith/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/list/old_storytellers = SSgamemode.storytellers
	var/old_dominant = GLOB.dominant_faith_tracker.dominant_faith
	var/old_tod = GLOB.tod
	var/datum/church_devotion/church = new
	var/datum/church_favor/pool = new
	var/datum/storyteller/astrata_story = new /datum/storyteller/astrata
	var/datum/storyteller/ravox_story = new /datum/storyteller/ravox
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	SSgamemode.storytellers = list()
	pool.add(3000)
	GLOB.tod = "night"
	GLOB.dominant_faith_tracker.dominant_faith = /datum/faith/divine
	var/mob/living/carbon/human/church_faith_test/cleric = allocate(/mob/living/carbon/human/church_faith_test)
	cleric.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	cleric.mind_initialize()
	cleric.test_holy_skill = SKILL_LEVEL_LEGENDARY
	var/datum/devotion/faith = new(cleric, cleric.patron)
	faith.passive_devotion_gain = 1
	faith.passive_progression_gain = 1
	var/datum/action/cooldown/spell/astrata/spell = new
	spell.owner = cleric
	spell.cooldown_time = 100 SECONDS
	var/base_cooldown = spell.get_adjusted_cooldown()
	church.select_path("fragmented", cleric)
	var/locked = !church.purchase("astrata:faith_2", cleric)
	var/first = church.purchase("astrata:faith", cleric)
	var/upgraded_cooldown = spell.get_adjusted_cooldown()
	spell.StartCooldown(upgraded_cooldown)
	var/cooldown_started = abs(spell.next_use_time - world.time - upgraded_cooldown) < 0.1
	var/list/breakdown = spell.get_cooldown_breakdown(cleric)
	var/breakdown_correct = findtext(jointext(breakdown, " "), DisplayTimeText(10 SECONDS))
	GLOB.dominant_faith_tracker.dominant_faith = /datum/faith/inhumen
	var/suppressed = spell.get_adjusted_cooldown()
	GLOB.dominant_faith_tracker.dominant_faith = /datum/faith/old_god
	var/neutral = spell.get_adjusted_cooldown()
	GLOB.dominant_faith_tracker.dominant_faith = /datum/faith/divine
	cleric.patron = GLOB.patronlist[/datum/patron/divine/ravox]
	var/other_cooldown = spell.get_adjusted_cooldown()
	var/independent = !church.has_fragmented_upgrade(cleric.patron, "faith") && !church.purchase("ravox:faith_2", cleric)
	cleric.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/datum/action/cooldown/spell/miracle/heal/exempt = new
	exempt.owner = cleric
	exempt.cooldown_time = 100 SECONDS
	exempt.StartCooldown(exempt.get_adjusted_cooldown())
	var/exempt_unchanged = exempt.next_use_time - world.time == 100 SECONDS
	var/obj/effect/proc_holder/spell/invoked/resurrect/legacy = allocate(/obj/effect/proc_holder/spell/invoked/resurrect)
	var/legacy_unchanged = legacy.calculate_cooldown(cleric) == initial(legacy.recharge_time)
	var/second = church.purchase("astrata:faith_2", cleric)
	faith.process()
	var/upgraded_gain = faith.devotion
	var/progression = faith.progression
	cleric.patron = GLOB.patronlist[/datum/patron/divine/ravox]
	faith.process()
	var/converted_gain = faith.devotion - upgraded_gain
	faith.passive_devotion_gain = 0
	faith.passive_progression_gain = 0
	cleric.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	faith.process()
	var/disabled_unchanged = faith.devotion == upgraded_gain + converted_gain
	var/favor_before_failure = pool.favor
	var/missing_storyteller = !church.purchase("astrata:faith_3", cleric) && pool.favor == favor_before_failure
	SSgamemode.storytellers[/datum/storyteller/astrata] = astrata_story
	SSgamemode.storytellers[/datum/storyteller/ravox] = ravox_story
	astrata_story.bonus_points = 7
	var/base_influence = SSgamemode.calculate_storyteller_influence(/datum/storyteller/astrata)
	var/third = church.purchase("astrata:faith_3", cleric)
	var/timer_length = timeleft(church.faith_influence_timers["astrata"])
	var/influence_correct = SSgamemode.calculate_storyteller_influence(/datum/storyteller/astrata) == base_influence + 40
	var/duplicate = !church.purchase("astrata:faith_3", cleric)
	var/ravox_chain = church.purchase("ravox:faith", cleric) && church.purchase("ravox:faith_2", cleric) && church.purchase("ravox:faith_3", cleric)
	astrata_story.bonus_points += 3
	church.end_faith_influence("astrata")
	church.end_faith_influence("astrata")
	var/independent_expiry = astrata_story.bonus_points == 10 && ravox_story.bonus_points == 40
	qdel(church)
	var/cleanup = ravox_story.bonus_points == 0
	qdel(faith)
	qdel(spell)
	qdel(exempt)
	qdel(pool)
	SSgamemode.storytellers = old_storytellers
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool
	GLOB.dominant_faith_tracker.dominant_faith = old_dominant
	GLOB.tod = old_tod
	qdel(astrata_story)
	qdel(ravox_story)
	TEST_ASSERT(locked && first && second && independent && ravox_chain, "Faith purchases did not enforce patron-specific prerequisites")
	TEST_ASSERT(abs(base_cooldown - upgraded_cooldown - 5 SECONDS) < 0.1 && cooldown_started && breakdown_correct, "Faith I did not double the working dominant-faith reduction")
	TEST_ASSERT(abs(suppressed - base_cooldown - 10 SECONDS) < 0.1 && abs(neutral - base_cooldown - 5 SECONDS) < 0.1 && abs(other_cooldown - base_cooldown) < 0.1, "Faith I affected a suppressed, neutral, or different patron")
	TEST_ASSERT(exempt_unchanged && legacy_unchanged, "Faith I changed miracles that bypass dominant-faith cooldowns")
	TEST_ASSERT(abs(upgraded_gain - 2.6) < 0.001 && abs(progression - 2) < 0.001 && abs(converted_gain - 2) < 0.001 && disabled_unchanged, "Faith II did not follow patron, skill, or disabled regeneration correctly")
	TEST_ASSERT(missing_storyteller && third && duplicate && influence_correct && timer_length == 20 MINUTES, "Faith III did not validate or apply its temporary influence")
	TEST_ASSERT(independent_expiry && cleanup, "Faith III did not expire or clean up independent boosts safely")

/mob/living/carbon/human/church_revival_target
	var/spirit_checks = 0

/mob/living/carbon/human/church_revival_target/check_revive(mob/living/user)
	return TRUE

/mob/living/carbon/human/church_revival_target/get_spirit()
	spirit_checks++
	return null

/obj/structure/fluff/psycross/church_revival_test
	var/flashes = 0

/obj/structure/fluff/psycross/church_revival_test/AOE_flash(mob/user, range = 15, power = 5, targeted = FALSE)
	flashes++
	return TRUE

/datum/unit_test/church_fragmented_revival/Run()
	var/datum/church_devotion/old_church = GLOB.church_devotion
	var/datum/church_favor/old_pool = GLOB.church_favor
	var/old_tod = GLOB.tod
	var/datum/church_devotion/church = new
	var/datum/church_favor/pool = new
	GLOB.church_devotion = church
	GLOB.church_favor = pool
	GLOB.tod = "night"
	pool.add(5000)
	var/mob/living/carbon/human/caster = allocate(/mob/living/carbon/human)
	var/mob/living/carbon/human/church_revival_target/target = allocate(/mob/living/carbon/human/church_revival_target)
	var/obj/effect/proc_holder/spell/invoked/resurrect/ravox/rite = allocate(/obj/effect/proc_holder/spell/invoked/resurrect/ravox)
	var/obj/effect/proc_holder/spell/invoked/resurrect/dream/dream = allocate(/obj/effect/proc_holder/spell/invoked/resurrect/dream)
	caster.patron = GLOB.patronlist[/datum/patron/divine/ravox]
	var/datum/hud/test_hud = new(caster)
	caster.hud_used = test_hud
	rite.action.Grant(caster)
	rite.action.build_all_button_icons(UPDATE_BUTTON_NAME)
	var/atom/movable/screen/movable/action_button/rite_button = rite.action.viewers[test_hud]
	var/rite_tooltip_before = rite_button.desc == rite.desc
	church.select_path("fragmented", caster)
	var/before_debuff = rite.get_revival_debuff(caster) == /datum/status_effect/debuff/ravox_revival
	var/rite_desc_before = rite.action.get_display_desc(caster) == rite.desc
	var/missing_before = rite.validate_items(target, caster) != ""
	var/list/bones = list()
	var/list/needed_before = rite.get_current_required_items(caster)
	for(var/i in 1 to needed_before[/obj/item/natural/bone])
		var/obj/item/natural/bone/component = allocate(/obj/item/natural/bone)
		component.forceMove(get_turf(target))
		bones += component
	var/valid_before = rite.validate_items(target, caster) == ""
	rite.consume_items(target, caster)
	var/consumed_before = TRUE
	for(var/obj/item/natural/bone/component as anything in bones)
		if(!QDELETED(component))
			consumed_before = FALSE
	var/locked = !church.purchase("ravox:revival_2", caster)
	var/tier_one = church.purchase("ravox:revival", caster)
	var/standard_sickness = rite.get_revival_debuff(caster) == /datum/status_effect/debuff/revived
	var/rite_desc_tier_one = rite.action.get_display_desc(caster)
	var/rite_tooltip_one = rite_button.desc == rite_desc_tier_one
	var/still_requires_items = rite.validate_items(target, caster) != ""
	var/tier_two = church.purchase("ravox:revival_2", caster)
	var/no_components = !length(rite.get_current_required_items(caster)) && rite.validate_items(target, caster) == "" && findtext(jointext(rite.get_spell_statistics(caster), " "), "Required Components:</b> None")
	var/rite_desc_tier_two = rite.action.get_display_desc(caster)
	var/rite_tooltip_two = rite_button.desc == rite_desc_tier_two
	var/rite_upgrade_colors = findtext(rite_desc_tier_one, span_honeyyellow("<b>Revival I:</b> Only standard revival sickness applies; any patron-specific debuff is removed.")) && findtext(rite_desc_tier_two, span_honeyyellow("<b>Revival II:</b> No consumable components are required."))
	var/obj/item/natural/bone/bone = allocate(/obj/item/natural/bone)
	bone.forceMove(get_turf(target))
	rite.consume_items(target, caster)
	var/kept_components = !QDELETED(bone)
	caster.set_patron(GLOB.patronlist[/datum/patron/divine/astrata])
	var/conversion_safe = rite.get_revival_debuff(caster) == /datum/status_effect/debuff/ravox_revival && length(rite.get_current_required_items(caster))
	var/rite_desc_converted = rite.action.get_display_desc(caster) == rite.desc
	var/rite_tooltip_converted = rite_button.desc == rite.desc
	caster.patron = GLOB.patronlist[/datum/patron/divine/abyssor]
	var/dream_before = dream.get_revival_debuff(caster) == /datum/status_effect/debuff/dreamfiend_curse && length(dream.get_current_required_items(caster))
	var/abyssor_upgrades = church.purchase("abyssor:revival", caster) && church.purchase("abyssor:revival_2", caster)
	var/dream_upgraded = dream.get_revival_debuff(caster) == /datum/status_effect/debuff/revived && !length(dream.get_current_required_items(caster))
	var/dream_desc = dream.action.get_display_desc(caster)
	var/dream_desc_correct = findtext(dream_desc, "higher-tier dream materials") && findtext(dream_desc, "No consumable components") && !findtext(dream_desc, "tethered to a dream entity")
	var/list/patron_rites = list(
		/datum/patron/divine/abyssor = /obj/effect/proc_holder/spell/invoked/resurrect/abyssor,
		/datum/patron/divine/dendor = /obj/effect/proc_holder/spell/invoked/resurrect/dendor,
		/datum/patron/divine/eora = /obj/effect/proc_holder/spell/invoked/resurrect/eora,
		/datum/patron/divine/malum = /obj/effect/proc_holder/spell/invoked/resurrect/malum,
		/datum/patron/divine/noc = /obj/effect/proc_holder/spell/invoked/resurrect/noc,
		/datum/patron/divine/pestra = /obj/effect/proc_holder/spell/invoked/resurrect/pestra,
		/datum/patron/divine/xylix = /obj/effect/proc_holder/spell/invoked/resurrect/xylix,
	)
	var/all_patron_rites = TRUE
	for(var/patron_type in patron_rites)
		caster.patron = GLOB.patronlist[patron_type]
		var/group_id
		var/datum/church_devotion_path/fragmented/path = church.selected_path
		for(var/id in path.patron_types)
			if(path.patron_types[id] == patron_type)
				group_id = id
		if(group_id != "abyssor")
			if(!church.purchase("[group_id]:revival", caster) || !church.purchase("[group_id]:revival_2", caster))
				all_patron_rites = FALSE
		var/obj/effect/proc_holder/spell/invoked/resurrect/patron_rite = allocate(patron_rites[patron_type])
		var/patron_desc = patron_rite.action.get_display_desc(caster)
		if(patron_rite.get_revival_debuff(caster) != /datum/status_effect/debuff/revived || length(patron_rite.get_current_required_items(caster)) || !findtext(patron_desc, "standard revival sickness") || !findtext(patron_desc, "No consumable components"))
			all_patron_rites = FALSE
	caster.patron = GLOB.patronlist[/datum/patron/divine/astrata]
	var/datum/action/cooldown/spell/miracle/anastasis/astrata/sun = new
	sun.Grant(caster)
	sun.build_all_button_icons(UPDATE_BUTTON_NAME)
	var/atom/movable/screen/movable/action_button/sun_button = sun.viewers[test_hud]
	sun.StartCooldown()
	var/base_cooldown = sun.next_use_time - world.time
	var/sun_desc_before = sun.get_display_desc(caster)
	var/sun_tooltip_before = sun_button.desc == sun_desc_before
	var/obj/structure/fluff/psycross/church_revival_test/cross = allocate(/obj/structure/fluff/psycross/church_revival_test)
	cross.forceMove(get_step(get_turf(caster), EAST))
	sun.cast(target)
	var/initial_flash = cross.flashes == 1 && target.spirit_checks == 1
	var/astrata_one = church.purchase("astrata:revival", caster)
	var/sun_desc_one = sun.get_display_desc(caster)
	var/sun_tooltip_one = sun_button.desc == sun_desc_one
	sun.cast(target)
	var/flash_removed = cross.flashes == 1 && target.spirit_checks == 2
	qdel(cross)
	sun.cast(target)
	var/cross_still_required = target.spirit_checks == 2
	var/astrata_two = church.purchase("astrata:revival_2", caster)
	sun.StartCooldown()
	var/upgraded_cooldown = sun.next_use_time - world.time
	var/sun_desc_two = sun.get_display_desc(caster)
	var/sun_tooltip_two = sun_button.desc == sun_desc_two
	var/sun_upgrade_colors = findtext(sun_desc_one, span_honeyyellow("<b>Revival I:</b> The psycross no longer flashes at night.")) && findtext(sun_desc_two, span_honeyyellow("<b>Revival II:</b> Cooldown is halved."))
	var/sun_stats = jointext(sun.get_spell_statistics(caster), " ")
	sun.cast(target)
	var/cross_still_required_after = target.spirit_checks == 2
	caster.set_patron(GLOB.patronlist[/datum/patron/divine/ravox])
	sun.StartCooldown()
	var/other_patron_cooldown = sun.next_use_time - world.time
	var/sun_desc_other = sun.get_display_desc(caster)
	var/sun_tooltip_converted = sun_button.desc == sun_desc_other
	var/datum/action/cooldown/spell/miracle/anastasis/undivided/lesser = new
	lesser.owner = caster
	lesser.cast(target)
	var/other_spell_unchanged = target.spirit_checks == 2
	qdel(sun)
	qdel(lesser)
	rite.action.Remove(caster)
	qdel(test_hud)
	qdel(church)
	qdel(pool)
	GLOB.church_devotion = old_church
	GLOB.church_favor = old_pool
	GLOB.tod = old_tod
	TEST_ASSERT(before_debuff && missing_before && valid_before && consumed_before && locked && tier_one && standard_sickness && still_requires_items, "Revival I did not replace the unique debuff while retaining sickness and components")
	TEST_ASSERT(tier_two && no_components && kept_components && conversion_safe, "Revival II did not waive only the matching patron's components")
	TEST_ASSERT(dream_before && abyssor_upgrades && dream_upgraded && dream_desc_correct && all_patron_rites, "Revival upgrades did not apply to the individual patron rites")
	TEST_ASSERT(rite_desc_before && findtext(rite_desc_tier_one, "standard revival sickness") && findtext(rite_desc_tier_one, "Required components:") && findtext(rite_desc_tier_two, "No consumable components") && !findtext(rite_desc_tier_two, "bones of defeated") && rite_desc_converted, "Revival descriptions did not follow the caster's upgrades")
	TEST_ASSERT(rite_tooltip_before && rite_tooltip_one && rite_tooltip_two && rite_tooltip_converted, "Revival action tooltips did not refresh after purchases and conversion")
	TEST_ASSERT(rite_upgrade_colors && sun_upgrade_colors, "Revival upgrade descriptions did not use golden text")
	TEST_ASSERT(initial_flash && astrata_one && flash_removed && cross_still_required && astrata_two && cross_still_required_after && other_spell_unchanged, "Sunblessed Anastasis did not respect its upgrade tiers and psycross requirement")
	TEST_ASSERT(base_cooldown == 5 MINUTES && upgraded_cooldown == 2.5 MINUTES && other_patron_cooldown == 5 MINUTES, "Sunblessed Anastasis cooldown did not follow Astrata's Revival II")
	TEST_ASSERT(findtext(sun_desc_before, "psycross") && findtext(sun_desc_before, "flash at night") && findtext(sun_desc_one, "no longer flashes") && findtext(sun_desc_two, "Cooldown is halved") && findtext(sun_stats, DisplayTimeText(2.5 MINUTES)) && !findtext(sun_desc_other, "Cooldown is halved"), "Sunblessed Anastasis descriptions did not reflect the active upgrades")
	TEST_ASSERT(sun_tooltip_before && sun_tooltip_one && sun_tooltip_two && sun_tooltip_converted, "Sunblessed Anastasis tooltips did not refresh after purchases and conversion")

/mob/living/carbon/human/church_path_witness
	var/flashes_received = 0

/mob/living/carbon/human/church_path_witness/flash_act(intensity = 1, override_blindness_check = 0, affect_silicon = 0, visual = 0, type = /atom/movable/screen/fullscreen/flash)
	flashes_received++
	return ..()

/datum/unit_test/church_path_ceremony/Run()
	var/datum/church_devotion/old_devotion = GLOB.church_devotion
	var/datum/church_devotion/devotion = new
	GLOB.church_devotion = devotion
	var/obj/structure/altar/altar = allocate(/obj/structure/altar)
	var/mob/living/carbon/human/church_path_witness/bishop = allocate(/mob/living/carbon/human/church_path_witness)
	bishop.job = "Bishop"
	ADD_TRAIT(bishop, TRAIT_PRESERVE_UI_WITHOUT_CLIENT, TRAIT_GENERIC)
	var/datum/tgui/ui = new(bishop, altar, "ChurchAltar")
	ui.status = UI_INTERACTIVE
	altar.ui_act("select_devotion_path", list("path" = "invalid"), ui, altar.ui_state(bishop))
	var/invalid_flashes = bishop.flashes_received
	var/chosen = altar.ui_act("select_devotion_path", list("path" = "fragmented"), ui, altar.ui_state(bishop))
	var/chosen_flashes = bishop.flashes_received
	var/icon_after_choice = altar.icon_state
	var/obj/structure/altar/late_altar = allocate(/obj/structure/altar)
	var/late_icon = late_altar.icon_state
	altar.ui_act("select_devotion_path", list("path" = "undivided"), ui, altar.ui_state(bishop))
	var/rejected_flashes = bishop.flashes_received
	GLOB.church_devotion = old_devotion
	qdel(devotion)
	qdel(ui)
	TEST_ASSERT(chosen && icon_after_choice == "altar_fragmented" && late_icon == "altar_fragmented", "Fragmented devotion did not update altar sprites")
	TEST_ASSERT(invalid_flashes == 0 && chosen_flashes == 1 && rejected_flashes == 1, "The ceremony did not flash the witness exactly once on successful selection")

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
	var/datum/church_devotion/previous_devotion = GLOB.church_devotion
	var/datum/church_devotion/test_devotion = new
	GLOB.church_devotion = test_devotion
	var/vicar_selected_path = altar.ui_act("select_devotion_path", list("path" = "fragmented"), candidate_ui, altar.ui_state(candidate))
	GLOB.church_devotion = previous_devotion
	qdel(test_devotion)
	TEST_ASSERT(vicar_selected_path, "The vicar could not choose a devotion path")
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
