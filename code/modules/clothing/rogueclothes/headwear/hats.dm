// Hats not meant to have armor
/obj/item/clothing/head/roguetown/strawhat
	name = "straw hat"
	desc = "It's scratchy and rustic, but at least it keeps the sun off your head while you toil in the fields."
	icon_state = "strawhat"
	sewrepair = TRUE
	salvage_result = /obj/item/natural/fibers
	salvage_amount = 2 // Minor materials loss

/obj/item/clothing/head/roguetown/puritan
	name = "buckled hat"
	icon_state = "puritan_hat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/puritan/armored
	name = "puritan's hat" //Puritan hat subtype, meant for the Exorcist's heaviest classes. Steel skullcap-tier protection.
	desc = "A buckled capotain, woven atop a steel skull cap. Discrete enough to wear for a diplomatic affair, but durable enough to thwart a heathen's blade."
	icon_state = "puritan_hat"
	sewrepair = FALSE
	armor = ARMOR_PLATE
	blocksound = PLATEHIT
	body_parts_covered = HEAD|HAIR
	max_integrity = ARMOR_INT_HELMET_STEEL
	anvilrepair = /datum/skill/craft/armorsmithing
	smeltresult = /obj/item/ingot/steel

/obj/item/clothing/head/roguetown/nightman
	name = "teller's hat"
	icon_state = "tophat"
	color = CLOTHING_BLACK
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/bardhat
	name = "bard's hat"
	icon_state = "bardhat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/smokingcap
	name = "smoking cap"
	icon_state = "smokingc"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/fancyhat
	name = "fancy hat"
	desc = "A fancy looking hat with colorful feathers sticking out of it."
	icon_state = "fancy_hat"
	item_state = "fancyhat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/fedora
	name = "archeologist's hat"
	desc = "A strangely-shaped hat with dust caked onto its aged leather."
	icon_state = "curator"
	item_state = "curator"
	sewrepair = TRUE
	salvage_result = /obj/item/natural/hide/cured

/obj/item/clothing/head/roguetown/hatfur
	name = "fur hat"
	desc = "A comfortable warm hat lined with fur."
	icon_state = "hatfur"
	sewrepair = TRUE
	cold_protection = 5

/obj/item/clothing/head/roguetown/papakha
	name = "papakha"
	icon_state = "papakha"
	item_state = "papakha"
	sewrepair = TRUE
	armor = ARMOR_CLOTHING
	blocksound = SOFTHIT
	salvage_result = /obj/item/natural/fur
	salvage_amount = 1
	cold_protection = 10

/obj/item/clothing/head/roguetown/hatblu
	name = "fur hat"
	desc = "A blue hat lined with fur."
	icon_state = "hatblu"
	sewrepair = TRUE
	cold_protection = 5

/obj/item/clothing/head/roguetown/fisherhat
	name = "straw hat"
	desc = "A hat worn by fishermen to protect from the sun."
	icon_state = "fisherhat"
	item_state = "fisherhat"
	sewrepair = TRUE
//	color = "#fbc588"
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/flathat
	name = "flat hat"
	icon_state = "flathat"
	item_state = "flathat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/explorerhat
	name = "explorer's hat"
	desc = "How many secrets can I uncover this week?"
	icon_state = "explorerhat"
	item_state = "explorerhat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/deserthood
	name = "desert hood"
	desc = "If only it was this warm."
	icon_state = "desert_hood"
	item_state = "desert_hood"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/chaperon
	name = "chaperon hat"
	desc = "A utilitarian yet fashionable hat traditionally made from a hood. Usually worn as a status symbol."
	icon_state = "chaperon"
	item_state = "chaperon"
	sewrepair = TRUE
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/cookhat
	name = "cook hat"
	desc = "A hat which designates one as well-versed in the arts of cooking."
	icon_state = "chef"
	item_state = "chef"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/chaperon/greyscale
	name = "chaperon hat"
	desc = "A utilitarian yet fashionable hat traditionally made from a hood. This one has been treated to take dyes more easily."
	icon_state = "chap_alt"
	item_state = "chap_alt"
	color = "#dbcde0"

/obj/item/clothing/head/roguetown/chaperon/greyscale/otavan
	color = CLOTHING_OTAVAN_BLUE

/obj/item/clothing/head/roguetown/chaperon/greyscale/otavan/orange
	color = CLOTHING_OTAVAN_ORANGE

/obj/item/clothing/head/roguetown/chaperon/greyscale/etruscan
	color = CLOTHING_GREEN

/obj/item/clothing/head/roguetown/chaperon/greyscale/shepherd
	name = "mountaineer's chaperon"
	desc = "A fashionable citygoer's chaperon worn around an insconspicuous iron skullcap. It has a cute little Mamük brooch on the tip of the hood. Szöréndnížine shepherds spend plenty of time in the city and have taken a liking to the chaperon's exaggerated swagger."
	armor = ARMOR_LEATHER
	max_integrity = ARMOR_INT_HELMET_IRON - 25

/obj/item/clothing/head/roguetown/chaperon/noble
	name = "noble's chaperon"
	desc = "A decorated chaperon worn by the more influential members of society."
	icon_state = "noblechaperon"
	item_state = "noblechaperon"
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = COLOR_ASSEMBLY_GOLD

/obj/item/clothing/head/roguetown/chaperon/noble/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/chaperon/noble/evil // used for a skeleton loadout
	name = "dusty scarlet chaperon"
	desc = "An ancient chaperon, it smells of dust and debris. Is that mold on the inside?"
	color = CLOTHING_DARK_GREY
	detail_color = CLOTHING_SCARLET

/obj/item/clothing/head/roguetown/chaperon/noble/steward
	name = "Steward's chaperon"
	desc = "A noble's chaperon made for the local Steward. \"All that glitters is not always gold.\""
	color = "#722017"
	detail_color = "#b68e37ff"

/obj/item/clothing/head/roguetown/chaperon/noble/bailiff
	name = "Marshal's chaperon"
	desc = "A noble's chaperon made for the local Marshal. \"How terribly unfortunate you are!\""
	color = "#641E16"
	detail_color = "#b68e37ff"

/obj/item/clothing/head/roguetown/chaperon/noble/guildmaster
	name = "Guildmaster's chapereon"
	desc = "A noble's chaperon made for the guildmaster."
	color = "#1b1717ff"
	detail_color = "#b68e37ff"

/obj/item/clothing/head/roguetown/chaperon/noble/aristocratotava
	desc = "A noble's chaperon made for a traveling noble from Otava. \"Purity afloat!\""
	color = "#1f1818ff"
	detail_color = "#dbe6e5ff"

/obj/item/clothing/head/roguetown/chaperon/noble/court
	name = "councillor's chaperon"
	desc = "A noble's chaperon made for the courtiers of Azuria."
	color = CLOTHING_AZURE
	detail_color = CLOTHING_WHITE

//copies lord colors

/obj/item/clothing/head/roguetown/chaperon/noble/court/Initialize(mapload)
	. = ..()
	if(GLOB.lordprimary)
		lordcolor(GLOB.lordprimary,GLOB.lordsecondary)
	GLOB.lordcolor += src

/obj/item/clothing/head/roguetown/chaperon/noble/court/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/chaperon/noble/court/lordcolor(primary,secondary)
	color = primary
	detail_color = secondary
	update_icon()
	if(ismob(loc))
		var/mob/L = loc
		L.update_inv_head()

/obj/item/clothing/head/roguetown/chaperon/noble/court/Destroy()
	GLOB.lordcolor -= src
	return ..()

/obj/item/clothing/head/roguetown/chaperon/noble/hand
	name = "hand's chaperon"
	desc = "A noble's chaperon made for the right hand man. \"Heavy is the head that bears the crown.\""
	color = CLOTHING_AZURE
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/chaperon/noble/hand/blademaster
	color = "#715944"
	detail_color = CLOTHING_AZURE

/obj/item/clothing/head/roguetown/chaperon/noble/hand/advisor
	color = "#445671"
	detail_color = CLOTHING_AZURE

/obj/item/clothing/head/roguetown/chaperon/councillor
	name = "chaperon hat"
	desc = "A fancy hat worn by nobles."
	icon_state = "chap_alt"
	item_state = "chap_alt"
	color = "#7dcea0"

/obj/item/clothing/head/roguetown/chaperon/greyscale/elder
	name = "elder's chaperon hat"
	color = "#007fff"

/obj/item/clothing/head/roguetown/chef
	name = "chef's hat"
	desc = "A hat which designates one as well-versed in the arts of cooking."
	icon_state = "chef"
	sewrepair = TRUE
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/cap
	name = "cap"
	desc = "A light cap made of cloth, usually worn under a helmet."
	slot_flags = ITEM_SLOT_MASK|ITEM_SLOT_HEAD //Meant to be worn under helmets pmuch
	icon = 'icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi' //Overrides slot icon behavior
	icon_state = "armingcap"
	item_state = "armingcap"
	flags_inv = HIDEEARS
	sewrepair = TRUE
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/knitcap
	name = "knit cap"
	desc = "A simple knitted cap."
	icon_state = "knitcap"
	sewrepair = TRUE
	//dropshrink = 0.75

/obj/item/clothing/head/roguetown/cap/dwarf
	color = "#cb3434"

/obj/item/clothing/head/roguetown/tiyon
	name = "tiyon"
	desc = "A fancy cloth headdress."
	icon_state = "tiyon"
	sewrepair = TRUE


/obj/item/clothing/head/roguetown/doublehennin
	name = "dual hennin"
	desc = "A fancy hennin framed by two cones that sit atop ones head. Worn most commonly by the old-fashioned and elderly."
	icon_state = "hennin_double"
	sewrepair = TRUE
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/veiledhat
	name = "veiled hat"
	desc = "A luxurious, wide-brimmed hat defined by two flanking sheets of cloth sewn under the brim, it frames the face well."
	icon_state = "veilhat"
	sewrepair = TRUE
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/flotsam
	name = "flotsam bonnet"
	desc = "A flexible cloth bonnet of elven fashion that holds a strong resemblance to a leaf. Worn oft by those who dwell in forests and swamps."
	icon_state = "flotsam"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/nightcap
	name = "nitecap"
	desc = "A simple nightcap, used to keep the baldest of heads warm during the nite."
	icon_state = "link"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/durag
	name = "durag"
	desc = "A fashionable garment worn to protect one's hair."
	icon_state = "durag"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/longveil
	name = "long veil"
	desc = "A long, trailing veil made of cloth meant to conceal ones hair. Often worn by soilbrides and the devout."
	icon_state = "headveil"
	detail_tag = "_detail"
	detail_color = CLOTHING_CHALK_WHITE
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/headband
	name = "headband"
	desc = "A simple headband to keep sweat out of your eyes."
	icon_state = "headband"
	item_state = "headband"
	sewrepair = TRUE
	//dropshrink = 0.75
	dynamic_hair_suffix = null
	adjustable = CAN_CADJUST

/obj/item/clothing/head/roguetown/headband/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, HEAD|HAIR|EARS, null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_HEAD)

/obj/item/clothing/head/roguetown/headband/bloodied
	name = "bloodied headband"
	desc = "A headband that's been soaked in the blood of a terrible nitebeast. The coagulating properties of cursed blood has stiffened the cloth, gifting it a texture not unlike spongy leather. Often worn around a sallet by Chasseur, as a quaint recollection of their presence."
	icon_state = "headband"
	item_state = "headband"
	color = "#851a16"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK|ITEM_SLOT_HIP
	body_parts_covered = HEAD|HAIR|EARS
	sewrepair = TRUE
	//dropshrink = 0.75
	dynamic_hair_suffix = null

	///Reen's work. Should make it so that you obtain special traits when taking it on-and-off, without outright removing inherent traits.
	var/traited = FALSE
	///The mob currently holding this headband's traits.
	var/datum/weakref/blessed

