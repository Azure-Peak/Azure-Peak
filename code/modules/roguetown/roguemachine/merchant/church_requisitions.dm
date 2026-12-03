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

/datum/church_requisition_category/medical
	id = "medical"
	name = "Medical"
	required_upgrade = "requisitions"
	locked_message = "Unlock Divine Requisitions at the church altar to order supplies from the Holy See."
	order = 2

/datum/church_requisition_category/garments
	id = "garments"
	name = "Garments"
	required_upgrade = "requisitions"
	locked_message = "Unlock Divine Requisitions at the church altar to order supplies from the Holy See."
	order = 3

/datum/church_requisition_category/armory
	id = "armory"
	name = "Armor"
	required_upgrade = "armaments"
	locked_message = "Unlock Divine Armaments to order armor and weapons."
	order = 4

/datum/church_requisition_category/weapons
	id = "weapons"
	name = "Weapons"
	required_upgrade = "armaments"
	locked_message = "Unlock Divine Armaments to order armor and weapons."
	order = 5

/datum/church_requisition
	var/id
	var/name
	var/category
	var/cost
	var/required_upgrade
	var/item_type
	var/quantity = 1

