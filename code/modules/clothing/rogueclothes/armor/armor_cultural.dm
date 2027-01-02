// Gronnic Psicrosses.
	// Abyssor and Dendor were chill, so they got a free invite to the proverbially paganistic party.
/obj/item/clothing/neck/roguetown/psicross/inhumen/gronn
	name = "plotting talisman" //plotting talisman
	desc = "'The hunt, the studying of your prey, the learning of its routes, the knowledge our ancestors passed \
	down, the empowerment of your people and yourself. Learn of the world, or fade away.'	</br>	</br>The Plotting \
	Wolf embodies the virtues of progress and knowledge, so that no obstacle nor threat to the homeland remains \
	insurmountable. To understand the truths of beast-and-bronze is to lighten the future's hardships. Do not humor \
	magicka, however, for playing with fire shall always end in someone being burned."
	icon_state = "gronnzizo"

/obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN))

/obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn
	name = "relishing talisman" //relishing talisma
	desc = "'“The excess of desire, the want of more, the glory of victory, the lover's embrace. Embrace the \
	Leopard, or forget your strength.'	</br>	</br>The Relishing Leopard embodies the virtues of love and glory,\
	both in battle and at home. Enjoy the flesh, the drink, and the spice; but be wary to avoid overindulgence, for \
	it shall leave you despondant and lethargic. To become too comfortable is to become weak, and such weakness would \
	turn you into a delicious snack for the Leopard."
	icon_state = "gronnbaotha"

/obj/item/clothing/neck/roguetown/psicross/inhumen/baothagronn/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN))

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn
	name = "starving talisman" //starving talisman
	desc = "'“The hunger, the destruction, the impending frost, the enemy of my enemy. Feed the Bear, or be consumed.'	\
	</br>	</br>The Starving Bear embodies not a virtue, but the necessity to thrive above all else. Avarice is not a sin, \
	but a virtue; to ensure that the homeland never suffers from poverty nor starvation again. Pillage, plunder, and perforate \
	the wealth that others would keep from you, but do not forget that every choice begets consequences."
	icon_state = "gronnmatthios"

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn/get_examine_highlight_status()
	SHOULD_CALL_PARENT(FALSE) 	//reimplementing this due to inheritance issue with ..()
	var/datum/component/possessed_item/cursed = GetComponent(/datum/component/possessed_item)
	if(cursed && cursed.heresy_severity && cursed.heresy_desc)
		return list(cursed.heresy_severity, cursed.heresy_desc)
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN)

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn
	name = "grinning talisman" //grinning talisman
	desc = "'The battle, the combat, the violence, the rush of victory, the honored glories. Defeat the foe, or die with \
	them.'	</br>	</br>The Grinning Moose embodies the virtues of strengh and domination; to survive both the homeland's \
	frigid blizzards and those who'd seek to maraude its countrymen. Be untamed and unstoppable, but do not lose yourself \
	in the haze; for even the Moose was chained, once. Kill your own without reason, and the chain shall be tugged; and your \
	soul, too, shall be impaled on their horns."
	icon_state = "gronngraggar"

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/gronn/get_examine_highlight_status()
	SHOULD_CALL_PARENT(FALSE) 	//reimplementing this due to inheritance issue with ..()
	var/datum/component/possessed_item/cursed = GetComponent(/datum/component/possessed_item)
	if(cursed && cursed.heresy_severity && cursed.heresy_desc)
		return list(cursed.heresy_severity, cursed.heresy_desc)
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN)

/obj/item/clothing/neck/roguetown/psicross/dendor/gronn
	name = "volfskinned talisman" //volfskinned talisman
	desc = "'The world above, of knifetoothed plants and rotting carrion. From jungle to desert, even the stones are nature. Heed \
	its call with the respect it commands, or succumb to madness.'	</br>	</br>The Volfskinned Man embodies the virtue of nature \
	and temperance; to live in harmony with the world and its spirits. Pluck a jackberry, plant a seed - Slay a beast, see no part \
	wasted. Yet, temperance must be shown; to take from the world without respect-nor-exchange is to curse the homeland with \
	misfortune. Yet, to completely embrace the world's primality is to lose your humanity - and worse, to become the very beast you hunt."
	icon_state = "gronndendor"