/obj/item/clothing/head/roguetown/headband/bloodied/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_HEAD || slot == SLOT_WEAR_MASK)
		bless(user)

/obj/item/clothing/head/roguetown/headband/bloodied/dropped(mob/living/user)
	. = ..()
	unbless(user)

/obj/item/clothing/head/roguetown/headband/bloodied/on_enter_storage(datum/component/storage/concrete/S, mob/M)
	. = ..()
	var/obj/item/clothing/head/hat = S.parent
	if(!istype(hat))
		return
	RegisterSignal(hat, COMSIG_ITEM_EQUIPPED, PROC_REF(hat_worn), TRUE)
	RegisterSignal(hat, COMSIG_ITEM_DROPPED, PROC_REF(hat_off), TRUE)
	var/mob/living/carbon/wearer = hat.loc
	if(istype(wearer) && (wearer.head == hat || wearer.wear_mask == hat))
		bless(wearer)

/obj/item/clothing/head/roguetown/headband/bloodied/on_exit_storage(datum/component/storage/concrete/S)
	. = ..()
	if(istype(S.parent, /obj/item/clothing/head))
		UnregisterSignal(S.parent, list(COMSIG_ITEM_EQUIPPED, COMSIG_ITEM_DROPPED))
	unbless()

/obj/item/clothing/head/roguetown/headband/bloodied/Destroy()
	unbless()
	return ..()

/obj/item/clothing/head/roguetown/headband/bloodied/proc/hat_worn(datum/source, mob/living/equipper, slot)
	SIGNAL_HANDLER
	if(slot == SLOT_HEAD || slot == SLOT_WEAR_MASK)
		bless(equipper)

/obj/item/clothing/head/roguetown/headband/bloodied/proc/hat_off(datum/source, mob/living/user)
	SIGNAL_HANDLER
	unbless(user)

/obj/item/clothing/head/roguetown/headband/bloodied/proc/bless(mob/living/user)
	ADD_TRAIT(user, TRAIT_SILVER_BLESSED, REF(src))
	ADD_TRAIT(user, TRAIT_ZOMBIE_IMMUNE, REF(src))
	blessed = WEAKREF(user)

/obj/item/clothing/head/roguetown/headband/bloodied/proc/unbless(mob/living/user)
	if(!user)
		user = blessed?.resolve()
	blessed = null
	if(!user)
		return
	REMOVE_TRAIT(user, TRAIT_SILVER_BLESSED, REF(src))
	REMOVE_TRAIT(user, TRAIT_ZOMBIE_IMMUNE, REF(src))

/obj/item/clothing/head/roguetown/headband/naledi
	name = "sojourner's headband"
	desc = "A traditional garment, carried by those who survived the lonesome pilgrimage through Naledi's cursed dunes. Like a helmet, it will ward off killing blows; but unlike a helmet, it will keep the sweat out of your eyes and the mistakes out of your incantations. </br>'..We had our tests; we had our places of sin and vice. We were to look out for brother and sister, arm-in-arm, to ensure none of us fell. And yet we all did. We all allowed that to become what is. The daemons that roam our streets, that snatch our children from our bed, that eat our wives and break our husbands. They are us, our own creations and perversions. They are humanity as humanity sees itself, made manifest through our own twisted arcyne magicks..'"
	icon_state = "headband"
	color = "#48443b"
	sewrepair = TRUE
	resistance_flags = FIRE_PROOF
	armor = ARMOR_LEATHER //Higher-tier protection for pugilist-centric classes. Fits the 'glass cannon' style, and prevents instant death through a glancing headshot on the intended archetype.
	body_parts_covered = HEAD|HAIR|EARS
	max_integrity = ARMOR_INT_SIDE_STEEL //High leather-tier protection and critical resistances, steel-tier integrity. Integrity boost encourages hand-to-hand parrying. Weaker than the Psydonic Thorns.
	blocksound = SOFTHIT
	//dropshrink = 0.75
	dynamic_hair_suffix = null

