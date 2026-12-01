// Add categories and requisitions as subtypes; the vendor discovers them automatically.
// Each category has an upgrade gate, and an item can require an additional upgrade.
/datum/church_requisition_category
	var/id
	var/name
	var/required_upgrade
	var/locked_message
	var/order = 0

/datum/church_requisition_category/general
	id = "general"
	name = "General"
	required_upgrade = "requisitions"
	locked_message = "Unlock Divine Requisitions at the church altar to order supplies from the Holy See."
	order = 1

/datum/church_requisition_category/armory
	id = "armory"
	name = "Armory"
	required_upgrade = "armaments"
	locked_message = "Unlock Divine Armaments to order armor and weapons."
	order = 2

/datum/church_requisition
	var/id
	var/name
	var/category
	var/cost
	var/required_upgrade
	var/item_type

/datum/church_requisition/surgery_bag
	id = "surgery_bag"
	name = "Full Surgery Bag"
	category = "general"
	cost = 20
	item_type = /obj/item/storage/belt/rogue/surgery_bag/full

/datum/church_requisition/communion_ring
	id = "communion_ring"
	name = "Ring of Communion"
	category = "general"
	cost = 30
	required_upgrade = "concord"
	item_type = /obj/item/scomstone/church

/datum/church_requisition/gambeson
	id = "gambeson"
	name = "Padded Gambeson"
	category = "armory"
	cost = 40
	item_type = /obj/item/clothing/suit/roguetown/armor/gambeson

/datum/church_requisition/hauberk
	id = "hauberk"
	name = "Hauberk"
	category = "armory"
	cost = 50
	item_type = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk
