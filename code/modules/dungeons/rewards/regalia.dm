/obj/item/clothing/head/roguetown/nyle/consortcrown/artifact
	name = "crown of Heartfelt"
	desc = "A gem-encrusted Crown that belonged to the last independent Duke of Heartfelt - Budic III. The primary setpiece, a gigantic shimmering Naledian dorpel, was removed and is now part of the Azurian crown. Everything else remains, including its exquisitely forged golden circlet, every other inset crown, and its engravings. On the front engraved in Old Arwinni \"King of the Arwinni, Protector of the Southern Realms\". And engraved on the inside, in Elvish, \"Son of Dendor, Blessed of Astrata, Rider of the White Stag\". On its front, a plate with a white stag springing, a person holding a lance."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/clothing/head/roguetown/nyle/consortcrown/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/ring/signet/artifact
	name = "signet ring of 1315"
	desc = "The Great Writ of 1315 and the Golden Bull of Kingsfield were the greatest legal documents signed in the history of Azuria, so some believe. And the same signet ring was pressed into both documents by the Duke reigning at the time. Since then, it has been kept in the safekeeping of the Ducal vault in memory of the most significant, foundational event for the modern Grand Duchy."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_REGALIA

/obj/item/clothing/ring/signet/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/book/rogue/bibble/artifact
	name = "illuminated Verses and Acts of the Ten: 415 AP"
	desc = "Rumors say this is one of the first and only original copies of the Verses and Acts of the Ten, at a time where the worship of Psydon was giving way to the Ten in Tarichea. Despite its age, the book has kept remarkably well without any damage, and emits a slight golden glow. Its verses seem remarkably accurate."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/book/rogue/bibble/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/handheld_bell/artifact
	name = "lost bell of the Church of the Arwinni"
	desc = "None know how'd this end up here, but this bell was forged in 1114 out of well-made bronze for the Church of the Arwinni, the main cathedral of the city of Heartfelt and once a rival church to the Church of Azuria for power. It was lost during the chaos that preceded the fall of Heartfelt in 1210."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_YELLOW
	artifact_tag = ARTIFACT_TAG_SACRED

/obj/item/handheld_bell/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/forgeable/gold/urn/artifact
	name = "burial urn of Eadbirga the Great"
	desc = "This golden urn is said to have contained the ashes of Eadbirga, whom by some rumors was cremated. To complicate the matters, some believe she is buried in the Royal crypt which has never been opened to public access. The Church believes her to be one of the most important patrons of the Azurian Church, and a founder almost on par with Alwyn the Hermit in terms of importance. And thus whoever gets to keep the urn is a point of contention. Provided some third party has not stolen it, that is."
	obj_flags = NONE
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/forgeable/gold/urn/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/forgeable/gold/talisman/artifact
	name = "blessed talisman of Aethelwine I"
	desc = "Although Aethelwine I reigned only two yil before his untimely death, and he never lived to see the return of his envoy sent to Grenzelhoft, the Pope gave him and his Church his blessings and sent him a sacred talisman to ward off evils as a gift. As Aethelwine II was in grief, the talisman was never worn but instead kept in the royal vault as a keepsake. The Church also has a profound interest in this relic, since it is considered one of the symbols that the Grenzelhoftian Church recognizes them as one of their own equals."
	obj_flags = NONE
	slot_flags = ITEM_SLOT_HIP
	sellprice = ARTIFACT_SELLPRICE
	artifact_glow = ARTIFACT_GLOW_YELLOW
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA
	var/active_item = FALSE

/obj/item/forgeable/gold/talisman/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/forgeable/gold/talisman/artifact/equipped(mob/living/user, slot)
	. = ..()
	if(active_item || (slot != SLOT_BELT_L && slot != SLOT_BELT_R))
		return
	active_item = TRUE
	user.change_stat(STATKEY_LCK, AETHELWINE_TALISMAN_FORTUNE)

/obj/item/forgeable/gold/talisman/artifact/dropped(mob/living/user)
	. = ..()
	if(!active_item)
		return
	active_item = FALSE
	user.change_stat(STATKEY_LCK, -AETHELWINE_TALISMAN_FORTUNE)

/obj/item/clothing/head/roguetown/circlet/artifact
	name = "coronation circlet"
	desc = "This circlet is used by the Bishop to coronate every new Duke, and is said to have been forged in 1050, shortly after the reign of the first Duchess of Azuria. Both the Duke and Church desire to keep it as theirs."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/head/roguetown/circlet/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/cloak/stole/bishop/artifact
	name = "stole of Alwyn the Hermit"
	desc = "This stole was worn by Alwyn the Hermit when he coronated Aethelwine II, and is a valued relic."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/cloak/stole/bishop/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/neck/roguetown/psicross/astrata/g/artifact
	name = "Eadbirga's amulet of Astrata"
	desc = "This amulet was worn by Eadbirga the Great, and is a sign of her personal devotion to the order that upholds this land."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/neck/roguetown/psicross/astrata/g/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/cloak/lordcloak/artifact
	name = "coronation mantle of Even I"
	desc = "This cloak was worn at the formal union of Azuria and Heartfelt, and was blessed by the heads of both Churches at the time. It is considered a very important relic."
	detail_color = CLOTHING_WHITE
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/cloak/lordcloak/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/clothing/cloak/lordcloak/artifact/lordcolor(primary, secondary)
	return

/obj/item/clothing/mask/rogue/facemask/goldmask/artifact
	name = "death mask of Hael I"
	desc = "This death mask was cast by the Church of Azuria for the funeral of Hael I, one of the greatest Dukes in Azurian history."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/mask/rogue/facemask/goldmask/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/reagent_containers/glass/carafe/gold/artifact
	name = "anointing carafe"
	desc = "This carafe was forged to purify the water of Syon's Hallow, to avoid killing anyone when it is used for anointing, a fate that befalls any pilgrim who attempts a dip in the pool at the center of the island. It is a very important artifact, as otherwise countless Bishops and Dukes would've died from the unknown Syonic diseases."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/reagent_containers/glass/carafe/gold/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogue/painting/queen/artifact
	name = "icon of Eadbirga the Great"
	desc = "A portrait that was commissioned by the Church, portraying Eadbirga as a devout ruler with her hands clasped together, and a sun and moon behind her to show her blessings. On the right edge of the frame - waves to represent Abyssor, and on the left edge, vines to represent Dendor. Ravox's image is represented by a mace hanging from her belt. The other half of the Ten are not represented, for even the most talented artist would have trouble cramming in ten motifs at once."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/rogue/painting/queen/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/rogue/painting/queen/artifact/attack_turf(turf/T, mob/living/user)
	return

/obj/item/clothing/neck/roguetown/ornateamulet/artifact
	name = "reliquary pendant"
	desc = "This pendant is worn by a Duke when they are coronated, and is said to contain a relic of Alwyn. It is unknown whether it contains a fingerbone or a lock of hair."
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/clothing/neck/roguetown/ornateamulet/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)

/obj/item/forgeable/gold/tablet/artifact
	name = "tablet of the Golden Bull"
	desc = "This tablet contains the original text of the Golden Bull of 1315, and was blessed by the Bishop at the time as a symbol of the sacred oath between the Duchy and its constituent nobles."
	obj_flags = NONE
	sellprice = ARTIFACT_SELLPRICE_LOW
	artifact_glow = ARTIFACT_GLOW_GOLD
	artifact_tag = ARTIFACT_TAG_SACRED_REGALIA

/obj/item/forgeable/gold/tablet/artifact/ComponentInitialize()
	. = ..()
	AddComponent(/datum/component/artifact)
