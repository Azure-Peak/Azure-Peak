// Triumphance.
	// Funny story; originally, this was a reagent that gave a pseudo-permenant buff to all stats (that costed a bunch of TRI to get).
	// It got axed after it turns out people were cutting it with water to make an infinite amount of supersoldier serum. Oopsies.
	// Might still have some use. Ultra-rare reward in dungeons, maybe? Convert to be a limited time all-round-boost? Many possibilites.
/obj/item/reagent_containers/glass/bottle/alchemical/tripot
	name = "vial of distilled triumphance"
	desc = "The fruits of your labor, distilled into a sparkling pittance that shimmers with Azurian light. Sipping this \
	tincture will lightly amplify all of your characteristics for a week's tyme, as long as you down it all in one gulp."
	list_reagents = list(/datum/reagent/buff/tri = 10)

/datum/reagent/buff/tri //Keep this restricted to the TRI-locked alchemic reward.
	name = "Distilled Triumphance"
	color = "#74cde0"
	taste_description = "sweet victory"
	scent_description = "memories of a former triumph"

/datum/reagent/buff/tri/on_mob_life(mob/living/carbon/M)
	if(volume >= 10)	//Ensures that, no matter what, you can only buff one person from one vial.
		M.apply_status_effect(/datum/status_effect/buff/alch/tripot)
	return ..()

/datum/status_effect/buff/alch/tripot
	id = "tripot" //Triumph-exclusive. Shouldn't be craftable or obtainable under any other circumstance.
	alert_type = /atom/movable/screen/alert/status_effect/buff/alch/tripot
	effectedstats = list(STATKEY_STR = 1, STATKEY_PER = 1, STATKEY_INT = 1, STATKEY_CON = 1, STATKEY_WIL = 1, STATKEY_SPD = 1, STATKEY_LCK = 1)
	duration = 777 MINUTES

/atom/movable/screen/alert/status_effect/buff/alch/tripot
	name = "Triumphance"
	desc = "My latest triumph has empowered me! I am a true champion of Azuria!"
	icon_state = "triumph"

// Rewards.
	// Slightly less valuable versions of glistening trinkets, purchasable through the Loadout system.
	// If it's an unashamed copy of something you're normally unable to spawn with (as your chosen role), it'll probably be loaded here.
/obj/item/clothing/neck/roguetown/ornateamulet/noble/triumph
	name = "ornate amulet"
	desc = "An opulent, golden necklace. When it catches the candlelight, it offers a warped yet unmarred reflection of its wearer's guise."
	sellprice = 33

/obj/item/clothing/neck/roguetown/psicross/g/triumph
	name = "ornate golden psycross"
	desc = "'It does not matter, whether He is lyving or gone. His greatest creation still persists; the very world that our feet tread 'pon, now. That, alone, makes everything worth fighting for.'"
	sellprice = 55

/obj/item/clothing/neck/roguetown/psicross/inhumen/g/triumph
	name = "ornate inverted psycross"
	desc = "'Meet your lord, and know your place. Let progress be my chariot, and let my hands be the vessel that rips paradise free from its heavenly grasp. Let Psydonia's carcass not spell the death of Man, but the birth of Gods.'"
	sellprice = 66

/obj/item/clothing/neck/roguetown/psicross/astrata/g/triumph
	name = "ornate amulet of Astrata"
	desc = "Her command is absolute, and Her tyranny is unmarrable. Reclaim this world, child of mine, from those who'd seek to destroy it."
	icon_state = "astrata_g"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/reform/g/triumph
	name = "ornate reformist psycross"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/noc/g/triumph
	name = "ornate amulet of Noc"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/abyssor/g/triumph
	name = "ornate amulet of Abyssor"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/dendor/g/triumph
	name = "ornate amulet of Dendor"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/necra/g/triumph
	name = "ornate amulet of Necra"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/pestra/g/triumph
	name = "ornate amulet of Pestra"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/ravox/g/triumph
	name = "ornate amulet of Ravox"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/malum/g/triumph
	name = "ornate amulet of Malum"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/eora/g/triumph
	name = "ornate amulet of Eora"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/xylix/g/triumph
	name = "ornate amulet of Xylix"
	sellprice = 77

/obj/item/clothing/neck/roguetown/psicross/inhumen/graggar/g/triumph
	name = "ornate amulet of Graggar"
	sellprice = 77

/obj/item/clothing/ring/diamond/triumph
	name = "ornate dorpel ring"
	icon_state = "g_newring_diamond"
	desc = "A ring of royal splendor, crested with a magnificently-cut dorpel. Its prismesque reflections remind you of a dream, from long ago; a ship, sailing across a sea of rainbowed phlogiston, to a castle far beyond the clouds.."
	sellprice = 99
	smeltresult = /obj/item/clothing/ring/signet/triumph