/obj/item/clothing/neck/roguetown/psicross/dendor/gronn/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN))

/obj/item/clothing/neck/roguetown/psicross/abyssor/gronn
	name = "hadal talisman" //hadal talisman
	desc = "'The chaos below, of coldblack pressure and crushing weight. Be the current. Control the waves. Reign your sails and \
	hold fast against the storm, or be washed away onto an odyssey with no end.'	</br>	</br>The Spiraling Kraken is no virtue, \
	but a presence; the homeland's nautical warden, whose tentacled presence is as unpredictable as the oceans it lords over. To embrace \
	the uncertainty of lyfe is to be rewarded with fortune and mercy when it is most needed. Do not embrace such futility, however, lest \
	you are swept away with all the others into the abyss."
	icon_state = "gronnabyssor"

/obj/item/clothing/neck/roguetown/psicross/abyssor/gronn/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN))

/obj/item/clothing/neck/roguetown/psicross/inhumen/gronn/special
	name = "familial talisman" //familial talisman
	desc = "'The memories of the past, and the dreams of the future. A fetish of a beaste, and the carvings of a force that no one \
	beyond your homeland could understand. Sail gracefully, countryman.'"

/obj/item/clothing/neck/roguetown/psicross/abyssor/gronn/get_examine_highlight_status()
	return (..() || list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ODD, HERESYDESC_GRONN))

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn/generic
	name = "tooth necklace" /// Generic version of the matthios gronn necklace that has no examine highlights. Purely for loadout drip
	desc = "A necklace with a large fanged tooth. Or is that a particularly large claw?"

/obj/item/clothing/neck/roguetown/psicross/inhumen/matthios/gronn/generic/get_examine_highlight_status()
	return (..() || null)

// Gronnic Garbs, Light.
	// Leatherbound.
/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn
	name = "gronnic ravager helm"
	desc = "A helmet of hardened leather with a carved animal skull to appear similar to a human; a unique design of The Northern Empty. \
			Its visage is said in Iskarn to scare the spirits of those defeated in the battlefield \
			and preventing those of Necra and 'The Moose' from haunting them."
	icon_state = "gronnleatherhelm"
	item_state = "gronnleatherhelm"
	block2add = null
	body_parts_covered = HEAD|HAIR|EARS|EYES|NOSE

/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/horns
	name = "gronnic hortned ravager helm"
	desc = "A horned helmet of hardened leather with a carved animal skull to appear similar to a human; a unique design of The Northern Empty. \
			Its visage is said in Iskarn to scare the spirits of those defeated in the battlefield \
			and preventing those of Necra and 'The Moose' from haunting them."
	icon_state = "gronnleatherhelm_horns"
	item_state = "gronnleatherhelm_horns"
	block2add = null
	body_parts_covered = HEAD|HAIR|EARS|EYES|NOSE
	worn_offsets = list("x" = 0, "y" = 3)

/obj/item/clothing/suit/roguetown/armor/leather/heavy/gronn
	name = "gronnic ravager mantle"
	desc = "A carefully created mantle of bone and hardened leather. It offers superior protection against the threats of the wild while remaining light, \
			A popular design in Iskarn is to adorn a shoulder with a wolf pelt and skull. So that a great beast is always with you."
	icon_state = "gronnleatherarmor"
	item_state = "gronnleatherarmor"
	armor = ARMOR_LEATHER

/obj/item/clothing/under/roguetown/trou/leather/gronn
	name = "gronnic fur pants"
	desc = "A pair of hardened leather pants with bone reinforcements along the legs; \
			Those of Gronn adopt a design that offers superior protection against the blunted hits and slashing claws of beasts."
	icon_state = "gronnleatherpants"
	item_state = "gronnleatherpants"
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_LEG_HARDLEATHER

/obj/item/clothing/gloves/roguetown/angle/gronn
	name = "gronnic fur-lined leather gloves"
	desc = "Thick, padded gloves made for the harshest of climates and the wildest of beasts encountered in the untamed north."
	icon_state = "gronnleathergloves"
	item_state = "gronnleathergloves"
	color = "#ffffff"

