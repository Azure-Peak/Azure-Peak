/datum/book_entry/husbandry/animal
	abstract_type = /datum/book_entry/husbandry/animal
	category = "Animals"
	var/description
	var/list/females
	var/list/males
	var/list/young
	var/list/diet
	var/list/carcass
	var/eats_carcasses = FALSE
	var/notes

/datum/book_entry/husbandry/animal/inner_book_html(mob/user)
	var/mob/living/simple_animal/female = females[1]
	var/datum/livestock_profile/profile = GLOB.livestock_profiles[initial(female.livestock_profile)]
	var/html = "<div>"
	if(description)
		html += "<p>[description]</p>"
	var/cell = "style='padding: 4px 14px; border-bottom: 1px dashed #6b5a3e; text-align: left; vertical-align: top;'"
	html += "<table style='border-collapse: collapse; margin-top: 8px;'>"
	var/list/rows = fact_rows(profile)
	for(var/label in rows)
		html += "<tr><th [cell]>[label]</th><td [cell]>[rows[label]]</td></tr>"
	html += "</table>"
	html += "<table style='border-collapse: collapse; margin-top: 12px;'>"
	html += "<tr><th [cell]>Task</th><th [cell]>For</th><th [cell]>Feed</th><th [cell]>Time</th><th [cell]>Yield</th></tr>"
	for(var/task_type in profile.tasks)
		var/datum/livestock_task/task = GLOB.livestock_tasks[task_type]
		var/list/cost = profile.tasks[task_type]
		html += "<tr><td [cell]>[task.name]</td><td [cell]>[task_for(task)]</td><td [cell]>[cost[LIVESTOCK_TASK_FOOD]] handful[cost[LIVESTOCK_TASK_FOOD] == 1 ? "" : "s"]</td><td [cell]>[DisplayTimeText(cost[LIVESTOCK_TASK_TIME])]</td><td [cell]>[task_yield(task, profile)]</td></tr>"
	html += "</table></div>"
	return html

/datum/book_entry/husbandry/animal/proc/fact_rows(datum/livestock_profile/profile)
	var/list/rows = list()
	rows["Female"] = names_of(females)
	rows["Male"] = names_of(males)
	rows["Young"] = names_of(young)
	rows["Maximum herd size"] = profile.max_herd_size
	rows["Feed capacity"] = "[profile.max_food_unit] handfuls"
	var/list/eats = list()
	if(diet)
		eats += diet
	if(profile.grazes)
		eats += list("tall grass", "hay bales")
	if(eats_carcasses)
		eats += "carcasses"
	rows["Eats"] = english_list(eats)
	rows["Default task"] = default_tasks(profile)
	rows["Carcass"] = counted_names(carcass)
	rows["Manure"] = profile.manure_type ? "Yes" : "No"
	if(profile.export_price)
		rows["Sold alive"] = "[profile.export_price] mammon at the Navigator"
	if(notes)
		rows["Notes"] = notes
	return rows

/datum/book_entry/husbandry/animal/proc/task_for(datum/livestock_task/task)
	if(istype(task, /datum/livestock_task/grow))
		return "Young"
	if(istype(task, /datum/livestock_task/idle))
		return "All"
	if(task.females_only)
		return "Females"
	return "Adults"

/datum/book_entry/husbandry/animal/proc/task_yield(datum/livestock_task/task, datum/livestock_profile/profile)
	if(istype(task, /datum/livestock_task/reproduce/lay_eggs))
		return "[profile.eggs_per_lay] [display_name(/obj/item/reagent_containers/food/snacks/rogue/egg)]"
	if(istype(task, /datum/livestock_task/reproduce))
		return "[profile.young_per_birth] [names_of(young, " or ")]"
	if(istype(task, /datum/livestock_task/produce))
		return "[profile.task_amount(task.type)] [display_name(profile.task_output(task.type))]"
	if(istype(task, /datum/livestock_task/fatten))
		return counted_names(profile.fattened_butcher_bonus)
	if(istype(task, /datum/livestock_task/grow))
		return names_of(females | males, " or ")
	return ""

/datum/book_entry/husbandry/animal/proc/default_tasks(datum/livestock_profile/profile)
	var/list/defaults = list()
	if(profile.female_default_task)
		var/datum/livestock_task/female_task = GLOB.livestock_tasks[profile.female_default_task]
		defaults += "[female_task.name] for females"
	if(profile.male_default_task)
		var/datum/livestock_task/male_task = GLOB.livestock_tasks[profile.male_default_task]
		defaults += "[male_task.name] for males"
	return english_list(defaults, nothing_text = "None")

/datum/book_entry/husbandry/animal/proc/names_of(list/paths, and_text = " and ")
	var/list/names = list()
	for(var/path in paths)
		names |= display_name(path)
	return english_list(names, nothing_text = "None", and_text = and_text)

/datum/book_entry/husbandry/animal/proc/counted_names(list/amounts)
	var/list/names = list()
	for(var/path in amounts)
		names += "[amounts[path]] [display_name(path)]"
	return english_list(names, nothing_text = "None")