/obj/item/clothing/ring/signet/triumph
	name = "ornate signet ring"
	desc = "A ring of opulent gold, bearing the symbol of an aristocratic household. It seals writs of religious importance - a matter better known to the Inquisition, rather than the Church or Crown."
	sellprice = 77

/obj/item/clothing/ring/gold/triumph
	name = "ornate gold ring"
	desc = "A ring of golden beauty, whose story could only be retold by a lonesome tongue."
	sellprice = 33

/obj/item/clothing/head/roguetown/circlet/triumph
	name = "ornate golden circlet"
	desc = "An opulent crown, and the mantle of lesser nobility. It has been meticulously polished to turn even the slightest glimmer into a blinding glare."
	sellprice = 33

/obj/item/clothing/mask/rogue/lordmask/triumph
	name = "ornate golden halfmask"
	desc = "An ornate halfmask of pure, glistening gold. What lies underneath to cradle the face: a besilked cushion, or cold alloys?"
	sellprice = 33

/obj/item/clothing/mask/rogue/facemask/goldmask/triumph
	name = "ornate golden mask"
	desc = "An ornate mask of pure, glistening gold. If you have no face to call your own, then can you truly call yourself humen at all?"
	sellprice = 77
	smeltresult = /obj/item/clothing/mask/rogue/lordmask/triumph

/obj/item/clothing/mask/rogue/facemask/goldmaskc/triumph
	name = "ornate golden mask"
	desc = "An ornate mask of pure, glistening gold. If you have no face to call your own, then can you truly call yourself humen at all?"
	sellprice = 77
	smeltresult = /obj/item/clothing/mask/rogue/lordmask/triumph

/obj/item/clothing/head/roguetown/grenzelhofthat/triumph
	name = "grenzelhoft tellerbarret"
	desc = "The latest in sixteenth-century fashionwear, stitched by the finest tailors in Grenzelhoft. </br>I can fit this onto a sallet, Etruscan bascinet, or Blacksteel armet for added protection. Alternatively, I can nestle it onto my helmet's cosmetic inventory."
	max_integrity = ARMOR_INT_HELMET_CLOTH
	armor = null
	resistance_flags = FLAMMABLE
	color = "#007fff"
	detail_color = "#FFFFFF"
	altdetail_color = "#007fff"

/obj/item/clothing/head/roguetown/grenzelhofthat/triumph/attack_right(mob/user)
	..()
	if(!picked)
		var/choice = tgui_input_list(user, "Choose a color.", "Grenzelhoft colors", COLOR_MAP)
		var/playerchoice = COLOR_MAP[choice]
		picked = TRUE
		detail_color = playerchoice
		detail_tag = "_detail"
		update_icon()
		if(loc == user && ishuman(user))
			var/mob/living/carbon/H = user
			H.update_inv_head()

/obj/item/clothing/head/roguetown/grenzelhofthat/triumph/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/grenzelhofthat/triumph/update_icon()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/pic = mutable_appearance(icon, "[icon_state][detail_tag]")
		pic.appearance_flags = RESET_COLOR
		if(get_detail_color())
			pic.color = get_detail_color()
		add_overlay(pic)

	if(get_altdetail_tag())
		var/mutable_appearance/pic2 = mutable_appearance(icon, "[icon_state][altdetail_tag]")
		pic2.appearance_flags = RESET_COLOR
		if(get_altdetail_color())
			pic2.color = get_altdetail_color()
		add_overlay(pic2)

/obj/item/reagent_containers/glass/bottle/rogue/triumphbeer
	name = "bottle of beer"
	desc = "A glass bottle with a laced cork-seal. It swishes with fizzled goodness; a cure \
	to the parched throat, a remedy to the sleepless nites, and a toast for the journey ahead."
	list_reagents = list(/datum/reagent/consumable/ethanol/beer = 50)

// Triumph-Exclusive Reskins.
	// 'Exclusive' is doing a lot of heavy lifting, here. Realistically, you can reuse most of the stuff here for regular play without issue.
	// Remember; same rules as Donator-specific items. If a weapon uses '/example', it's a one-to-one reskin. If not, it's a replacement.
/obj/item/rogueweapon/example
	gripsprite = TRUE

/obj/item/rogueweapon/example/valorian_sword
	name = "valorian sword"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A modest take on a mythical design, hailing from the forges of \
	Rockhill. It feels right at home, in the palm of your hand."
	icon_state = "iswordalt"
	sheathe_icon = "iswordalt"

/obj/item/rogueweapon/example/valorian_broadsword
	name = "valorian broadsword"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and well-balanced weapon. The broadsword - better known as a 'hand-and-a-halfer' - has dutifully served the \
	swordsmen of Psydonia in their clashes against man-and-monster alike since time immemmorial. The edge glimmers with purpose."
	icon_state = "longsword_rockhillalt"
	bigboy = TRUE