/obj/item/clothing/gloves/roguetown/angle/gronnfur
	name = "gronnic fur-lined bone gloves"
	desc = "A pair of hardened leather gloves with bone reinforcements across the wrists\
			and the back of the hand, offering superior protection against\
			the claws of beasts and plants alike. Commonly worn by gatherers."
	icon_state = "gronnfurgloves"
	item_state = "gronnfurgloves"
	unarmed_bonus = 6
	max_integrity = ARMOR_INT_SIDE_HARDLEATHER
	color = "#ffffff"

/obj/item/clothing/gloves/roguetown/angle/gronnfur/cleric
	name = "thin fur-lined bone gloves"
	desc = "A pair of thinner leather gloves with some bone reinforcements across the wrists\
			and the back of the hand, offering barely much protection against\
			the claws of beasts and plants alike. Commonly worn by preachers."
	max_integrity = ARMOR_INT_SIDE_LEATHER
	armor = ARMOR_LEATHER

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood
	name = "moose hood"
	desc = "A deceptively strong moosehide hood with a pair of large heavy antlers. It is the reward of the fourth trial of the Iskarn Shamans: To slay a Grinning Moose in the final hunt alone - and fashion a hood from its head."
	body_parts_covered = HEAD|HAIR|EARS|NOSE
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_HIP
	icon_state = "gronnfurhood"
	item_state = "gronnfurhood"
	icon = 'icons/roguetown/clothing/object/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	armor = ARMOR_LEATHER
	flags_inv = HIDEEARS|HIDEFACE
	sellprice = 10
	anvilrepair = null
	smeltresult = null
	sewrepair = TRUE
	blocksound = SOFTHIT
	max_integrity = ARMOR_INT_HELMET_HARDLEATHER
	salvage_result = /obj/item/natural/hide/cured
	var/on = FALSE
	var/lux_consumed = FALSE
	var/lux_color = LIGHT_COLOR_CYAN
	adjustable = CAN_CADJUST
	light_color = LIGHT_COLOR_ORANGE
	light_system = MOVABLE_LIGHT
	light_outer_range = 3
	light_power = 1
	toggle_icon_state = TRUE
	worn_offsets = list("x" = 0, "y" = 8)

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/equipped(mob/user, slot)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		H.remove_status_effect(/datum/status_effect/debuff/lost_shaman_hood)
		H.remove_stress(/datum/stressevent/shamanhoodlost)

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/dropped(mob/user)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/H = user
		if(H.merctype == 1) //Atgervi
			H.apply_status_effect(/datum/status_effect/debuff/lost_shaman_hood)
			H.add_stress(/datum/stressevent/shamanhoodlost)

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/Initialize(mapload)
	. = ..()
	set_light_on(FALSE)

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/MiddleClick(mob/user)
	if(.)
		return
	if(adjustable == CADJUSTED)
		return
	user.changeNext_move(CLICK_CD_MELEE)
	toggle_helmet_light(user)
	to_chat(user, span_info("I spark [src] [on ? "on" : "off"]."))

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/proc/toggle_helmet_light(mob/living/user)
	on = !on
	set_light_on(on)
	if(on)
		playsound(loc, 'sound/effects/hood_ignite.ogg', 100, TRUE)
		do_sparks(2, FALSE, user)
	else
		playsound(loc, 'sound/misc/toggle_lamp.ogg', 100)
	update_icon()

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/update_icon()
	if(adjustable == CADJUSTED)
		..()
		return
	if(on)
		icon_state = "gronnfurhood_lit[lux_consumed ? "3" : "2"]"
		item_state = "gronnfurhood_lit[lux_consumed ? "3" : "2"]"
	else
		icon_state = "gronnfurhood"
		item_state = "gronnfurhood"
	if(ishuman(loc))
		var/mob/living/carbon/human/H = loc
		H.update_inv_head()
	..()

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/attackby(obj/item/I, mob/user, params)
	if(istype(I, /obj/item/reagent_containers/lux))
		if(adjustable == CADJUSTED)
			to_chat(user, span_warning("The hood must be up for this to work!"))
			return
		if(lux_consumed)
			to_chat(user, span_warning("It has already been infused."))
			return
		to_chat(user, span_warning("I infuse the hood with the soul energies!"))
		lux_consumed = TRUE
		set_light_range_power_color(6, 2, lux_color) //The light is doubled
		if(!on)
			toggle_helmet_light(user)
		else
			update_icon()
		qdel(I)
	. = ..()