/obj/item/clothing/head/roguetown/headband/monk/black
	color = COLOR_ALMOST_BLACK
	desc = "A simple length of cloth, wrapped carefully around the head and secured with modest leather strips. It offers little protection, but serves as a humble mark of devotion for those still learning the ways of the faith. A small comfort for the novice who has yet to earn a proper helm, and a reminder that even the smallest servant has a place in the cause."

/obj/item/clothing/head/roguetown/headband/monk
	name = "padded headband"
	desc = "A winding length of cloth, meticulously lined with heavy leather strips. Errant impacts are thwarted, yet not a degree of vision is impaired; valuable traits, for the Monk who must enlighten their villains with a white-knuckled sermon. </br>'..I kick ass for the Lord!'"
	icon_state = "headband"
	color = "#bfb8a9"
	sewrepair = TRUE
	resistance_flags = FIRE_PROOF
	armor = ARMOR_LEATHER //Highest preset protection value for head armor, without leaving people unable to sleep with the headband on. Should be appropriate for the Monk's role.
	body_parts_covered = HEAD|HAIR|EARS
	max_integrity = ARMOR_INT_SIDE_STEEL //High leather-tier protection and critical resistances, steel-tier integrity.
	blocksound = SOFTHIT
	//dropshrink = 0.75
	dynamic_hair_suffix = null

/obj/item/clothing/head/roguetown/headband/monk/barbarian
	name = "roughspun headband"
	desc = "A winding length of cloth, meticulously lined with heavy leather strips. Errant impacts are thwarted, yet not a degree of vision is impaired; valuable traits, for those who have taken the mantle of confronting monsters with overwhelming strength. </br>'..All it takes for evil to triumph is for good men to do nothing.'"
	max_integrity = ARMOR_INT_HELMET_LEATHER //Far less durable than the Monk's variant. Remember that the Barbarian retrieves solid weapon skills and armor, even as a pugilist.

/obj/item/clothing/head/roguetown/inqhat
	name = "inquisitorial hat"
	desc = "A fine leather slouch, beplumed with a crimson feather and fitted with a hidden steel skull cap. It serves as a reminder that the Holy Otavan Inquisition triumphs in one avenue above all else - fashion. </br>\"To keep one's vision away from the heavens, and focused on the sin beneath the soil.\""
	icon_state = "inqhat"
	item_state = "inqhat"
	max_integrity = 200
	armor = ARMOR_LEATHER
	body_parts_covered = HEAD|HAIR|EARS
	sewrepair = TRUE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/head/roguetown/inqhat/gravehat
	name = "gravetender's hat"
	desc = "A fine leather slouch fitted with a hidden steel skull cap. It serves as a reminder that Necra's grasp is never too far."
	icon_state = "gravehat"
	item_state = "gravehat"

/obj/item/clothing/head/roguetown/headband/red
	color = CLOTHING_RED

/obj/item/clothing/head/roguetown/priesthat
	name = "priest's hat"
	desc = ""
	icon_state = "priest"
	//dropshrink = 0
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/64x64/head.dmi'
	bloody_icon = 'icons/effects/blood64.dmi'
	dynamic_hair_suffix = "+generic"
	sellprice = 77
	worn_x_dimension = 64
	worn_y_dimension = 64
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/priesthat/bishop
	name = "bishop's hat"
	desc = "Thine authority, divine; thine faith, unfettered."
	icon_state = "bishop"

/obj/item/clothing/head/roguetown/reqhat
	name = "serpent crown"
	desc = ""
	icon_state = "reqhat"
	sellprice = 100
	anvilrepair = /datum/skill/craft/armorsmithing