/obj/item/rogueweapon/example/valorian_greatsword
	name = "valorian claymore"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A massive two-handed sword, wieldable by only the strongest of Psydonia's children. One swing could surely cleave \
	even the mightiest foes in twain - not even a horde's might could hope to stop you, now!"
	icon_state = "longsword_rockhillg"
	bigboy = TRUE

/obj/item/rogueweapon/example/kaskara
	name = "kaskara"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A heavier arming sword that's popular amongst the southern reaches of Psydonia. The Lakkarians were the first to lovingly assemble \
	its design, the Naledians were the first to bristle their armies with its blade, and the Ranesheni were the first to make a killing off its exports."
	icon_state = "kaskara"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/example/ida
	name = "ida"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A heavier alternative to the 'Njora' dagger, lengthened to adopt the more rigorous labors of fighting fiends. These Naledic-Lakkarian shortswords \
	are said to be the closest inheritors of an ancient design; of the first swords wielded by Man, in the tymes before Syon, against the ultimate evil."
	icon_state = "ida"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/sword/khanda
	name = "steel khanda"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A flat headed, double-edged straight sword hailing from Raneshen, Xylix is oft depicted wielding this blade in ancient Ranesheni murals. The Khanda been long adapted as a symbol for freedom-fighters across the nation."
	icon_state = "khanda"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/sword/iron/khanda
	name = "iron khanda"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A flat headed, double-edged straight sword hailing from Raneshen, Xylix is oft depicted wielding this blade in ancient Ranesheni murals. The Khanda been long adapted as a symbol for freedom-fighters across the nation."
	icon_state = "ikhanda"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/sword/silver/khanda
	name = "silver khanda"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A flat headed, double-edged straight sword hailing from Raneshen, Xylix is oft depicted wielding this blade in ancient Ranesheni murals. The Khanda been long adapted as a symbol for freedom-fighters across the nation."
	icon_state = "silver_khanda"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/sword/bronze/khanda
	name = "bronze khanda"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A flat headed, double-edged straight sword hailing from Raneshen, Xylix is oft depicted wielding this blade in ancient Ranesheni murals. The Khanda been long adapted as a symbol for freedom-fighters across the nation."
	icon_state = "bronze_khanda"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/example/hwi
	name = "hwi"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "A cleaving sword with a wide crossguard, curled to protect the wielder's knuckles against harm. Like many weapons hailing from Psydonia's southern \
	reaches, so too does this one incorporate a sense of ornamentality into the blade. Pieces of metal have been meticulously punched out of the inner spine's \
	curve, in order to mimic the guise of a gazing saiga."
	icon_state = "hwi"
	sheathe_icon = "cutlass"

/obj/item/rogueweapon/example/ngombe
	name = "ngombe"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "At the height of Naledian indulgance, it was an executioner's honor; a hooked edge, sharp enough to sever a fogbeast's head from its neck without \
	qualm. Ever since the collapse, however, it has lost all ornamentality. Amongst the sands, it now lyves as a weapon without purpose, wielded for a war without reason."
	icon_state = "ngombe"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/example/ada
	name = "ada"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "Before heraldry was woven into parchment, it was forged into steel. As per ancient traditions, the most important facets of a family would be meticulously \
	pounded into the surface of a heirloom's blade; such was to ensure that the millennial descendants of its wielder would never lose the truths of their bloodline."
	icon_state = "ada"
	sheathe_icon = "sbroadsword"

/obj/item/rogueweapon/example/sengese
	name = "sengese"
	icon = 'icons/roguetown/weapons/melee/swords32.dmi'
	desc = "Hooked swords like these have always been archaic in nature, seldom-favorable for the fields of fire. Then again, even the dullest blade can be turned into \
	a lethal implement, if entrusted to the hands of a wielder whose skill in swordsmanship lays unmatched."
	icon_state = "sengese"
	sheathe_icon = "sgeneric"

/obj/item/rogueweapon/example/clericsword
	name = "anointed longsword"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A cleric's longsword, adorned with a blade of cold iron and blessed to smite evil. Though this blessed alloy lacks the strength to \
	sunder those who bare greater curses, it nevertheless channels enough power to dispel the lesser curses of mindless fiends-and-foes. </br>'Strike \
	true, my child, for thy blade is thine God..'"
	icon_state = "crusaderlongsword"
	sheathe_icon = "crusaderlongsword"
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/triumph
	name = "valorian longsword"
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This particular variant has a stouter crossguard and wider blade; a prevaling design \
	from the preceding century, oft-mantled in the homes of now-retired adventurers."
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'	//Framework for Triumph-purchasable longswords.
	icon_state = "longsword_triumph"

/obj/item/rogueweapon/sword/long/triumph/rockhill
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This particular variant has a narrow crossguard and lengthened blade; the proportions \
	of an ancient hero's claymore, resurrected through modern smithing techniques."
	icon_state = "longsword_rockhill"
	sheathe_icon = "gensword"