/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/AdjustClothes(mob/user)
	if(loc == user)
		if(adjustable == CAN_CADJUST)
			playsound(src, 'sound/foley/equip/rummaging-03.ogg', 50, TRUE)
			if(on)
				toggle_helmet_light(user)
			if(toggle_icon_state)
				icon_state = "gronnfurhood_down"
				item_state = "gronnfurhood_down"
			adjustable = CADJUSTED
			flags_inv = null
			body_parts_covered = null
		else if(adjustable == CADJUSTED)
			playsound(src, 'sound/foley/equip/cloak (3).ogg', 50, TRUE)
			ResetAdjust(user)
		if(ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_neck()
			H.update_inv_head()

/obj/item/clothing/head/roguetown/helmet/leather/shaman_hood/ResetAdjust(mob/user)
	. = ..()
	if(on)
		set_light_on(FALSE)
	update_icon()

// Gronnic Garbs, Medium.
	// Chainmail, specifically.
/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi/gronn/ownel
	name = "gronnic ownel helmet"
	desc = "A full helmet that adequately protect the eyes and head; \
			The slits are decorated with a harsh gold dye - it is rumoured in Gronn to grant one the ability to see as keenly as an owl."
	icon_state = "gronnhelm"
	item_state = "gronnhelm"

/obj/item/clothing/suit/roguetown/armor/brigandine/gronn
	name = "gronn byrine hauberk"
	desc = "A chain shirt of Gronnic design with a leather coat layered over, \
			offering additional protection and superior movement. It is often used by sea raiders."
	icon_state = "gronnchain"
	item_state = "gronnchain"
	smeltresult = /obj/item/ingot/iron
	armor = ARMOR_MAILLE

/obj/item/clothing/gloves/roguetown/chain/gronn
	name = "gronn byrine gloves"
	desc = "A pair of leather gloves with chain to protects the wrists and back of the hand."
	icon_state = "gronnchaingloves"
	item_state = "gronnchaingloves"

/obj/item/clothing/under/roguetown/chainlegs/gronn
	name = "gronn byrine chausses"
	desc = "A pair of chain-wrapped pants with a leather subligar, ensuring both protection and comfort."
	icon_state = "gronnchainpants"
	item_state = "gronnchainpants"

// Gronnic Garbs, Heavy.
	// PlaTe, baby! Hear it clank!
/obj/item/clothing/head/roguetown/helmet/heavy/bucket/gronn
	name = "gronn norsii horned helmet"
	desc = "One of Gronn's infamous horned helms of solid iron. \
		Styled after the appearance of invading knights of legend from the Northern Empty, \
		brutal and bare, it is a reminder of a time before there was snow."
	icon_state = "gronnplatehelm"
	item_state = "gronnplatehelm"
	emote_environment = 3
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	block2add = FOV_BEHIND
	smeltresult = /obj/item/ingot/iron
	smelt_bar_num = 1
	worn_offsets = list("x" = 0, "y" = 3)

/obj/item/clothing/suit/roguetown/armor/plate/iron/gronn
	name = "gronn norsii iron plate"
	desc = "A suit of solid iron plate, adorned with tassets and roundels. \
			The Northmen of Gronn rarely used plate, but when they did, \
			it is said that whole armies would quake and shake in fear of what would ravage them."
	icon_state = "gronnplate"
	item_state = "gronnplate"
	boobed = FALSE
	body_parts_covered = COVERAGE_ALL_BUT_HANDLEGS
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	smeltresult = /obj/item/ingot/iron

/obj/item/clothing/gloves/roguetown/plate/iron/gronn
	name = "gronn norsii iron gauntlets"
	desc = "Tough iron gauntlets, simple and protective in design. A single punch is said to leave a dozen bruises."
	icon_state = "gronnplategloves"
	item_state = "gronnplategloves"

/obj/item/clothing/under/roguetown/platelegs/iron/gronn
	name = "gronn norsii iron chausses"
	desc = "Iron chausses with an added layer of leather for comfort and padding. The knees are adorned with a skull-like shape, reminiscent of the moon."
	icon_state = "gronnplatepants"
	item_state = "gronnplatepants"

/obj/item/clothing/shoes/roguetown/boots/armor/iron/gronn
	name = "gronn norsii iron boots"
	desc = "Thick iron boots, tied with a leather cord; protective and sturdy. \
			Gronnic legend tells of a great warrior who fought for aeons until a hero speared him through the foot. \
			The Northmen have since followed through by protecting their feet heavily."
	icon_state = "gronnplateboots"
	item_state = "gronnplateboots"

// Atgervi Garbs.
	// Different from Gronn, but similar enough to permit its inclusion here in lieu of another .dm. Time to hunt!
/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/atgervi
	name = "varangian hauberk"
	desc = "The pride of the Highland mercenaries, this hauberk is a well crafted blend of chain and leather woven into a dense, protective coat."
	icon_state = "atgervi_raider_mail"
	item_state = "atgervi_raider_mail"
	max_integrity = 400

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/atgervi
	name = "shamanic coat"
	desc = "A furred, protective coat. Often made by hand, it embodies the second trial of the Iskarn Shamans: To honor the leopard is to desire for more."
	icon_state = "atgervi_shaman_coat"
	item_state = "atgervi_shaman_coat"
	icon = 'icons/roguetown/clothing/object/overwear.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/overwear.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/sleeves/sleeves_overwear.dmi'

/obj/item/clothing/under/roguetown/trou/leather/atgervi
	name = "fur pants"
	desc = "Thick fur pants made to endure the coldest winds, offering a share of protection from the fangs and claws of beasts and men alike."
	icon_state = "atgervi_pants"
	item_state = "atgervi_pants"

/obj/item/clothing/gloves/roguetown/angle/atgervi
	name = "fur-lined leather gloves"
	desc = "Dense, padded gloves made for the harshest of climates and the wildest of beasts encountered in the untamed highlands."
	icon_state = "atgervi_raider_gloves"
	item_state = "atgervi_raider_gloves"
	color = "#ffffff"

/obj/item/clothing/gloves/roguetown/plate/atgervi
	name = "beast claws"
	desc = "A menacing pair of plated claws, whose forging methods are a closely protected tradition of the Shamans. The four claws embodying the Four Great Beasts, decorated with symbols of the Gods they praise and the Gods they reject."
	icon_state = "atgervi_shaman_gloves"
	item_state = "atergvi_shaman_gloves"

/obj/item/clothing/head/roguetown/helmet/bascinet/atgervi
	name = "owl helmet"
	desc = "A carefully forged steel helmet in the shape of an owl's face, with added chain to cover the face and neck against many blows."
	icon_state = "atgervi_raider"
	item_state = "atgervi_raider"
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDESNOUT
	body_parts_covered = FULL_HEAD|NECK
	block2add = null
	worn_offsets = list("x" = 0, "y" = 5)

/obj/item/clothing/head/roguetown/helmet/leather/saiga/atgervi
	name = "moose hood"
	desc = "A deceptively strong moosehide hood with a pair of large heavy antlers. It is the reward of the fourth trial of the Iskarn Shamans: To slay a Grinning Moose in the final hunt alone - and fashion a hood from its head."
	icon_state = "atgervi_shaman"
	item_state = "atgervi_shaman"
	flags_inv = HIDEEARS|HIDEFACE
	flags_inv = HIDEEARS
	experimental_inhand = FALSE
	experimental_onhip = FALSE
	worn_offsets = list("x" = 0, "y" = 8) // Based off a helmet that already has +4 on Y. If offsets explode, check that out.

/obj/item/rogueweapon/shield/atgervi
	name = "kite shield"
	desc = "A large, but light wooden shield with a steel boss in the center to deflect blows more easily."
	icon_state = "atgervi_shield"
	item_state = "atgervi_shield"
	lefthand_file = 'icons/mob/inhands/weapons/rogue_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/rogue_righthand.dmi'
	force = 15
	throwforce = 10
	dropshrink = 0.8
	coverage = 80
	attacked_sound = list('sound/combat/parry/shield/towershield (1).ogg','sound/combat/parry/shield/towershield (2).ogg','sound/combat/parry/shield/towershield (3).ogg')
	parrysound = list('sound/combat/parry/shield/towershield (1).ogg','sound/combat/parry/shield/towershield (2).ogg','sound/combat/parry/shield/towershield (3).ogg')
	max_integrity = 300
	experimental_inhand = FALSE

/obj/item/rogueweapon/shield/atgervi/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("onback")
				return list("shrink" = 0.6,"sx" = -16,"sy" = -16,"nx" = -16,"ny" = -16,"wx" = -16,"wy" = -16,"ex" = -16,"ey" = -16,"nturn" = 0,"sturn" = 0,"wturn" = 0,"eturn" = 0,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 0,"northabove" = 1,"southabove" = 0,"eastabove" = 0,"westabove" = 0)

/obj/item/rogueweapon/stoneaxe/woodcut/steel/atgervi
	name = "bearded axe"
	desc = "A large axe easily wielded in one hand or two, with a large, hooked axehead, designed for the brutal ripping and tearing of flesh and armor alike."
	icon_state = "atgervi_axe"
	item_state = "atgervi_axe"
	lefthand_file = 'icons/mob/inhands/weapons/rogue_lefthand.dmi'
	righthand_file = 'icons/mob/inhands/weapons/rogue_righthand.dmi'
	wlength = WLENGTH_LONG
	experimental_onhip = TRUE
	wdefense = 5
	max_blade_int = 250
	force = 26
	force_wielded = 33

/obj/item/rogueweapon/stoneaxe/woodcut/steel/atgervi/getonmobprop(tag)
	. = ..()
	if(tag)
		switch(tag)
			if("gen")
				return list("shrink" = 0.6,"sx" = -9,"sy" = -8,"nx" = 9,"ny" = -7,"wx" = -7,"wy" = -8,"ex" = 3,"ey" = -8,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 90,"sturn" = -90,"wturn" = -90,"eturn" = 90,"nflip" = 0,"sflip" = 8,"wflip" = 8,"eflip" = 0)
			if("wielded")
				return list("shrink" = 0.8,"sx" = 2,"sy" = -8,"nx" = -6,"ny" = -3,"wx" = 3,"wy" = -4,"ex" = 4,"ey" = -3,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = -44,"sturn" = 45,"wturn" = 47,"eturn" = 33,"nflip" = 8,"sflip" = 0,"wflip" = 0,"eflip" = 0)
			if("onbelt")
				return list("shrink" = 0.6,"sx" = -2,"sy" = -5,"nx" = 4,"ny" = -5,"wx" = 0,"wy" = -5,"ex" = 2,"ey" = -5,"nturn" = 0,"sturn" = 0,"wturn" = 180,"eturn" = 0,"nflip" = 0,"sflip" = 0,"wflip" = 1,"eflip" = 0,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0)

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/atgervi
	name = "atgervi leather boots"
	desc = "A pair of strong leather boots, designed to endure both the heat of battle and the frigid cold of the Northern Empty."
	icon_state = "atgervi_boots"
	item_state = "atgervi_boots"

// Everything else.
	// Realized at the last minute that this is actually a pretty solid place to store the rest of the Restricted-styled garbs.
/obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	name = "isenban dwarven plate"
	desc = "The pride of the Mountainhomes, and the progenitor of many of their victories; \
	a multi-layered set of dwarven steel plate designed to fit a stout figure. By these means \
	will tales of triumph be written, to be retold to the next generation."
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	allowed_race = list(/datum/species/dwarf, /datum/species/dwarf/mountain)
	icon_state = "dwarfchest"
	item_state = "dwarfchest"
	smelt_bar_num = 4

/obj/item/clothing/suit/roguetown/armor/plate/full/dwarven/smith
	name = "isenban splint apron"
	desc = "This is what qualifies as light armour in the throngs of the Mountainhomes; thin steel \
	plate, under which is layered dense maille. Dwarves can rarely be said to leave things to chance. \
	Affectionately dubbed an 'apron' by the soldiers of Isenban companies, as it is usually worn by smiths."
	icon_state = "dsmithchest"
	item_state = "dsmithchest"
	armor_class = ARMOR_CLASS_MEDIUM
	body_parts_covered = CHEST|GROIN|VITALS|LEGS
	max_integrity = ARMOR_INT_CHEST_MEDIUM_STEEL
	smelt_bar_num = 3

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate
	name = "woad elven plate"
	desc = "An assembly of thickly woven trunk, bound together by ancient song and tool of the oldest elven druids. It still creaks and weeps with forlorn reminiscence of a bygone era. It looks like only Elves can fit in it."
	allowed_race = list(/datum/species/elf/wood, /datum/species/human/halfelf, /datum/species/elf/dark)
	armor = ARMOR_BLACKOAK
	armor_class = ARMOR_CLASS_MEDIUM
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "welfchest"
	item_state = "welfchest"
	anvilrepair = /datum/skill/craft/carpentry
	smeltresult = /obj/item/rogueore/coal
	smelt_bar_num = 4
	blocksound = SOFTHIT

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_WOOD_ARMOR, 10)

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/light
	name = "woad elven maille"
	desc = "An assembly of woven trunk, bound together by ancient song and tool of the oldest elven druids. It still creaks and weeps with forlorn reminiscence of a bygone era. It looks like only Elves can fit in it."
	icon_state = "welfchestalt"
	item_state = "welfchestalt"
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_CHEST_LIGHT_MEDIUM //-27 % durability hit
	body_parts_covered = CHEST | VITALS | LEGS

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/autumn
	name = "autumwoad elven plate"
	desc = "An assembly of thickly woven trunk, kept alive by ancient song and bristled with leaves \
	of perpetual autumnage. As the mythos goes, the tone of woaden armor can sway with the \
	emotions of its wearer - for even the eldest of the Black Oaks can see their bark shifting \
	back to that familiar crimson hue, whenever they're stricken with the yearning of \
	tymes past. </br>'Like the sun through the trees you came to love me.. and like a leaf on a breeze, you blew away..'"
		//Uniquely wearable among all races, as it's 'unblossomed' and appropriately malleable enough to fit on smaller bodies.
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfchest"
	item_state = "awelfchest"
	armor_class = ARMOR_CLASS_LIGHT //Ditto.
	max_integrity = ARMOR_INT_CHEST_PLATE_BRIGANDINE + 25 //-25ish% durability hit, with 375 instead of 500HP.

