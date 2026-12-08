/datum/book_entry/husbandry
	abstract_type = /datum/book_entry/husbandry
	category = null

/datum/book_entry/husbandry/introduction
	name = "Introduction"
	category = "Guide"
	book_priority = 100

/datum/book_entry/husbandry/introduction/inner_book_html(mob/user)
	return {"
		<div>
		<h3>Keeping Livestock</h3>
		<p>Every livestock are a type of domestic animal. Each livestock have their own unique properties, reproduction time and produce.</p>

		<h3>Where to Get Animals</h3>
		<p>Most animals can be acquired from the merchant. Fogbeasts are only sold rarely by ships from Aavnr.</p>

		<h3>Food</h3>
		<p>Livestocks eat different type of food. Each type of food can be worth 1 or 2 "handfuls" of feeds usually, with certain things worth more - for example corpses for a swine or beespider. Food are consumed by livestock for a "task", such as growing, producing milk or fattening</p>

		<h3>Tasks</h3>
		<p>Tasks on an animal can be set by right clicking on them and opening a radial menu. This allow you to designated what an animal is for. To start a task, it must have been fed enough food.</p>
		<p>Tasks includes:</p>
		<ul>
			<li><b>Reproduction (Female only, usually)</b>: If there's a male nearby and enough food, it will attempt to produce a child. This runs alongside the animal's other task and has its own feed cost. It can be stopped and started from the same menu.</li>
			<li><b>Egg-laying (Chicken Only)</b>: Reproduction for chicken, and can produce unfertilized eggs if there's no males nearby. Need a nest.</li>
			<li><b>Milking (Female only, usually)</b>: Produce milk so long as they are fed, which can be extracted by left-clicking them with a bucket to automatically milk as much as you can</li>
			<li><b>Fattening</b>: Certain animals can be fattened. If they are not fattened, slaughtering them will generally be barely profitable or unprofitable. Fattening them let you convert cheap food into better animal product. If an animal starve for too long, however, they will lose their fattening. They will however not die of starvation.</li>
			<li><b>Grow (Young)</b>: Young animals can only grow. Once they are fed enough food, they will grow up to become an adult specimen with enough time.</li>
		</ul>

		<h3>Herds</h3>
		<p>For performance reasons, animals of the same age and sex and subtype will group together to become a "herd". Herd have a maximum size according to the type of animals, like up to [CHICKEN_MAX_HERD_SIZE] for chickens and [BEESPIDER_MAX_HERD_SIZE] to [GOAT_MAX_HERD_SIZE] for most larger animals. Certain mount only animal like saiga or fogbeasts are not designed to be herded nor is a primary type of economic animal.</p>
		<p>Herded animals have the same damage as their singular counterpart, but have an accumulated HP pool, dealing enough damage to one of them will create one carcass, operating similar to swarm rules in certain TTRPG. They can be led and treated as one actual animal and will produce as much as its members would on their own.</p>

		<h3>Feeding &amp; Grazing</h3>
		<p>Most animals will seek out loose food on the ground while hungry, and certain one will even eat unattended, non player corpses! Other animals can graze, which means they can eat tall grass and shorten them.</p>
		<p>Grass will regrow after a period of time and you can also harvest them with sickle or scythe to create hay, which can be used to feed grazing animals.</p>

		<h3>Manure</h3>
		<p>Animals that can manure will produce one every [LIVESTOCK_FEED_PER_MANURE] handful of feeds. Herds produce more manure proportionally.</p>

		<h3>Reproduction</h3>
		<p>Animals, if indoor, will only reproduce if they are on top of dirt, mud, or hay bedding.</p>

		<h3>Branding</h3>
		<p>Animals must be branded before they will breed. Brand is inherited by their youngs from their mother. Starting herd (Excepting the one spawned on map!) will inherit your brand, brand is counted per person and tracks with your real name. Branding can be done with branding iron which can be bought cheaply at the Merchant's or forged.</p>

		<p>Branding may only applies to domestic animals. This precludes complex, human-like beings.</p>

		<p>You can use a branding iron to give up brands, in case of you accidentally losing branded animals that count against your herd cap. They will die if not claimed within [DisplayTimeText(LIVESTOCK_ABANDONED_LIFETIME)], leaving their bodies behind.</p>

		<h3>Taming</h3>
		<p>Taming can be done by giving a wild animal the type of food it wants. Taming by an unskilled tamer can result in them becoming aggressive and attacking you, and taming already aggressive animal is a risky business. A person with the herdsman or monster hunter traits (Herders or Towner Hunter) can tame with much less risks.</p>

		<h3>Local / Tamed Animals</h3>
		<p>Only locally bred animals (Second-generation onward if their parents were bought) or wild tamed one can be sold at the Navigator or ship fulfillment crates. Navigator pay a decent price but ship fulfillment crate will be the best chance of making a profit.</p>

		<h3>Population Cap</h3>
		<p>Every person have up to a population cap of [LIVESTOCK_BRAND_MAX_HERDS] they can have, if they have the Herdsman trait, they have [LIVESTOCK_BRAND_MAX_HERDS_HERDSMAN]. Once there's more than [LIVESTOCK_MAX_BRANDED_HERDS] individual animal no animals can breed on the whole map to avoid lag.</p>
		</div>
	"}

/datum/book_entry/husbandry/specialties
	name = "Specialties"
	category = "Guide"
	book_priority = 95

/datum/book_entry/husbandry/specialties/inner_book_html(mob/user)
	return "<div>[specialty_table()]</div>"

/datum/book_entry/husbandry/specialties/proc/specialty_table()
	var/cell = "style='padding: 4px 14px; border-bottom: 1px dashed #6b5a3e; text-align: left; vertical-align: top;'"
	var/html = "<table style='border-collapse: collapse; margin-top: 8px;'>"
	html += "<tr><th [cell]>Specialty</th><th [cell]>Trait</th><th [cell]>Starting herd</th></tr>"
	html += "<tr><td [cell]>All herders</td><td [cell]>[GLOB.roguetraits[TRAIT_HERDSMAN]]</td><td [cell]></td></tr>"
	for(var/specialty_name in GLOB.herd_specialties)
		var/list/specialty = GLOB.herd_specialties[specialty_name]
		var/list/starts_with = list()
		var/list/herds = specialty[2]
		for(var/animal_type in herds)
			starts_with += "[herds[animal_type]] [starting_name(animal_type)]"
		if(length(specialty) >= 3)
			for(var/tool_type in specialty[3])
				starts_with += starting_name(tool_type)
		html += "<tr><td [cell]>[specialty_name]</td><td [cell]>[GLOB.roguetraits[specialty[1]]]</td><td [cell]>[english_list(starts_with)]</td></tr>"
	html += "</table>"
	return html

/datum/book_entry/husbandry/specialties/proc/starting_name(atom/thing)
	return LOWER_TEXT(replacetext(replacetext(initial(thing.name), "\improper", ""), "\proper", ""))

/datum/book_entry/husbandry/feed
	name = "Feed"
	category = "Guide"
	book_priority = 93

/datum/book_entry/husbandry/feed/inner_book_html(mob/user)
	var/cell = "style='padding: 4px 14px; border-bottom: 1px dashed #6b5a3e; text-align: left; vertical-align: top;'"
	var/html = "<div><table style='border-collapse: collapse; margin-top: 8px;'>"
	html += "<tr><th [cell]>Feed</th><th [cell]>Includes</th></tr>"
	for(var/feed in GLOB.feed_categories)
		var/list/names = list()
		for(var/atom/thing as anything in GLOB.feed_categories[feed])
			names |= LOWER_TEXT(initial(thing.name))
		html += "<tr><td [cell]>[capitalize(feed)]</td><td [cell]>[english_list(names)]</td></tr>"
	html += "</table></div>"
	return html

/datum/book_entry/husbandry/tools
	name = "Tools"
	category = "Guide"
	book_priority = 90

/datum/book_entry/husbandry/tools/inner_book_html(mob/user)
	return {"
		<div>
		<h3>Sickle, Scythe and Pitchfork</h3>
		<p>Sickle and Scythe can be used to harvest grass without destroying them. Harvesting them with a sickle or scythe create hay, which can be used to feed certain animals. Harvesting them with a normal cutting weapon create fibers, which cannot be used to feed them. There's a chance you will receive hay seed when you harvest hay, and it can be scattered (broadcast) in hand to create new short grass, so you can expand and create more pasture to feed your animals with!</p>
		<p>Pitchfork can be used to gather a bunch of hay at once.</p>
		<p>You can create hay bale, which can be pulled along or loaded into cart, so going out to harvest hay is a good way to acquire inexpensive feed for grazing animals.</p>

		<h3>Halter</h3>
		<p>A halter is created from a piece of rope, and can tie up to [HALTER_MAX_LED] (herds) of animals at once, letting you control them or tie them to a fence or tree. It is useful for leading them securely to graze.</p>

		<h3>Knife</h3>
		<p>Using the butcher intent on a knife will allow you to BUTCHER an animal, so long as you have sufficient skill. If there's a meathook nearby, it will hang them onto the meathook and butcher them there.</p>
		<p>Using butcher allow you to single out a single animal in a herd at a time for butcher. Alternatively, you can attack them directly with a weapon, but it may or may not be a good idea!</p>

		<h3>Meathook</h3>
		<p>A meathook is commonly available and will improve the quality of your slaughter and the product you gain from it.</p>

		<h3>Bucket</h3>
		<p>Bucket can be used to milk lactating animals.</p>

		<h3>Scissors</h3>
		<p>Scissors can be used to shear animals that produce wool.</p>

		<h3>Blunt Weapons</h3>
		<p>Pigs can be cheaply fed by "knocking" acorns off trees. The amount of acorns you gain is based heavily on your farming skills. These acorns are not human edible and can only be fed to pigs. This is based on the medieval practice of pannage - unleashing pigs into forest in autumn to fatten on acorns before slaughter. The practice of hitting trees to shake acorns off constantly is a gameplay abstraction, though you may discuss it in character.</p>

		<h3>Hay Floor &amp; Nest</h3>
		<p>You may create hay floor bedding or nest by using hay</p>

		<h3>Butter / Cheese</h3>
		<p>To make profit from cow milk, you will need to turn them into butter or cheese. To do so:</p>
		<ol>
			<li>Milk a cow with a bucket.</li>
			<li>Add salt to the bucket. Each salt turns up to [MILK_SALTED_PER_SALT] milk into salted milk, and needs at least [MILK_SALTING_MINIMUM].</li>
			<li><b>Butter</b>: Use a spoon on a bucket holding [MILK_PER_BUTTER] salted milk to churn a stick of butter. The churning will continue until the salted milk runs out out.</li>
			<li><b>Fresh cheese</b>: Use cloth or a bundle of cloth on a bucket holding [MILK_PER_FRESH_CHEESE] salted milk to strain a fresh cheese. It continue until the milk runs out. The cloth is kept.</li>
			<li><b>Cheese wheel</b>: on a table, pack a fresh cheese into a cloth or a bundle of cloth, add three more fresh cheese, and leave it to mature. Fresh cheese lying on the same table is added without further clicks. It becomes a wheel of cheddar and gives the cloth back.</li>
		</ol>
		</div>
	"}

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