/obj/item/rogueweapon/sword/long/exe/rockhill //Alternate version of the Executioner Sword.
	name = "valorian claymore"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This sharp-edged variant has a narrow crossguard and lengthened blade; the proportions \
	of an ancient hero's claymore, resurrected through modern smithing techniques."
	icon_state = "longsword_rockhill"

/obj/item/rogueweapon/sword/long/triumph/sabreguard
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This particular variant has a curved crossguard and stouter blade; hallmarks of nobility, \
	whether professed atop a saiga or against a villain's edge."
	icon_state = "longsword_sabreguard"
	sheathe_icon = "cutlass"

/obj/item/rogueweapon/sword/long/kriegmesser/sabreguard
	name = "valorian greatsabre"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This broad-edged variant has a curved crossguard and stouter blade; hallmarks of nobility, \
	whether professed atop a saiga or against a villain's edge."
	icon_state = "longsword_sabreguard"
	sheathe_icon = "cutlass"

/obj/item/rogueweapon/sword/long/triumph/wideguard
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This particular variant has a widened crossguard, adored by lightly-armored mercenaries \
	who cannot afford to leave a single riposte without interception."
	icon_state = "longsword_wideguard"
	sheathe_icon = "opsysword"

/obj/item/rogueweapon/sword/rapier/wideguard //Alternate variant for the Rapier.
	name = "valorian greatrapier"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This well-honed variant has a widened crossguard, adored by lightly-armored mercenaries \
	who cannot afford to leave a single riposte without interception."
	icon_state = "longsword_wideguard"
	sheathe_icon = "opsysword"

/obj/item/rogueweapon/sword/long/triumph/psycrucifix
	name = "valorian psycrucific longsword"
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This particular variant has a psycruciformed crossguard; a masterwork, held in silent \
	reverence by those who've vowed to never forget the ultimate sacrifice."
	icon_state = "longsword_psycrucifix"
	sheathe_icon = "opsysword"

/obj/item/rogueweapon/sword/long/psysword/psycrucifix //Alternate variant for the Psydonic Longswords.
	name = "valorian silver longsword"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This silvered variant has a psycruciformed crossguard; a masterwork, held in silent \
	reverence by those who've vowed to never forget the ultimate sacrifice."
	icon_state = "longsword_psycrucifix"
	sheathe_icon = "opsysword"

/obj/item/rogueweapon/sword/long/oldpsysword/psycrucifix //Alternate variant for the Old Psydonic Longswords.
	name = "valorian psycrucific longsword"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	desc = "A lethal and perfectly balanced weapon, the longsword is the protagonist of endless tales and myths \
	all across Psydonia. This silvered variant has a psycruciformed crossguard; a masterwork, held in silent \
	reverence by those who've vowed to never forget the ultimate sacrifice."
	icon_state = "longsword_psycrucifix"
	sheathe_icon = "opsysword"

/obj/item/rogueweapon/estoc/triumph //Alternate variants for the Estoc series.
	name = "azurian estoc"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	icon_state = "estoc_triumph"
	desc = "A deviation from the traditional longsword, meant to pierce maille or find the gaps in an \
	opponent's plate armor. This edgeless blade is almost exclusively half-sworded on foot, or as a lance \
	from saigaback. Wrapped around the grip is a roll of leather, dyed in Azuria's stormier hues; an unfetterable \
	connection to the Peak's history."
	bigboy = TRUE

/obj/item/rogueweapon/sword/long/ap/triumph //Alternate variants for the Estoc series.
	name = "kriegstecher"
	icon = 'icons/roguetown/weapons/melee/swords64.dmi'
	icon_state = "aplongsword_triumph"
	sheathe_icon = "aplongsword"
	desc = "A sword possessed of a quite long and tapered blade that is intended to be thrust between the \
	gaps in an opponent's armor. These are often produced without a cutting edge, especially in munitions grade \
	examples as weary armorers try and prevent their levies from dulling swords on chopping firewood."
	bigboy = TRUE

/obj/item/rogueweapon/mace/warhammer/steel/shishpar
	name = "steel shishpar"
	desc = "A heavy steel mace with a sword-like handle, fashioned for the hands of Lakkarian shieldbearers. The weight makes it \
	a little hard to wield, but it nevertheless remains capable of delivering devastating blows."
	icon_state = "shishpar"

/obj/item/rogueweapon/mace/warhammer/shishpar
	name = "shishpar"
	desc = "A heavy mace with a sword-like handle, exported by Lakkaria and oft-wielded by Naledian clerics. The weight makes it \
	a little hard to wield, but it nevertheless remains capable of delivering devastating blows."
	icon_state = "ishishpar"