/obj/item/clothing/suit/roguetown/armor/plate/elven_plate/autumn/light
	name = "autumwoad elven maille"
	desc = "An assembly of woven trunk, kept alive by ancient song and bristled with leaves \
	of perpetual autumnage. As the mythos goes, the tone of woaden armor can sway with the \
	emotions of its wearer - for even the eldest of the Black Oaks can see their bark shifting \
	back to that familiar crimson hue, whenever they're stricken with the yearning of \
	tymes past. </br>'Like the sun through the trees you came to love me.. and like a leaf on a breeze, you blew away..'"
	icon = 'icons/roguetown/clothing/special/culturearmor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/culturearmor_onmob.dmi'
	icon_state = "awelfchestalt"
	item_state = "awelfchestalt"
	max_integrity = ARMOR_INT_CHEST_LIGHT_MASTER //-33% durability hit, with 300 instead of 500HP.
	body_parts_covered = CHEST | VITALS | LEGS

/obj/item/clothing/suit/roguetown/armor/plate/blkknight
	name = "darkened steel plate"
	desc = "A darkened half-plate piece with added arm coverage."
	body_parts_covered = CHEST|GROIN|VITALS|ARMS
	slot_flags = ITEM_SLOT_ARMOR
	icon_state = "bkarmor"

/obj/item/clothing/shoes/roguetown/boots/armor/blkknight
	name = "darkened plated boots"
	icon_state = "bkboots"

/obj/item/clothing/under/roguetown/platelegs/blkknight
	name = "darkened plate chausses"
	icon_state = "bklegs"

/obj/item/clothing/gloves/roguetown/plate/blkknight
	name = "darkened plate gauntlets"
	icon_state = "bkgloves"
