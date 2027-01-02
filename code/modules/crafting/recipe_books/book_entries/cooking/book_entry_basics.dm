/datum/book_entry/cooking_ingredients
	name = "Basic Ingredients"
	category = FOOD_CAT_BASICS
	book_priority = 1

/datum/book_entry/cooking_ingredients/inner_book_html(mob/user)
	var/html = "<div>"
	html += "<p>Most dishes require basic ingredients. This is a primer on ingredients not covered by other categories. Remember: right-clicking the craft button repeats the last craft you chose, and the crafting menu allows you to assemble multiple items at once.</p>"

	html += "<h2>Seasonings</h2>"
	html += "<b>Salt</b> - Mined from rock, boiled out of a pot of seawater, or produced by alchemy from ash, water, and either fat or mince.<br>"
	html += "<b>Pepper</b> - Bought from the merchant, or crafted from a millstone: bake 5 poison jacksberries, grind them into pepper, then craft a pepper mill from a whetstone and log.<br>"
	html += "<b>Sugar</b> - Grind sugarcane in a millstone. Seeds available from the merchant.<br>"
	html += "<b>Oils</b> - Render tallow or fat in a pot, OR grind up plant seeds in a mortar and pestle. Some seeds (corn, sunflower, bean, and lentil) will yield much more oil.<br>"
	html += "<b>Vinaigrette</b> - Mix together one part lemon or lime juice (by grinding up lemons or limes) with three parts seed oil.<br>"

	html += "<h2>Dairy</h2>"
	html += "<b>Butter</b> - Add 1 salt to milk in a bucket, then click the bucket with a spoon. One salt treats up to [MILK_SALTED_PER_SALT]dr of milk, and each butter takes 15dr. Slice with a knife to get butter slices.[describe_item_transforms(/obj/item/reagent_containers/food/snacks/butter)]<br>"
	html += "<b>Fresh Cheese</b> - Add 1 salt to milk in a bucket, then click with a cloth to strain. One salt treats up to [MILK_SALTED_PER_SALT]dr of milk. Each 5dr of salted milk yields 1 fresh cheese per strain.[describe_item_transforms(/obj/item/reagent_containers/food/snacks/rogue/cheese)]<br>"
	html += "<b>Cheese Wheel</b> - Add 4 fresh cheese to 1 cloth, then wait roughly five minutes.<br>"
	html += "<b>Aged Cheese Wheel</b> - Leave a wheel of cheese out and it will age in time.<br>"

	html += "<h2>Meats and Fish</h2>"
	html += "<b>Raw Meat</b> - Butcher animal corpses with middle-click while holding a short bladed weapon. The cut depends on the animal: beef, pork, poultry, bushmeat, shellfish, or others.<br>"
	html += "<b>Raw Fish</b> - Caught with a fishing rod or fishing cage from a body of water. Cooked whole or chopped into mince.<br>"
	html += "<b>Raw Bacon</b> - Slice the fatty pork meat of a butchered swine.<br>"
	html += "<b>Mince</b> - Hold a cleaver or knife on CHOP intent against raw meat, a bird leg, fish, or beef. A plucked bird must first be CUT into bird legs, then chopped.<br>"
	html += "<b>Raw Shellfish / Crab Meat</b> - Cut shucked oysters, a lobster, shrimp, or a crab on a table.<br>"

	html += "<h2>Other Staples</h2>"
	html += "<b>Egg</b> - Hens lay these on a nest when fed. Only eggs laid with a rooster nearby can hatch.[describe_item_transforms(/obj/item/reagent_containers/food/snacks/rogue/egg)]<br>"
	html += "<b>Honey</b> - Harvested from bee combs. Spiderhoney is produced by tame or corpse-fed beespiders.<br>"
	html += "<b>Fresh / Dried Rosa Petals</b> - Grind a rosa flower in a millstone for fresh petals. Craft at a drying rack to dry them.<br>"

	html += "</div>"
	return html