/obj/item/rogueweapon/mace/steel/rungu
	name = "steel rungu"
	desc = "A steel craning mace from the southern reaches of Psydonia, following an ancient design that has survived for \
	centuries-hence. Many-a-fool have been humbled by a fact it professes the most: steel does not discriminate."
	icon_state = "rungu"

/obj/item/rogueweapon/mace/rungu
	name = "rungu"
	desc = "A craning mace from the southern reaches of Psydonia, following an ancient design that has survived for centuries-hence."
	icon_state = "irungu"

/obj/item/rogueweapon/mace/steel/silver/rungu
	name = "silver rungu"
	desc = "A silver craning mace from the southern reaches of Psydonia, following an ancient design that has survived \
	for centuries-hence. It is cherished by the clerics of Lakkari, Naledi, and Raneshen."
	icon_state = "silverrungu"

/obj/item/rogueweapon/huntingknife/combat/iron/kris
	name = "kris"
	desc = "A large dagger with a unique, flame-shaped blade. Ancient yet elegant, with a purportedly dark \
	purpose; to turn the tip of the Archdevil's own designs against itself."
	icon_state = "ikris"
	sheathe_icon = "idagger"

/obj/item/rogueweapon/huntingknife/combat/kris
	name = "steel kris"
	desc = "A large steel dagger with a unique, flame-shaped blade. It is coveted as a ceremonial tool by Astratan \
	priests and clerics, especially during rites of sacrifice; symbolically, of course."
	icon_state = "kris"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/idagger/kris
	name = "kris"
	desc = "A large dagger with a unique, flame-shaped blade. Ancient yet elegant, with a purportedly dark \
	purpose; to turn the tip of the Archdevil's own designs against itself."
	icon_state = "ikris"
	sheathe_icon = "idagger"

/obj/item/rogueweapon/huntingknife/idagger/steel/kris
	name = "steel kris"
	desc = "A large steel dagger with a unique, flame-shaped blade. It is coveted as a ceremonial tool by Astratan \
	priests and clerics, especially during rites of sacrifice; symbolically, of course."
	icon_state = "kris"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/idagger/steel/njora
	name = "steel njora"
	desc = "A guardless dagger with a unique, leaf-shaped blade. As the mythos goes, the Lakkarians were the \
	first non-dwarven overdwellers to solve the riddle of steel; a solution passed down to their Naledian cousins."
	icon_state = "njora"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/idagger/njora
	name = "njora"
	desc = "A guardless dagger with a unique, leaf-shaped blade. Beloved by the peasantry and professional soldiers of \
	Lakkaria, this ancient-yet-elegant knife excels at both attending to labors and languishing foes."
	icon_state = "injora"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/combat/njora
	name = "steel mjora"
	desc = "A guardless dagger with a unique, leaf-shaped blade. As the mythos goes, the Lakkarians were the first \
	non-dwarven overdwellers to solve the riddle of steel; a solution passed down to their Naledian cousins."
	icon_state = "njora"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/njora
	name = "njora"
	desc = "A guardless dagger with a unique, leaf-shaped blade. Beloved by the peasantry and professional soldiers \
	of Lakkaria, this ancient-yet-elegant knife excels at both attending to labors and languishing foes."
	icon_state = "injora"
	sheathe_icon = "sdagger"

/obj/item/rogueweapon/huntingknife/idagger/triumph_classic
	icon_state = "kavrick_idagger"
	sheathe_icon = "kavrick_idagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/huntingknife/idagger/steel/triumph_classic
	icon_state = "kavrick_sdagger"
	sheathe_icon = "kavrick_sdagger"
	icon = 'icons/roguetown/weapons/special/donator32.dmi'

/obj/item/rogueweapon/whip/triumph
	name = "alloy-tipped whip"
	desc = "'When there's a whip, there's a way!'"
	icon_state = "whip_iron"

/obj/item/rogueweapon/whip/bronze/triumph
	name = "bronze-tipped whip"
	desc = "'A man chooses; a slave obeys! Now, would you kindly.. ?'"
	icon_state = "whip_bronze"

/obj/item/rogueweapon/whip/silver/triumph
	name = "silver-tipped whip"
	desc = "'What is a man, but a miserable pile of secrets? But enough talk - have at you!'"
	icon_state = "whip_steel"

/obj/item/rogueweapon/whip/blacksteel/triumph
	name = "blacksteel-tipped whip"
	desc = "'Dance with me, my friend. Hear how the crowd adores you!'"
	icon_state = "whip_blacksteel"

/obj/item/rogueweapon/whip/urumi
	name = "iron urumi"
	desc = "A bladed elven whip-sword that originated off of the western coast of Raneshen. It is exceptionally deadly in trained hands, one must be careful not to slice off their own fingers when wielding this."
	icon_state = "iurumi"