/datum/book_entry/husbandry/animal/proc/display_name(path)
	var/name
	if(ispath(path, /datum/reagent))
		var/datum/reagent/reagent = path
		name = initial(reagent.name)
	else
		var/atom/thing = path
		name = initial(thing.name)
	return LOWER_TEXT(replacetext(replacetext(name, "\improper", ""), "\proper", ""))

/datum/book_entry/husbandry/animal/cattle_pied
	name = "Cattle (Azurian Pied)"
	description = "A breed of cattle domestic to Azuria suitable for milking. It doesn't yield a lot of meat, but it yield a lot of milk and is exceptionally efficient at producing milk. Grazing animals, and can take advantage of hay and grass."
	book_priority = 81
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/bull)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/cow::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/cow::butcher_results
	notes = "Both type of cattle share one global population limit and it will use its mother's breed."

/datum/book_entry/husbandry/animal/cattle_red
	name = "Cattle (Aavnic Red)"
	description = "A breed of cattle from Aavnr. They are strong and produce a lot of meat and leather when properly fattened, but is poor milk producer. Grazing animals, and can take advantage of hay and grass."
	book_priority = 80
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow/red)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/bull/red)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/cow/cowlet/red)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/cow/red::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/cow/red::butcher_results
	notes = "Both type of cattle share one global population limit and it will use its mother's breed."

/datum/book_entry/husbandry/animal/goat
	name = "Goats"
	description = "Domestic goats that produce decent amount of meat and fur when slaughtered. Its primary use is producing renewable wool, which is depicted as cloth when it is sheared with a scissor. They are grazing animals."
	book_priority = 79
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/goat)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/goatmale)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/goat/goatlet)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/goat::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/goat::butcher_results

/datum/book_entry/husbandry/animal/swine
	name = "Swine"
	description = "Swine eats a lot of different things and primarily produce meat, and a lot of them at that! They can also dispose of dead bodies. Maybe you should bring a few out to follow after adventurers...? They produce pork which have a different market limit from meat, and can be useful for diversifying your farm to ensure long term profitability."
	book_priority = 78
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/swine)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/swine/hog)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/swine/piglet)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/swine::diet
	eats_carcasses = TRUE
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/swine::butcher_results

/datum/book_entry/husbandry/animal/chicken
	name = "Chickens"
	description = "Chickens reproduce extremely quickly and is valuable for its ability to lay eggs. It can also diversify your farm since they produce poultry and egg which does not compete with ruminants meat for market demand"
	book_priority = 77
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/chicken)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/chicken/rooster)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/chick)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/chicken::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/chicken::butcher_results

/datum/book_entry/husbandry/animal/saiga
	name = "Saiga"
	description = "Saiga is a strong, deer-like animal used widely in Psydonia as mount. They're dangerous and temperamental. They can be bred and then sold at the navigator once they are fattened and branded properly for mammons, or sold to ship fulfillment crate if a realm have requirements for them."
	book_priority = 76
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/saiga)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/saiga/saigabuck)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/saiga/saigakid)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/saiga::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/saiga::butcher_results

/datum/book_entry/husbandry/animal/camel
	name = "Camels"
	book_priority = 75
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/camel)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/camel/bull)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/camel/calf)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/camel::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/camel::butcher_results

/datum/book_entry/husbandry/animal/fogbeast
	name = "Fogbeasts"
	description = "Fogbeast is a rarer counterpart to the saigas, and come from an island in the southern ocean. They are pricier than saiga, but also harder to find and make a starting stock of. Fogbeasts are pickier than saigas and will not graze on normal grass."
	book_priority = 75
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/fogbeast)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/fogbeast/male)
	young = list(
		/mob/living/simple_animal/hostile/retaliate/rogue/fogbeast/kid,
		/mob/living/simple_animal/hostile/retaliate/rogue/fogbeast/kid/male,
	)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/fogbeast::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/fogbeast::butcher_results

/datum/book_entry/husbandry/animal/beespider
	name = "Beespiders"
	description = "Beespider are hard to acquire, but like swine are omnivore and can eat worms or dead bodies. Both male and female beespiders produce honey and silk, making them useful for turning waste into useful produce."
	book_priority = 74
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/male)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/spider/tame/spiderling)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame::diet
	eats_carcasses = TRUE
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/spider/tame::butcher_results

/datum/book_entry/husbandry/animal/fox
	name = "Venards"
	description = "Venards take a while to reproduce and are not very efficient at producing meat. They are also carnivore. However, they are a source of reproducible fur."
	book_priority = 72
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/fox/tame)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/fox/tame/male)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/fox/tame/kit)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/fox/tame::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/fox/tame::butcher_results

/datum/book_entry/husbandry/animal/cabbit
	name = "Cabbits"
	description = "Cabbits reproduce very very quickly and produce meat and fur, with rabbit meat counting separately from other meat. Pen-raised cabbits do not produce fur or cabbit's feet all the time, and a specialist can increase the chance of valuable produce considerably. They are grazing animals and quite profitable."
	book_priority = 73
	females = list(/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame)
	males = list(/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/male)
	young = list(/mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame/kit)
	diet = /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame::diet
	carcass = /mob/living/simple_animal/hostile/retaliate/rogue/mudcrab/cabbit/tame::butcher_results