/obj/item/clothing/head/roguetown/headdress
	name = "nemes"
	desc = "A foreign silk headdress."
	icon_state = "headdress"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/headdress/alt
	icon_state = "headdressalt"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/nun
	name = "nun's veil"
	desc = "A humble hat for the faithful."
	icon_state = "nun"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/hennin
	name = "hennin"
	desc = "A hat typically worn by women in nobility."
	icon_state = "hennin"
	sellprice = 19
	dynamic_hair_suffix = "+generic"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/bucklehat //lifeweb sprite
	name = "folded hat"
	desc = "A plain leather hat with decorative buckle. Made popular by the ne'er-do-wells of Etrusca."
	icon_state = "bucklehat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/duelhat //lifeweb sprite
	name = "duelist's hat"
	desc = "A feathered leather hat, to show them all your superiority."
	icon_state = "duelhat"
	sewrepair = TRUE
	color = COLOR_ALMOST_BLACK
	detail_tag = "_detail"
	detail_color = COLOR_SILVER

/obj/item/clothing/head/roguetown/duelisthat //vanderlin sprite
	name = "dashing feathered hat"
	desc = "A feathered leather hat, for a daring rogue."
	icon_state = "duelisthat"
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/duelisthat/aristocrat //different flavor, same thing
	name = "noble's feathered hat"
	desc = "A feathered leather hat, with silken inseams and a silver trim, to show them all your superiority."

/obj/item/clothing/head/roguetown/flamboyant
	name = "flamboyant hat"
	desc = "A luxurious purple feathered hat with wide brim."
	icon_state = "flamboyant"
	item_state = "flamboyant"
	sewrepair = TRUE
	detail_tag = "_detail"
	detail_color = CLOTHING_PURPLE

/obj/item/clothing/head/roguetown/flamboyant/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/flamboyant/update_icon()
	. = ..()
	refresh_detail_overlay()

/obj/item/clothing/head/roguetown/wizhat
	name = "wizard hat"
	desc = "Used to distinguish dangerous wizards from senile old men."
	icon_state = "wizardhat"
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/64x64/head.dmi'
	bloody_icon = 'icons/effects/blood64.dmi'
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	dynamic_hair_suffix = "+generic"
	color = CLOTHING_MAGE_BLUE
	detail_color = CLOTHING_GOLD
	altdetail_color = CLOTHING_BROWN
	worn_x_dimension = 64
	worn_y_dimension = 64
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/wizhat/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/wizhat/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[get_detail_state(icon_state)][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/clothing/head/roguetown/wizhat/red
	color = CLOTHING_SCARLET

/obj/item/clothing/head/roguetown/wizhat/yellow
	color = CLOTHING_MAGE_YELLOW
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/wizhat/green
	color = CLOTHING_MAGE_GREEN

/obj/item/clothing/head/roguetown/wizhat/black
	color = CLOTHING_BLACK
	detail_color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/wizhat/gen
	icon_state = "wizardhatgen"
	detail_tag = "_detail"
	altdetail_tag = ""
	color = CLOTHING_PEASANT_BROWN
	detail_color = CLOTHING_WHITE
	altdetail_color = ""

/obj/item/clothing/head/roguetown/wizhat/gen/wise
	name = "wise hat"
	sellprice = 100
	desc = "Only the wisest of nimrods wear this."

/obj/item/clothing/head/roguetown/wizhat/gen/wise/equipped(mob/user, slot)
	. = ..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/wise = user
	if(slot == SLOT_HEAD)
		wise.change_stat(STATKEY_INT, 2, "wisehat")
		to_chat(wise, span_green("I gain wisdom."))

/obj/item/clothing/head/roguetown/wizhat/gen/wise/dropped(mob/user)
	. = ..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/wise = user
	if(wise.get_item_by_slot(SLOT_HEAD) == src)
		wise.change_stat(STATKEY_INT, 0, "wisehat")
		to_chat(wise, span_red("I lose wisdom."))

/obj/item/clothing/head/roguetown/shawl
	name = "shawl"
	desc = "Keeps the hair in check, and looks proper."
	icon_state = "shawl"

/obj/item/clothing/head/roguetown/turban
	name = "turban"
	desc = "A long, continuous strip of cloth that is wrapped around the top of a persons head. It is worn mostly in the southern reaches of Psydonia."
	icon_state = "turban"

/obj/item/clothing/head/roguetown/turban/naledi
	color = CLOTHING_YELLOW_OCHRE

/obj/item/clothing/head/roguetown/articap
	name = "artificer's cap"
	desc = "A sporting cap with a small gear adornment. Popular fashion amongst engineers."
	icon_state = "articap"

/obj/item/clothing/head/roguetown/brimmed
	desc = "A simple brimmed hat that provides some relief from the sun."
	icon_state = "brimmed"

// azure addition - random wizard hats

/obj/item/clothing/head/roguetown/wizhat/random/Initialize(mapload)
	color = pick(CLOTHING_MAGE_GREEN, CLOTHING_SCARLET, CLOTHING_MAGE_BLUE, CLOTHING_BLACK)
	..()

/obj/item/clothing/head/roguetown/witchhat
	name = "witch hat"
	desc = "Fair is foul, and foul is fair; Hover through the fog and filthy air."
	adjustable = CAN_CADJUST
	icon_state = "witch"
	item_state = "witch"
	detail_tag = "_detail"
	altdetail_tag = "_detailalt"
	icon = 'icons/roguetown/clothing/head.dmi'
	sewrepair = TRUE
	color = CLOTHING_BLACK
	detail_color = CLOTHING_BROWN

/obj/item/clothing/head/roguetown/witchhat/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, null, null, null, 'sound/foley/cloth_wipe (1).ogg', null, UPD_HEAD)