/obj/item/rogueweapon/whip/bronze/urumi
	name = "bronze urumi"
	desc = "A twinbladed elven whip-sword that originated off of the western coast of Raneshen. It is exceptionally deadly in trained hands, one must be careful not to slice off their own fingers when wielding this."
	icon_state = "burumi"

/obj/item/rogueweapon/whip/silver/urumi
	name = "ornate silver urumi"
	desc = "An ornate, twinbladed elven whip-sword that originated near the western coast of Raneshen. It is exceptionally deadly in trained hands, one must be careful not to slice off their own fingers when wielding this."
	icon_state = "dec_urumi"

/obj/item/rogueweapon/whip/blacksteel/urumi
	name = "blacksteel urumi"
	desc = "A shimmering, twinbladed elven whip-sword that originated near the western coast of Raneshen. It is exceptionally deadly in trained hands, one must be careful not to slice off their own fingers when wielding this."
	icon_state = "bs_urumi"

/obj/item/rogueweapon/katar/pata
	name = "steel pata"
	desc = "Originating from the Eastern Underdark, this fusion of gauntlet and dagger is rare to see on the surfaces of Psydonia. It's usually wielded by either the most eccentric or wealthy of martial artists."
	icon_state = "pata_steel"

/obj/item/rogueweapon/katar/pata/bronze
	name = "bronze pata"
	desc = "Originating from the Eastern Underdark, this fusion of gauntlet and dagger is rare to see on the surfaces of Psydonia. It's usually wielded by either the most eccentric or wealthy of martial artists."
	icon_state = "pata_bronze"

/obj/item/rogueweapon/katar/pata/silver
	name = "ornate silver pata"
	desc = "Originating from the Eastern Underdark, this fusion of gauntlet and dagger is rare to see on the surfaces of Psydonia. It's usually wielded by either the most eccentric or wealthy of martial artists."
	icon_state = "pata_silver"

/obj/item/rogueweapon/stoneaxe/woodcut/triumph
	name = "valorian axe"
	icon_state = "axelegacy"
	desc = "'Through thick-and-thin, I have never failed you. May we trounce through the Terrorbog, one last time, before Astrata's glare vanishes 'neath the horizon?'"

/obj/item/rogueweapon/stoneaxe/handaxe/triumph
	name = "valorian hatchet"
	icon_state = "hatchetlegacy"
	desc = "'What is that rag for, anyways?'"

/obj/item/rogueweapon/sword/long/psysword/triumph_slim
	icon_state = "slimpsysword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/sword/long/oldpsysword/triumph_slim
	icon_state = "slimopsysword"
	icon = 'icons/roguetown/weapons/special/donator64.dmi'

/obj/item/rogueweapon/stoneaxe/woodcut/triumph_doublehead
	name = "double-headed axe"
	desc = "'For Karl!'"
	icon_state = "axedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/woodcut/bronze/triumph
	name = "double-headed bronze axe"
	desc = "'Give them nothing.. but take from them, EVERYTHING!'"
	icon_state = "bronzeaxedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/woodcut/steel/triumph
	name = "double-headed steel axe"
	desc = "'Last man alive, lock the doors!'"
	icon_state = "saxedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/battle/triumph
	name = "double-headed battle axe"
	desc = "'Never thought I'd die side-by-side wi' an elve.' </br>'How about with a friend?' </br>'Aye, I coul' do that.'"
	icon_state = "battleaxedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/woodcut/silver/triumph
	name = "double-headed silver axe"
	desc = "'I'll swallow your soul, I'll swallow your soul!' </br>'Swallow this.'"
	icon_state = "silveraxedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/battle/psyaxe/triumph
	name = "double-headed psydonic axe"
	desc = "'Hail to the king, baby.'"
	icon_state = "psyaxedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/rogueweapon/stoneaxe/battle/blacksteel/triumph
	name = "double-headed blacksteel axe"
	desc = "'Get away from them, you bitch!'"
	icon_state = "bs_axedouble"
	swingsound = BLADEWOOSH_HUGE

/obj/item/clothing/suit/roguetown/armor/leather/cuirass/triumph
	name = "leather cuirass"
	icon_state = "legacyleather"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/triumph
	name = "leather armor"
	icon_state = "legacyroguearmor"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/triumph
	name = "hardened leather coat"
	icon_state = "legacyroguearmor_coat"
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/triumph_padded
	name = "padded leather armor"
	icon_state = "pleather"
	detail_tag = "_detail"
	detail_color = null
	boobed_detail = FALSE
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/cuirass/triumph_padded
	name = "padded leather cuirass"
	icon_state = "pleather"
	detail_tag = "_detail"
	detail_color = null
	boobed_detail = FALSE
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/studded/triumph_padded
	name = "padded studded leather armor"
	icon_state = "pleather"
	detail_tag = "_detail"
	detail_color = null
	boobed_detail = FALSE
	color = null

