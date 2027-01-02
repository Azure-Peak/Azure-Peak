
/datum/charflaw/limbloss
	abstract_type = /datum/charflaw/limbloss
	var/lost_zone
	var/prosthetic_type

/datum/charflaw/limbloss/on_mob_creation(mob/user)
	if(!ishuman(user))
		return
	apply_body(user)

/datum/charflaw/limbloss/apply_body(mob/living/carbon/human/H)
	var/obj/item/bodypart/O = H.get_bodypart(lost_zone)
	if(O)
		O.drop_limb()
		qdel(O)
	var/obj/item/bodypart/prosthetic = new prosthetic_type()
	prosthetic.attach_limb(H)

/datum/charflaw/limbloss/arm_r
	name = "Wood Arm (R)"
	desc = "I lost my right arm long ago, but the wooden arm doesn't bleed as much... but it is flammable.<br><i>(Incompatible with Bronze Arm (R) virtue)</i>"
	ui_fa_icon = "handshake-simple-slash-flip"
	lost_zone = BODY_ZONE_R_ARM
	prosthetic_type = /obj/item/bodypart/r_arm/prosthetic/woodright
	restricted_species = list(/datum/species/ooze)

/datum/charflaw/limbloss/arm_l
	name = "Wood Arm (L)"
	desc = "I lost my left arm long ago, but the wooden arm doesn't bleed as much... but it is flammable.<br><i>(Incompatible with Bronze Arm (L) virtue)</i>"
	ui_fa_icon = "handshake-simple-slash"
	lost_zone = BODY_ZONE_L_ARM
	prosthetic_type = /obj/item/bodypart/l_arm/prosthetic/woodleft
	restricted_species = list(/datum/species/ooze)