/obj/item/clothing/head/roguetown/witchhat/mageblue
	color = CLOTHING_MAGE_BLUE

/obj/item/clothing/head/roguetown/witchhat/old
	name = "decrepit witch hat"
	desc = "When shall we three meet again; in thunder lightning or in rain."
	icon_state = "witchold"
	item_state = "witchold"
	detail_tag = ""
	altdetail_tag = ""
	color = CLOTHING_WHITE

/obj/item/clothing/head/roguetown/archercap
	name = "archer's cap"
	desc = "For the merry men."
	icon_state = "archercap"

/obj/item/clothing/head/roguetown/physician
	name = "doctor's hat"
	desc = "My cure is most effective."
	icon_state = "physhat"


/obj/item/clothing/head/roguetown/helmet/tricorn
	slot_flags = ITEM_SLOT_HEAD
	name = "tricorn"
	desc = "A triangular hat with its brim turned in on itself. Quite a new-fangled design, but one gaining popularity \
	among sailors in particular."
	body_parts_covered = HEAD|HAIR|EARS|NOSE
	icon_state = "tricorn"
	armor = ARMOR_PADDED_BAD
	max_integrity = 100
	anvilrepair = null
	smeltresult = null
	sewrepair = TRUE
	blocksound = SOFTHIT
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1


/obj/item/clothing/head/roguetown/helmet/tricorn/skull
	icon_state = "tricorn_skull"
	desc = "It has a skull sewn onto it. A clear sign of piracy"

/obj/item/clothing/head/roguetown/helmet/tricorn/lucky
	name = "lucky tricorn"
	desc = "A weathered tricorn that has seen many skirmishes. You'd feel lucky with this on your head."
	armor = ARMOR_LEATHER

/obj/item/clothing/head/roguetown/helmet/bandana
	slot_flags = ITEM_SLOT_HEAD
	name = "bandana"
	desc = "A simple triangular length of fabric, typically worn tied around the head as decoration, or to constrict \
	long hair during intensive work."
	body_parts_covered = HEAD|HAIR|EARS|NOSE
	icon_state = "bandana"
	armor = ARMOR_CLOTHING
	anvilrepair = null
	smeltresult = null
	sewrepair = TRUE
	blocksound = SOFTHIT
	salvage_result = /obj/item/natural/hide/cured
	salvage_amount = 1