/obj/item/clothing/suit/roguetown/armor/leather/heavy/triumph_padded
	name = "padded hardened leather armor"
	icon_state = "pleather"
	detail_tag = "_detail"
	detail_color = null
	boobed_detail = FALSE
	color = null

/obj/item/clothing/suit/roguetown/shirt/fancyjacket/triumph_padded
	name = "dark jacket"
	desc = "A soft jacket of dark leather. All of the swagger, none of the protection."
	icon_state = "dark_jacket"
	slot_flags = ITEM_SLOT_SHIRT|ITEM_SLOT_ARMOR
	sleeved_detail = FALSE

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/triumph
	name = "aged iron breastplate"
	desc = "An aged iron cuirass. It looks to've been hewn from the same kind of low-quality iron that's traditionally reserved for \
	cookware, long ago. Despite its ignoble origins, this cuirass has clearly outlived most of its far-more-expensive compatriots. Maybe \
	there is some truth in the old adage of 'keeping it simple, stupid'."
	icon_state = "legacyibreastplate"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/legacy
	name = "valorian cuirass"
	desc = "A steel cuirass. Do you still remember the first time you tasted blood; that sanguine succor, dribbling from a busted lip?"
	icon_state = "legacycuirass"
	item_state = "legacycuirass"

/obj/item/clothing/suit/roguetown/armor/plate/legacy
	name = "valorian half-plate"
	desc = "A padded steel cuirass, 'adventurer-fitted' with a pair of pauldrons. Before you is your weapon; when was the last time \
	you had ever thought without its presence?"
	icon_state = "legacyhalfplate"
	item_state = "legacyhalfplate"

/obj/item/clothing/suit/roguetown/armor/plate/full/legacy
	name = "valorian plate armor"
	desc = "A complete set of steel plate armor, fitted with tassets and bracers for additional coverage. When the kingdom comes \
	crashing down, will you deliver its people from evil; or will you be the one to string up 'pon the pyre?"
	icon_state = "legacyplate"
	item_state = "legacyplate"

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/legacy
	name = "valorian fluted plate armor"
	desc = "A resplendent set of steel plate armor, decorated with silver flutings. Blessed dreamer, accursed heathen, lowly \
	fool; the curtain call is a mere heartbeat away. Are you ready for one last dance, before midnight calls?"
	icon_state = "legacyornateplate"
	item_state = "legacyornateplate"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/iron/legacy
	name = "valorian iron breastplate"
	desc = "An iron cuirass. Where everyone else perished, you persevered; with every broken bone, did you still swear that you lyved?"
	icon_state = "ilegacycuirass"

/obj/item/clothing/suit/roguetown/armor/plate/iron/legacy
	name = "valorian iron half-plate"
	desc = "An padded iron cuirass, fitted with tassets for additional coverage. Will you let your past command the absolute fate of what \
	is yet to come?"
	icon_state = "ilegacytassetplate"

/obj/item/clothing/suit/roguetown/armor/plate/full/iron/legacy
	name = "valorian iron plate armor"
	desc = "A complete set of iron plate armor, fitted with tassets and bracers for additional coverage. Ask yourself one last question, before \
	you twist the blade; is humenity still worth saving?"
	icon_state = "ilegacyplate"

/obj/item/clothing/head/roguetown/helmet/kettle/legacy
	name = "valorian kettle helmet"
	desc = "A steel helmet which protects the top and sides of the head. Will you stand fast when the time to fight for your God and your Kingdom arise?"
	icon_state = "kettleclassic"

/obj/item/clothing/head/roguetown/helmet/sallet/legacy
	name = "valorian sallet"
	icon_state = "salletclassic"
	desc = "A steel helmet which covers most of the head, offering superior coverage to the kettle helmet. Will you ever know what meal will be your last, before your heart falls still?"

/obj/item/clothing/head/roguetown/helmet/sallet/visored/legacy
	name = "valorian visored sallet"
	desc = "A steel 'sallet'-styled helmet with an adjustable visor. Where do your loyalties lie; with thine Kingdom, or with thine God?"
	icon_state = "salletclassic_visor"

/obj/item/clothing/head/roguetown/helmet/kettle/iron/legacy
	name = "valorian iron kettle helmet"
	desc = "An iron helmet which protects the top and sides of the head. What can you do, when all you have are bows and arrows against the lightning?"
	icon_state = "ikettleclassic"

/obj/item/clothing/head/roguetown/helmet/sallet/iron/legacy
	name = "valorian iron sallet"
	icon_state = "isalletclassic"
	desc = "An iron helmet which covers most of the head, offering superior coverage to the kettle helmet. March to the cadence, follow your betters into death; but why?"

/obj/item/clothing/head/roguetown/helmet/sallet/visored/iron/legacy
	name = "valorian iron visored sallet"
	desc = "An iron 'sallet'-styled helmet with an adjustable visor. What will they remember of you, once the dust has settled?"
	icon_state = "isalletclassic_visor"

/obj/item/clothing/head/roguetown/helmet/skullcap/old
	name = "aged skull cap"
	desc = "An aged helmet which covers the top of the head."
	icon_state = "skullcapold"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/triumph_slim
	icon_state = "ornatecuirassslim"
	item_state = "ornatecuirassslim"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/fencer/triumph_slim
	icon_state = "ornatechestplateslim"
	item_state = "ornatechestplateslim"

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/triumph_slim
	icon_state = "cuirassslim"
	item_state = "cuirassslim"

/obj/item/clothing/suit/roguetown/armor/plate/triumph_slim
	icon_state = "halfplateslim"
	item_state = "halfplateslim"

/obj/item/clothing/suit/roguetown/armor/plate/full/triumph_slim
	icon_state = "plateslim"
	item_state = "plateslim"

/obj/item/clothing/suit/roguetown/armor/plate/fluted/triumph_slim
	icon_state = "ornatehalfplateslim"
	item_state = "ornatehalfplateslim"

/obj/item/clothing/suit/roguetown/armor/plate/full/fluted/triumph_slim
	icon_state = "ornateplateslim"
	item_state = "ornateplateslim"

/obj/item/clothing/cloak/rangercloak
	name = "ranger cloak"
	desc = "A traditionally elven cloak said to help blend in with the woods."
	icon_state = "ranger"
	item_state = "ranger"
	alternate_worn_layer = CLOAK_BEHIND_LAYER
	slot_flags = ITEM_SLOT_BACK_R|ITEM_SLOT_CLOAK
	sleeved = 'icons/roguetown/clothing/onmob/cloaks.dmi'
	sleevetype = "shirt"
	nodismemsleeves = TRUE
	inhand_mod = TRUE
	resistance_flags = FIRE_PROOF

/obj/item/clothing/cloak/rangercloak/gray
	name = "cloth ranger cloak"
	desc = "A traditionally elven cloak said to help blend in with the shadows."
	icon_state = "ranger_gray"
	item_state = "ranger_gray"

/obj/item/clothing/head/roguetown/helmet/heavy/bucket/crusader/triumph
	name = "valorian beak helmet"
	desc = "All it takes is the will of one to change the world; be it for the better or worse."
	icon_state = "classicbeakhelm"
	item_state = "classicbeakhelm"

/obj/item/clothing/head/roguetown/helmet/heavy/ravoxhelm/triumph
	name = "valorian beak helmet"
	desc = "All it takes is the will of one to change the world; be it for the better or worse."
	icon_state = "classicbeakhelm"
	item_state = "classicbeakhelm"

/obj/item/rogueweapon/mace/cudgel/psy/triumph_classic
	icon_state = "psyflangedcudgel"

/obj/item/rogueweapon/mace/cudgel/psy/old/triumph_classic
	icon_state = "opsyflangedcudgel"

/obj/item/clothing/suit/roguetown/armor/brigandine/heavy/triumph
	name = "brigandine with plate"
	desc = "A brigandine cuirass covered with an additional layer of plate armor. </br><i>'Henry's \
	come to see us!'</i>"
	icon_state = "heavybrig"

/obj/item/rogueweapon/spellbook/enduring_codex
	name = "\improper The Enduring Codex"
	desc = "A war scholar's codex in the Naledian manner, its pages crowded with marginalia, diagrams and battlefield notes. Well kept, and carried in the name of Psydon's knowledge."
	icon = 'icons/obj/items/triumph_tomes.dmi'
	icon_state = "spellbookten_0"
	base_icon_state = "spellbookten"
	base_implement_name = null // keeps its proper name through tier upgrades and attunement glow
	picked = TRUE // design already chosen, so right-click only opens and closes it

/obj/item/rogueweapon/spellbook/greater/enduring_codex
	name = "\improper The Enduring Codex"
	desc = "A Naledian war scholar's codex, kept in the name of Psydon's knowledge and handed down through more owners than its margins have room for. It is well kept for its years. The newest notes are in a careful, hurried hand, and the oldest have been written over so many times that they can only be read with the page tilted to the light."
	icon = 'icons/obj/items/triumph_tomes.dmi'
	icon_state = "spellbookten_0"
	base_icon_state = "spellbookten"
	base_implement_name = null
	picked = TRUE

/obj/item/rogueweapon/spellbook/grand/enduring_codex
	name = "\improper The Enduring Codex"
	desc = "A Naledian war scholar's codex, kept in the name of Psydon's knowledge and handed down through more owners than its margins have room for. It is well kept for its years. The newest notes are in a careful, hurried hand, and the oldest have been written over so many times that they can only be read with the page tilted to the light."
	icon = 'icons/obj/items/triumph_tomes.dmi'
	icon_state = "spellbookten_0"
	base_icon_state = "spellbookten"
	base_implement_name = null
	picked = TRUE