/obj/item/clothing/head/roguetown/veiled
	name = "nurse's veil"
	desc = "A chirurgeon's bonnet, veiled with petal-stuffed linen. The stitchwork is often donned by the likes of wandering plague doctors and clerics; especially, those who're beholden to Pestra and Psydon."
	icon_state = "veil"
	item_state = "veil"
	detail_tag = "_detail"
	color = CLOTHING_WHITE
	detail_color = CLOTHING_WHITE
	flags_inv = HIDEHAIR|HIDEFACIALHAIR|HIDEFACE|HIDESNOUT|HIDEEARS
	flags_cover = HEADCOVERSEYES
	body_parts_covered = HEAD|HAIR|EARS|NECK|MOUTH|NOSE|EYES
	slot_flags = ITEM_SLOT_HEAD|ITEM_SLOT_MASK
	adjustable = CAN_CADJUST
	toggle_icon_state = TRUE
	blocksound = SOFTHIT
	max_integrity = 100
	sewrepair = TRUE
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head_items.dmi'

/obj/item/clothing/head/roguetown/veiled/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/veiled/ComponentInitialize()
	..()
	AddComponent(/datum/component/adjustable_clothing, (NECK|HEAD|EARS|HAIR), (HIDEEARS|HIDEHAIR), null, 'sound/foley/equip/cloak (3).ogg', null, (UPD_HEAD|UPD_MASK))

/obj/item/clothing/head/roguetown/veiled/loudmouth
	name = "loudmouth's headcover"
	desc = "Said to be worn by only the loudest and proudest. The mask is adjustable."
	icon_state = "loudmouth"
	item_state = "loudmouth"
	color = CLOTHING_RED
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'

/obj/item/clothing/head/roguetown/maidhead
	name = "maid headdress"
	desc = "A decorative cloth headband clearly indicating the wearer as a maid."
	icon_state = "maidhead"
	item_state = "maidhead"
	icon = 'icons/roguetown/clothing/special/maids.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/maids.dmi'
	sleeved = 'icons/roguetown/clothing/special/onmob/maids.dmi'

/obj/item/clothing/head/roguetown/courtphysician
	name = "sanguine hat"
	desc = "A hat for keeping the splattered blood out of your face, for when your trade is required."
	icon_state = "dochat1"
	item_state = "dochat1"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED
	icon = 'icons/roguetown/clothing/special/courtphys.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/courtphys.dmi'
	salvage_result = /obj/item/natural/silk
	sewrepair = TRUE

/obj/item/clothing/head/roguetown/courtphysician/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/courtphysician/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/courtphysician/female
	name = "sanguine cap"
	desc = "A cap for keeping the splattered blood out of your hair, for when your trade is required."
	icon_state = "dochat2"
	item_state = "dochat2"
	detail_tag = "_detail"
	detail_color = CLOTHING_RED

/obj/item/clothing/head/roguetown/courtphysician/female/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/courtphysician/female/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[get_detail_state(icon_state)][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

/obj/item/clothing/head/roguetown/maidband
	name = "valorian maid headband"
	desc = "A pleated cloth headband. It has gained widespread popularity from Valorian nobles travelling with their servants."
	icon_state = "maidband"
	body_parts_covered = NONE

/obj/item/clothing/head/roguetown/rosa
	name = "scarlet hat"
	desc = "A finely crafted hat of silk and leather, adorned with rosas. It continues the tradition of wide brimmed Otavan hats."
	icon_state = "rosahat2"
	icon = 'icons/roguetown/clothing/special/rosewood.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/special/onmob/rosewood.dmi'

/obj/item/clothing/head/roguetown/rosa/three
	name = "velvet hat"
	icon_state = "rosahat3"

/obj/item/clothing/head/roguetown/rosa/four
	name = "obsidian hat"
	icon_state = "rosahat4"

/obj/item/clothing/head/roguetown/rosa/five
	name = "sable hat"
	icon_state = "rosahat5"

/obj/item/clothing/head/roguetown/rosa/six
	name = "maroon cap"
	icon_state = "rosahat6"

/obj/item/clothing/head/roguetown/headband/fur
	name = "fur headband"
	desc = "A rough thick fur headband, worn by the more rugged folk."
	icon_state = "fur_headband"
	item_state = "fur_headband"
	body_parts_covered = HEAD|HAIR|EARS
	salvage_result = /obj/item/natural/hide/cured
