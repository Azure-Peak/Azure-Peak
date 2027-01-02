//Donator Section

// All these items are stored in the donator_fluff.dm in the azure modular folder for simplicity.
// All should be subtypes of existing weapons/clothes/armor/gear, whatever, to avoid balance issues I guess. Idk, I'm not your boss.
	// Please make sure to NOT create a subtype of donator_x/item unless there's a parent type, else it will show up as parent loadout datum due to the implicitly defined parent

/datum/loadout_item/donator
	sort_category = "Donator"

// Donor Kits, Universal.
	// Anything that can be accessed by anyone listed as a Donator, regardless of their CKEY. Could add some of these as higher-end Triumph purchases, down the line.

/datum/loadout_item/donator/universal
	donator_unlocked = TRUE

/datum/loadout_item/donator/universal/azurosa
	name = "Gift - Azurosa Flower"
	path = /obj/item/alch/rosa/azure

/datum/loadout_item/donator/universal/ilamellard
	name = "Gift - Iron Lamellar Armor Ddecoration"
	path = /obj/item/clothing/suit/roguetown/shirt/ilamellar

/datum/loadout_item/donator/universal/blamellard
	name = "Gift - Bronze Lamellar Armor Decoration"
	path = /obj/item/clothing/suit/roguetown/shirt/blamellar

/datum/loadout_item/donator/universal/azurosa_seeds
	name = "Gift - Azurosa Flower, Seeds"
	path = /obj/item/storage/belt/rogue/pouch/azurosa_seeds

/datum/loadout_item/donator/universal/azurosa_crown
	name = "Gift - Azurosa Flowers, Crown"
	path = /obj/item/flowercrown/rosa/azure

/datum/loadout_item/donator/universal/azurosa_bouquet
	name = "Gift - Azurosa Flowers, Bouquet"
	path = /obj/item/bouquet/rosa/azure

/datum/loadout_item/donator/universal/cackledagger
	name = "Gift - Kit, Cackledagger"
	path = /obj/item/enchantingkit/cackledagger

/datum/loadout_item/donator/universal/longsword
	name = "Gift - Kit, Elegant Longsword"
	path = /obj/item/enchantingkit/weapon/donator_longsword

/datum/loadout_item/donator/universal/longsword_imbued
	name = "Gift - Kit, Imbued Longsword"
	path = /obj/item/enchantingkit/weapon/donator_imbuedlongsword

/datum/loadout_item/donator/universal/cloak_goldmaillekini
	name = "Gift - Golden Maillekini"
	path = /obj/item/clothing/cloak/donator_goldmaillekini

/datum/loadout_item/donator/universal/maille_chainkini
	name = "Gift - Kit, Maillekini"
	path = /obj/item/enchantingkit/maillekini

/datum/loadout_item/donator/universal/highheelshoes
	name = "Gift - High-Heeled Shoes"
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels

/datum/loadout_item/donator/universal/highheelshoes_gold
	name = "Gift - High-Heeled Shoes, Gold"
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_gold

/datum/loadout_item/donator/universal/highheelshoes_silver
	name = "Gift - High-Heeled Shoes, Silver"
	path = /obj/item/clothing/shoes/roguetown/simpleshoes/heels/donator_silver

/datum/loadout_item/donator/universal/elegant_armory
	name = "Gift - Kit, Elegant Armory"
	path = /obj/item/enchantingkit/donator_universal_armory

/datum/loadout_item/donator/universal/elegant_whip
	name = "Gift - Kit, Elegant Whip"
	path = /obj/item/enchantingkit/weapon/donator_universal_whips

/datum/loadout_item/donator/universal/elegant_urumi
	name = "Gift - Kit, Elegant Urumi"
	path = /obj/item/enchantingkit/weapon/donator_universal_urumi

/datum/loadout_item/donator/universal/elegant_shield
	name = "Gift - Kit, Elegant Shield"
	path = /obj/item/enchantingkit/donator_universal_shield

/datum/loadout_item/donator/universal/woadshield
	name = "Gift - Kit, Rossan Shield"
	path = /obj/item/enchantingkit/donator_woadshield

/datum/loadout_item/donator/universal/woadblade
	name = "Gift - Kit, Heirloom Woadblade"
	path = /obj/item/enchantingkit/weapon/donator_woadblade

/datum/loadout_item/donator/universal/grenzshortsword
	name = "Gift - Kit, Katzbalger Shortsword"
	path = /obj/item/enchantingkit/weapon/donator_universal_grenzshortsword

/datum/loadout_item/donator/universal/grenzrapier
	name = "Gift - Kit, Smallsword-Style Rapier"
	path = /obj/item/enchantingkit/donator_universal_grenzrapier

/datum/loadout_item/donator/universal/cuirassplackart
	name = "Gift - Kit, Armored Plackart"
	path = /obj/item/enchantingkit/plackart

/datum/loadout_item/donator/universal/sabatons
	name = "Gift - Kit, Foot Plates"
	path = /obj/item/enchantingkit/sabatons

/datum/loadout_item/donator/universal/jadehalfmask_donator
	name = "Gift - Kit, Jade Halfask"
	path = /obj/item/enchantingkit/jadehalfmask

/datum/loadout_item/donator/universal/maille_cropped
	name = "Gift - Kit, Cropped Haubergeon"
	path = /obj/item/enchantingkit/croppedhaubergeon

/datum/loadout_item/donator/universal/maille_throwback
	name = "Gift - Kit, Elven Haubergeon"
	path = /obj/item/enchantingkit/elvenchainmail

/datum/loadout_item/donator/universal/cuirass_heartplate
	name = "Gift - Kit, Heartplate"
	path = /obj/item/enchantingkit/heartplate

/datum/loadout_item/donator/universal/armor_gothic_iron
	name = "Gift - Kit, Gothic Iron Armor"
	path = /obj/item/enchantingkit/gothicironarmor

/datum/loadout_item/donator/universal/armor_gothic_steel
	name = "Gift - Kit, Gothic Steel Armor"
	path = /obj/item/enchantingkit/gothicsteelarmor

/datum/loadout_item/donator/universal/armor_gothic_burgeonet
	name = "Gift - Kit, Gothic Burgeonet"
	path = /obj/item/enchantingkit/gothicburgeonet

/datum/loadout_item/donator/universal/armor_gothic_ornate
	name = "Gift - Kit, Gothic Fluted Armor"
	path = /obj/item/enchantingkit/gothicornatecuirass

/datum/loadout_item/donator/universal/armor_gothic_psydonic
	name = "Gift - Kit, Gothic Psydonic Cuirass"
	path = /obj/item/enchantingkit/gothicpsydoniccuirass

/datum/loadout_item/donator/universal/armor_gothic_sallet
	name = "Gift - Kit, Gothic Sallet"
	path = /obj/item/enchantingkit/gothicsallet

/datum/loadout_item/donator/universal/cuirass_throwback
	name = "Gift - Kit, Heroic Leather Cuirass"
	path = /obj/item/enchantingkit/heroicleathercuirass

/datum/loadout_item/donator/universal/armor_triheartfelt
	name = "Gift - Kit, Azurian Plate Armor"
	path = /obj/item/enchantingkit/triheartfelt

/datum/loadout_item/donator/universal/headpiece_decoration
	name = "Gift - Oathtaker's Orle"
	path = /obj/item/clothing/head/roguetown/decoration/orle

/datum/loadout_item/donator/universal/headpiece_oathkeeperdeclone
	name = "Gift - Oathtaker's Decoration, Standalone"
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper/crest

/datum/loadout_item/donator/universal/cloak_oathkeeperlong
	name = "Gift - Oathtaker's Noble Longcoat"
	path = /obj/item/clothing/cloak/tabard/stabard/surcoat/donator_oathkeeper

/datum/loadout_item/donator/universal/cloak_oathkeepershort
	name = "Gift - Oathtaker's Noble Shortcoat"
	path = /obj/item/clothing/cloak/tabard/stabard/donator_oathkeeper

/datum/loadout_item/donator/universal/headpiece_oathkeeperdec
	name = "Gift - Oathtaker's Decoration, Shieldcrest"
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_oathkeeper

/datum/loadout_item/donator/universal/headpiece_greatplume
	name = "Gift - Helmet Cosmetic, Greatplume"
	path = /obj/item/clothing/head/roguetown/decoration/greatplume

/datum/loadout_item/donator/universal/headpiece_featherplume
	name = "Gift - Helmet Cosmetic, Featherplume"
	path = /obj/item/clothing/head/roguetown/decoration/featherplume

/datum/loadout_item/donator/universal/headpiece_crestplume
	name = "Gift - Helmet Cosmetic, Crestplume"
	path = /obj/item/clothing/head/roguetown/decoration/crestplume

/datum/loadout_item/donator/universal/armorpiece_shoulderguard
	name = "Gift - Armor Cosmetic, Shoulderguard"
	path = /obj/item/clothing/cloak/tabard/stabard/donator_shoulderguard

/datum/loadout_item/donator/universal/headpiece_orle
	name = "Gift - Helmet Cosmetic, Orle"
	path = /obj/item/clothing/head/roguetown/decoration/orle/donator_dyeable

/datum/loadout_item/donator/universal/greatcoat
	name = "Gift - Greatcoat"
	path = /obj/item/clothing/cloak/donator_greatcoat

/datum/loadout_item/donator/universal/greatcoat_dyeable
	name = "Gift - Greatcoat, Dyeable"
	path = /obj/item/clothing/cloak/donator_greatcoat/dyeable

/datum/loadout_item/donator/universal/shadedhat
	name = "Gift - Shaded Hat"
	path = /obj/item/clothing/head/roguetown/roguehood/shadedhat

/datum/loadout_item/donator/universal/brimmedhat
	name = "Gift - Brimmed Hat"
	path = /obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat

/datum/loadout_item/donator/universal/beltedbackpackkit
	name = "Gift - Kit, Belted Backpack"
	path = /obj/item/enchantingkit/beltedbackpack

/datum/loadout_item/donator/universal/doublet
	name = "Gift - Doublet"
	path = /obj/item/clothing/suit/roguetown/shirt/doublet

/datum/loadout_item/donator/universal/doublet_apoth
	name = "Gift - Doublet, Pale Green"
	path = /obj/item/clothing/suit/roguetown/shirt/apothshirt/donator

/datum/loadout_item/donator/universal/belt
	name = "Gift - Belt of Caped Leather"
	path = /obj/item/storage/belt/rogue/leather/donator //If-or-when the aforementioned bug's fixed, replace this with /obj/item/enchantingkit/beltleather.

/datum/loadout_item/donator/universal/belt_fur
	name = "Gift - Belt of Caped Fur"
	path = /obj/item/storage/belt/rogue/leather/donator_fur //If-or-when the aforementioned bug's fixed, replace this with /obj/item/enchantingkit/beltfur.

/datum/loadout_item/donator/universal/belt_bronze
	name = "Gift - Belt of Bronze Maille"
	path = /obj/item/storage/belt/rogue/leather/donator_bronze

/datum/loadout_item/donator/universal/belt_iron
	name = "Gift - Belt of Iron Maille"
	path = /obj/item/storage/belt/rogue/leather/donator_iron //If-or-when the aforementioned bug's fixed, replace this with /obj/item/enchantingkit/beltironmaille.

/datum/loadout_item/donator/universal/belt_steel
	name = "Gift - Belt of Maille"
	path = /obj/item/storage/belt/rogue/leather/donator_steel //If-or-when the aforementioned bug's fixed, replace this with /obj/item/enchantingkit/beltsteelmaille.

/datum/loadout_item/donator/universal/belt_leathergirdle
	name = "Gift - Belted Girdle of Leather"
	path = /obj/item/storage/belt/rogue/leather/donator_leathergirdle

/datum/loadout_item/donator/universal/belt_bronzegirdle
	name = "Gift - Belted Plackart of Bronze"
	path = /obj/item/storage/belt/rogue/leather/donator_bronzegirdle

/datum/loadout_item/donator/universal/belt_irongirdle
	name = "Gift - Belted Plackart of Iron"
	path = /obj/item/storage/belt/rogue/leather/donator_irongirdle

/datum/loadout_item/donator/universal/belt_steelgirdle
	name = "Gift - Belted Plackart of Steel"
	path = /obj/item/storage/belt/rogue/leather/donator_steelgirdle

/datum/loadout_item/donator/universal/finesash
	name = "Gift - Fine Sash"
	path = /obj/item/storage/belt/rogue/leather/sash

/datum/loadout_item/donator/universal/armorpiece_shoulderguard
	name = "Gift - Armor Cosmetic, Shoulderguard"
	path = /obj/item/clothing/cloak/tabard/stabard/donator_shoulderguard

/datum/loadout_item/donator/universal/armorpiece_armharness
	name = "Gift - Armor Cosmetic, Arm Harness"
	path = /obj/item/enchantingkit/donator_universal_armharness

/datum/loadout_item/donator/universal/heelkit
	name = "Gift - Armor Cosmetic, Heelification Elixir"
	path = /obj/item/heelkit

/datum/loadout_item/donator/universal/donator_cropped_gambeson
	name = "Gift - Kit, Cropped Gambeson"
	path = /obj/item/enchantingkit/donator_cropped_gambeson

/datum/loadout_item/donator/universal/donator_jacketed_gambeson_short
	name = "Gift - Kit, Short Jacketed Gambeson"
	path = /obj/item/enchantingkit/donator_jacketed_gambeson_short

/datum/loadout_item/donator/universal/donator_jacketed_gambeson_long
	name = "Gift - Kit, Long Jacketed Gambeson"
	path = /obj/item/enchantingkit/donator_jacketed_gambeson_long

/datum/loadout_item/donator/universal/donator_heavybrig
	name = "Gift - Brigandine with Plate"
	path = /obj/item/enchantingkit/triumph_armorkit_heavybrig

/datum/loadout_item/donator/universal/armorpiece_decapauldron
	name = "Gift - Armor Cosmetic, Decablessed Pauldrons"
	path = /obj/item/enchantingkit/donator_universal_decapauldron

/datum/loadout_item/donator/universal/armorpiece_steelpauldron
	name = "Gift - Armor Cosmetic, Steel Pauldrons"
	path = /obj/item/enchantingkit/donator_universal_steelpauldron

/datum/loadout_item/donator/universal/donator_brimmedhat
	name = "Gift - Brimmed Hat"
	path = /obj/item/clothing/head/roguetown/duelhat/donator_brimmedhat

/datum/loadout_item/donator/universal/donator_avantynehelm
	name = "Gift - Kit, Avantyne-Threaded Barbute"
	path = /obj/item/enchantingkit/donator_avantynehelm

/datum/loadout_item/donator/universal/donator_shawl
	name = "Gift - Scarfed Shawl"
	path = /obj/item/clothing/head/roguetown/shawl/donator

/datum/loadout_item/donator/universal/donator_rockhillarmet
	name = "Gift - Kit, Knight-Errant's Armet"
	path = /obj/item/enchantingkit/donator_rockhillarmet

/datum/loadout_item/donator/universal/donator_rockhillmaile
	name = "Gift - Kit, Jacketed Plate-and-Maille"
	path = /obj/item/enchantingkit/donator_rockhillmaille

/datum/loadout_item/donator/universal/donator_drowgoggles
	name = "Gift - Kit, Skikuldic Goggles"
	path = /obj/item/clothing/mask/rogue/spectacles/iron/drow

/datum/loadout_item/donator/universal/celestialstaff
	name = "Donator Kit - Celestial Staff"
	path = /obj/item/enchantingkit/rhynnrhynn_staff

/datum/loadout_item/donator/universal/dominion_sword
	name = "Elixir - Dominion Sword"
	path = /obj/item/enchantingkit/weapon/dominion_sword

/datum/loadout_item/donator/universal/dominion_knife
	name = "Elixir - Dominion Knife"
	path = /obj/item/enchantingkit/weapon/dominion_knife

/datum/loadout_item/donator/universal/dominion_greatsword
	name = "Elixir - Dominion Greatsword"
	path = /obj/item/enchantingkit/weapon/dominion_greatsword

/datum/loadout_item/donator/universal/dominion_shotel
	name = "Elixir - Dominion Shotel"
	path = /obj/item/enchantingkit/weapon/dominion_shotel

/datum/loadout_item/donator/universal/dominion_shield
	name = "Elixir - Dominion Shield"
	path = /obj/item/enchantingkit/weapon/dominion_shield

/datum/loadout_item/donator/universal/dominion_cestus
	name = "Elixir - Dominion Cestus"
	path = /obj/item/enchantingkit/dominion_cestus

/datum/loadout_item/donator/universal/noblezigbox
	name = "Gift - Ornate Zigbox"
	path = /obj/item/storage/belt/rogue/pouch/zigarrete/noble

/datum/loadout_item/donator/universal/squidqueen_longcoat
	name = "Gift - Ragged Longcoat (Fem. Bodies Only)"
	path = /obj/item/enchantingkit/squidqueen_longcoat

/datum/loadout_item/donator/universal/squidqueen_longcoat_alt
	name = "Gift - Frayed Longcoat (Fem. Bodies Only)"
	path = /obj/item/enchantingkit/squidqueen_longcoat_alt

/datum/loadout_item/donator/universal/squidqueen_harlottoga
	name = "Gift - Harlotous Toga (Masc. Bodies Only)"
	path = /obj/item/clothing/cloak/tabard/donator_squidqueen_harlottoga

/datum/loadout_item/donator/universal/case
	name = "Gift - Kit, Cased Satchel"
	path = /obj/item/enchantingkit/donator_case

/datum/loadout_item/donator/universal/lockwoodamulet
	name = "Donator Item - Onyxa Amulet"
	path = /obj/item/clothing/neck/roguetown/carved/onyxaamulet

// --- GRENZEL REGIONAL ---

/datum/loadout_item/donator/universal/regional/grenzelhat
	name = "Gift - Regional, Grenzel Hat"
	path = /obj/item/clothing/head/roguetown/grenzelhofthat/loadout

/datum/loadout_item/donator/universal/regional/grenzelpants
	name = "Gift - Regional, Grenzel Pants"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/grenzelpants/loadout

/datum/loadout_item/donator/universal/regional/grenzelshoes
	name = "Gift - Regional, Grenzel Shoes"
	path = /obj/item/clothing/shoes/roguetown/grenzelhoft/loadout

/datum/loadout_item/donator/universal/regional/grenzelgloves
	name = "Gift - Regional, Grenzel Gloves"
	path = /obj/item/clothing/gloves/roguetown/angle/grenzelgloves/loadout

/datum/loadout_item/donator/universal/regional/grenzelshirt
	name = "Gift - Regional, Grenzel Shirt"
	path = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/grenzelhoft/loadout

// --- AAVNR REGIONAL (FENCING) ---

/datum/loadout_item/donator/universal/regional/fencingjacket
	name = "Gift - Regional, Fencing Jacket"
	path = /obj/item/clothing/suit/roguetown/armor/leather/heavy/freifechter/loadout

/datum/loadout_item/donator/universal/regional/fencingshirt
	name = "Gift - Regional, Fencing Shirt"
	path = /obj/item/clothing/suit/roguetown/shirt/freifechter/loadout

/datum/loadout_item/donator/universal/regional/fencingpants
	name = "Gift - Regional, Fencing Breeches"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/otavan/generic/loadout

/datum/loadout_item/donator/universal/regional/fencingshoes
	name = "Gift - Regional, Fencing Shoes"
	path = /obj/item/clothing/shoes/roguetown/grenzelhoft/freifechter/loadout

/datum/loadout_item/donator/universal/regional/fencinggloves
	name = "Gift - Regional, Fencing Gloves"
	path = /obj/item/clothing/gloves/roguetown/angle/freifechter/loadout

// --- EASTERN REGIONAL (KAZEN / LINGYUE) ---

/datum/loadout_item/donator/universal/regional/easthat
	name = "Gift - Regional, Worn Bamboo Hat"
	path = /obj/item/clothing/head/roguetown/mentorhat/loadout

/datum/loadout_item/donator/universal/regional/eastpants
	name = "Gift - Regional, Cut-throat Pants"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants1/loadout

/datum/loadout_item/donator/universal/regional/eastpants2
	name = "Gift - Regional, Ripped Pants"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/eastpants2/loadout

/datum/loadout_item/donator/universal/regional/eastdobo
	name = "Gift - Regional, Simple Dobo Robe"
	path = /obj/item/clothing/suit/roguetown/armor/basiceast/loadout

/datum/loadout_item/donator/universal/regional/eastdobodecorated
	name = "Gift - Regional, Decorated Dobo Robe"
	path = /obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout

/datum/loadout_item/donator/universal/regional/eastdoboold
	name = "Gift - Regional, Old Dobo Robe"
	path = /obj/item/clothing/suit/roguetown/armor/basiceast/mentorsuit/loadout

/datum/loadout_item/donator/universal/regional/eastdobodecorated/unirobes
	name = "Donator Clothing - Dyeable Yukata"
	path = /obj/item/clothing/suit/roguetown/armor/basiceast/crafteast/loadout/unirobes

// --- NALEDI / RANESHEN ---

/datum/loadout_item/donator/universal/regional/naledipontigambeson
	name = "Gift - Regional, Pontifex Outerwear"
	path = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/pontifex/loadout

/datum/loadout_item/donator/universal/regional/naledipontishirt
	name = "Gift - Regional, Pontifex Innerwear"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/pointfex/loadout

/datum/loadout_item/donator/universal/regional/naledipontipants
	name = "Gift - Regional, Pontifex Pants"
	path = /obj/item/clothing/under/roguetown/trou/leather/pontifex/loadout

/datum/loadout_item/donator/universal/regional/naledihierogambeson
	name = "Gift - Regional, Hierophant Outerwear"
	path = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/hierophant/loadout

/datum/loadout_item/donator/universal/regional/naledihieroshirt
	name = "Gift - Regional, Hierophant Innerwear"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/hierophant/loadout

/datum/loadout_item/donator/universal/regional/anthraxishirt
	name = "Gift - Regional, Shadowy Shirt (Tall Humanoid Only)"
	path = /obj/item/clothing/suit/roguetown/shirt/shadowshirt/elflock/loadout

/datum/loadout_item/donator/universal/regional/anthraxirobe
	name = "Gift - Regional, Shadowy Robe (Tall Humanoid Only)"
	path = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/shadowrobe/loadout

/datum/loadout_item/donator/universal/regional/anthraxigloves
	name = "Gift - Regional, Shadowy Gloves (Tall Humanoid Only)"
	path = /obj/item/clothing/gloves/roguetown/fingerless/shadowgloves/elflock/loadout

/datum/loadout_item/donator/universal/regional/anthraxipants
	name = "Gift - Regional, Shadowy Pants (Tall Humanoid Only)"
	path = /obj/item/clothing/under/roguetown/heavy_leather_pants/shadowpants/loadout

/datum/loadout_item/donator/universal/regional/anthraxicloak
	name = "Gift - Regional, Shadowy Cloak"
	path = /obj/item/clothing/cloak/half/shadowcloak

/datum/loadout_item/donator/universal/regional/trophyfurs
	name = "Gift - Regional, Trophy Robes"
	path = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/elven/loadout

/datum/loadout_item/donator/universal/regional/hatangacoat
	name = "Gift - Regional, Hatanga Coat"
	path = /obj/item/clothing/suit/roguetown/armor/leather/heavy/coat/steppe/loadout

/datum/loadout_item/donator/universal/mountaineer
	name = "Gift - Mountaineer Cloak"
	path = /obj/item/clothing/cloak/mountaineer

// Donor Kits, Specific.
	// Anything that's locked behind the CKEY(s) of another. Only those in the 'ckeywhitelist' field'll be able to see-and-take these from the Loadout.

/datum/loadout_item/donator/plex
	name = "Donator Kit - Rapier di Aliseo"
	path = /obj/item/enchantingkit/plexiant
	ckeywhitelist = list("plexiant")

/datum/loadout_item/donator/sru
	name = "Donator Kit - Emerald Dress"
	path = /obj/item/enchantingkit/srusu
	ckeywhitelist = list("cheekycrenando")

/datum/loadout_item/donator/funky
	name = "Trimmed down padded dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/funkydress
	ckeywhitelist = list("funkemonke", "droolingcowboy")

/datum/loadout_item/donator/fregian_mage
	name = "Violet Silk Gown"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/silkdress/steward/donator_fregian_mage
	ckeywhitelist = list("lucine", "boryatheslayer")

/datum/loadout_item/donator/lucine_scholar_beret
	name = "Scholar's Beret"
	path = /obj/item/clothing/head/roguetown/donator_scholar_beret
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/lucine_scholar_top
	name = "Scholar's Blouse and Corset"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/donator_scholar_top
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/lucine_scholar_skirt
	name = "Scholar's Skirt"
	path = /obj/item/storage/belt/rogue/leather/donator_scholar_skirt
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/lucine_scholar_gloves
	name = "Scholar's Gloves"
	path = /obj/item/clothing/gloves/roguetown/fingerless/donator_scholar_gloves
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/lucine_scholar_boots
	name = "Scholar's Boots"
	path = /obj/item/clothing/shoes/roguetown/boots/leather/donator_scholar_boots
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/lucine_enduring_codex
	name = "Donator Kit - The Enduring Codex"
	path = /obj/item/enchantingkit/triumph_tomekit_enduring
	ckeywhitelist = list("lucine")

/datum/loadout_item/donator/eekasqueak
	name = "Saffira encrusted tiara"
	path = /obj/item/clothing/head/roguetown/circlet/saffiratiara
	ckeywhitelist = list("eekasqueak")
	sort_category = "Donator"

/datum/loadout_item/donator/ketrai
	name = "Octopus hat"
	path = /obj/item/clothing/head/roguetown/octopus
	ckeywhitelist = list("ketrai", "alfalah")
	sort_category = "Donator"

/datum/loadout_item/donator/strudel1
	name = "Donator Kit - Grenzelhoftian Mage Vest"
	path = /obj/item/enchantingkit/strudel1
	ckeywhitelist = list("toasterstrudes")

/datum/loadout_item/donator/strudel2
	name = "Donator Kit - Xylixian Fasching Leotard"
	path = /obj/item/enchantingkit/strudel2
	ckeywhitelist = list("toasterstrudes")

/datum/loadout_item/donator/strudel3
	name = "Donator Kit - Experimental Azurian Fellowshippe Staff"
	path = /obj/item/enchantingkit/strudel3
	ckeywhitelist = list("toasterstrudes", "pogoco25")

/datum/loadout_item/donator/strudel4
	name = "Donator Kit - Form-fitting Padded Gambeson"
	path = /obj/item/enchantingkit/strudel4
	ckeywhitelist = list("toasterstrudes")

/datum/loadout_item/donator/bat
	name = "Donator Kit - Handcarved Harp"
	path = /obj/item/enchantingkit/bat
	ckeywhitelist = list("kitchifox")

/datum/loadout_item/donator/mansa
	name = "Donator Kit - Wortträger"
	path = /obj/item/enchantingkit/ryebread
	ckeywhitelist = list("pepperoniplayboy")	//Byond maybe doesn't like spaces. If a name has a space, do it as one continious name.

/datum/loadout_item/donator/rebel
	name = "Donator Kit - Gilded Sallet"
	path = /obj/item/enchantingkit/rebel
	ckeywhitelist = list("rebel0")

/datum/loadout_item/donator/rebel_sword
	name = "Donator Kit - 'Tribute' Sabre"
	path = /obj/item/enchantingkit/rebel_sabre
	ckeywhitelist = list("rebel0")

/datum/loadout_item/donator/bigfoot
	name = "Donator Kit - Gilded Knight Helm"
	path = /obj/item/enchantingkit/bigfoot
	ckeywhitelist = list("bigfoot02")

/datum/loadout_item/donator/bigfoot_axe
	name = "Donator Kit - Aureline"
	path = /obj/item/enchantingkit/bigfoot_axe
	ckeywhitelist = list("bigfoot02")

/datum/loadout_item/donator/zydrasiconocrown
	name = "Donator Kit - Iron Gardbrace & Fauld"
	path = /obj/item/enchantingkit/zydrashauberk
	ckeywhitelist = list("1ceres")

/datum/loadout_item/donator/zydrasgreataxe
	name = "Donator Kit - Bourreau"
	path = /obj/item/enchantingkit/zydrasgreataxe
	ckeywhitelist = list("1ceres")

/datum/loadout_item/donator/eiren4
	name = "Donator Kit - Darkwood's Embrace"
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/eiren
	ckeywhitelist = list("eirenxiv")

/datum/loadout_item/donator/eiren5
	name = "Donator Kit - Glintstone Longsword"
	path = /obj/item/enchantingkit/weapon/eiren_m
	ckeywhitelist = list("eirenxiv", "magicalbard", "naorgteine")

/datum/loadout_item/donator/waff
	name = "Donator Kit - Weeper's Lathe"
	path = /obj/item/enchantingkit/weapon/waff
	ckeywhitelist = list("waffai")

/datum/loadout_item/donator/waff2
	name = "Donator Item - Graverobber's Hat"
	path = /obj/item/clothing/head/roguetown/duelhat/pretzel
	ckeywhitelist = list("waffai")

/datum/loadout_item/donator/waff3
	name = "Donator Kit - Xenolalia"
	path = /obj/item/enchantingkit/weapon/wafflamberge
	ckeywhitelist = list("waffai")

/datum/loadout_item/donator/inverserun
	name = "Donator Kit - Votive Thorns"
	path = /obj/item/enchantingkit/weapon/inverserun
	ckeywhitelist = list("inverserun")

/datum/loadout_item/donator/inverserun/amdir
	name = "Donator Kit - Amdir"
	path = /obj/item/enchantingkit/weapon/arra_amdir
	ckeywhitelist = list("inverserun","vakiova","maesune","koruu","rezathedwarf","theneogamer42")

/datum/loadout_item/donator/zoe
	name = "Donator Kit - Shroud of the Undermaiden"
	path = /obj/item/enchantingkit/zoe
	ckeywhitelist = list("zoetheorc")

/datum/loadout_item/donator/zoe_shovel
	name = "Donator Kit - Silence"
	path = /obj/item/enchantingkit/zoe_shovel
	ckeywhitelist = list("zoetheorc")

/datum/loadout_item/donator/willmbrink
	name = "Donator Item - Royal Gown"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/royal
	ckeywhitelist = list("willmbrink")

/datum/loadout_item/donator/willmbrink/sleeves
	name = "Donator Item - Royal Sleeves"
	path = /obj/item/clothing/wrists/roguetown/royalsleeves

/datum/loadout_item/donator/willmbrink/padded_dress
	name = "Donator Item - Padded Dress"
	path = /obj/item/clothing/suit/roguetown/shirt/dress/willmbrink

/datum/loadout_item/donator/dasfox
	ckeywhitelist = list("dasfox")

/datum/loadout_item/donator/dasfox/lance
	name = "Donator Item - Decorated Lance"
	path = /obj/item/enchantingkit/dasfox_lance
	ckeywhitelist = list("dasfox", "cre77") // on request by dasfox

/datum/loadout_item/donator/dasfox/tyesca_brigandine
	name = "Donator Item - fencer's brigandine"
	path = /obj/item/enchantingkit/tyesca_brigandine

/datum/loadout_item/donator/dasfox/tyesca_montante
	name = "Donator Item - Tyesca's montante"
	path = /obj/item/enchantingkit/weapon/tyesca_sword

/datum/loadout_item/donator/dasfox/tyesca_cloak
	name = "Donator Item - Tyesca's cloak"
	path = /obj/item/clothing/cloak/raincloak/tyesca

/datum/loadout_item/donator/dasfox/tyesca_scabbard
	name = "Donator Item - Tyesca's scabbard"
	path = /obj/item/rogueweapon/scabbard/sword/tyesca

/datum/loadout_item/donator/dasfox/ranger_woadsleeve
	name = "Donator Kit - Ranger's Woadmaille Bodysleeve"
	path = /obj/item/enchantingkit/dasfox_ranger_woadsleeve

/datum/loadout_item/donator/dasfox/ranger_undersuit
	name = "Donator Kit - Ranger's Undersuit"
	path = /obj/item/enchantingkit/dasfox_ranger_undersuit

/datum/loadout_item/donator/dasfox/ranger_demigaunts
	name = "Donator Kit - Ranger's Woadwoven Demigaunts"
	path = /obj/item/enchantingkit/dasfox_ranger_demigaunts

/datum/loadout_item/donator/dasfox/ranger_schynbalds
	name = "Donator Kit - Ranger's Woadwoven Stirruped Schynbalds"
	path = /obj/item/enchantingkit/dasfox_ranger_schynbalds

/datum/loadout_item/donator/dasfox/ranger_mantle
	name = "Donator Item - Black Oak Ranger's Mantle"
	path = /obj/item/clothing/cloak/dasfox_ranger

/datum/loadout_item/donator/ryan
	name = "Donator Item - Western Estates Caparison"
	path = /obj/item/caparison/ryan
	ckeywhitelist = list("ryan180602")

/datum/loadout_item/donator/ryan/psy_helm
	name = "Donator Kit - Unorthodoxist Psydonite Helm"
	path = /obj/item/enchantingkit/ryan_psyhelm

/datum/loadout_item/donator/ryan/ogremask
	name = "Donator Kit - Snouted Ogre Mask"
	path = /obj/item/enchantingkit/ryan_ogremask

/datum/loadout_item/donator/ryan/naginata
	name = "Donator Kit - +5 Common Profane Naginata"
	path = /obj/item/enchantingkit/weapon/ryan_naginata

/datum/loadout_item/donator/koruu
	name = "Donator Item - Well-Worn Bamboo Hat"
	path = /obj/item/clothing/head/roguetown/mentorhat/koruu
	ckeywhitelist = list("koruu", "painfeeler", "poots13", "vakiova", "maesune")

/datum/loadout_item/donator/koruu/glaive
	name = "Donator Kit - Glaive"
	path = /obj/item/enchantingkit/koruu_glaive

/datum/loadout_item/donator/koruu/kukri
	name = "Donator Kit - Leachwhacker"
	path = /obj/item/enchantingkit/weapon/koruu_kukri
	ckeywhitelist = list("koruu", "pneumothorax", "ryan180602", "vakiova", "maesune", "nooriginality")

/datum/loadout_item/donator/koruu/kukri/warden
	name = "Donator Kit - Warden Leachwhacker"
	path = /obj/item/enchantingkit/weapon/koruu_kukri/warden
	ckeywhitelist = list("koruu", "pneumothorax", "ryan180602", "vakiova", "maesune", "dakken12", "nooriginality")

/datum/loadout_item/donator/dakken
	name = "Donator Kit - Armoured Avantyne Barbute"
	path = /obj/item/enchantingkit/dakken_zizhelm
	ckeywhitelist = list("dakken12")

/datum/loadout_item/donator/dakken/sword
	name = "Donator Kit - Avantyne Threaded Sword"
	path = /obj/item/enchantingkit/dakken_alloybsword
	ckeywhitelist = list("dakken12")

/datum/loadout_item/donator/stinketh
	name = "Donator Kit - Silver Shashka"
	path = /obj/item/enchantingkit/weapon/stinketh_shashka
	ckeywhitelist = list("stinkethstonketh")

/datum/loadout_item/donator/stinketh/pike
	name = "Donator Kit - Pike"
	path = /obj/item/enchantingkit/weapon/stinketh_pike
	ckeywhitelist = list("stinkethstonketh")

/datum/loadout_item/donator/drd
	name = "Donator Kit - Ornate Longsword"
	path = /obj/item/enchantingkit/drd_lsword
	ckeywhitelist = list("drd2021")

/datum/loadout_item/donator/drd/tiara
	name = "Donator Item - Ornate Coronet"
	path = /obj/item/clothing/head/roguetown/nyle/consortcrown/drd

/datum/loadout_item/donator/drd/smallsword
	name = "Donator Kit - 'Mære'"
	path = /obj/item/enchantingkit/drd_rapier

/datum/loadout_item/donator/drd/caparison
	name = "Donator Item - House Woerden Caparison"
	path = /obj/item/caparison/drd

/datum/loadout_item/donator/drd/shield
	name = "Donator Kit - House Woerden Shield"
	path = /obj/item/enchantingkit/weapon/drd_shield

/datum/loadout_item/donator/lmwevil/brassbeak
	name = "Donator Item - Brass Beak Mask"
	path = /obj/item/enchantingkit/lmwevil_brassbeak
	ckeywhitelist = list("lmwevil", "theeternalflame")

/datum/loadout_item/donator/shudderfly/eoranspike
	name = "Donator Kit - Eoran Spike"
	path = /obj/item/enchantingkit/shudderfly_dagger
	ckeywhitelist = list("shudderfly")

/datum/loadout_item/donator/maesune
	name = "Donator Item - Mercantile Union's Garb"
	path = /obj/item/clothing/suit/roguetown/shirt/maesune
	ckeywhitelist = list("maesune", "koruu", "inverserun", "vakiova", "ryan180602")

/datum/loadout_item/donator/maesune/shield
	name = "Donator Kit - Silver Shield"
	path = /obj/item/enchantingkit/weapon/maesune_shield

/datum/loadout_item/donator/maesune/sabre
	name = "Donator Kit - Decorated Sabre"
	path = /obj/item/enchantingkit/weapon/maesune_sabre

/datum/loadout_item/donator/walkthewaste
	name = "Donator Item - Worn Bamboo Hat"
	path = /obj/item/clothing/head/roguetown/mentorhat/walkthewaste
	ckeywhitelist = list("walkthewaste")

/datum/loadout_item/donator/sci_flamesword
	name = "Donator Item - Flametongue"
	path = /obj/item/enchantingkit/sci_flame
	ckeywhitelist = list("scidragon")

/datum/loadout_item/donator/sci_sandsword
	name = "Donator Item - Sandlash"
	path = /obj/item/enchantingkit/sci_sand
	ckeywhitelist = list("scidragon")

/datum/loadout_item/donator/regnum
	name = "Donator Item - Regnum"
	path = /obj/item/enchantingkit/weapon/regnum
	ckeywhitelist = list("nauticall")

/datum/loadout_item/donator/aeternum
	name = "Donator Item - Aeternum"
	path = /obj/item/enchantingkit/weapon/aeternum
	ckeywhitelist = list("nauticall")

/datum/loadout_item/donator/crown_hat
	name = "Donator Item - Crown Hat"
	path = /obj/item/clothing/head/roguetown/crown_hat
	ckeywhitelist = list("nauticall")

/datum/loadout_item/donator/porcelainmask
	name = "Donator Item - Porcelain Mask"
	path = /obj/item/clothing/mask/rogue/iamcrystalclear
	ckeywhitelist = list("iamcrystalclear")

/datum/loadout_item/donator/darling
	name = "Donator Item - Darling"
	path = /obj/item/enchantingkit/weapon/darling
	ckeywhitelist = list("castortroy23")

/datum/loadout_item/donator/sumquoderis
	name = "Donator Item - Sum Quod Eris"
	path = /obj/item/enchantingkit/weapon/sumquoderis
	ckeywhitelist = list("rivercadaver")

/datum/loadout_item/donator/euthanasia
	name = "Donator Item - Euthanasia"
	path = /obj/item/enchantingkit/weapon/euthanasia
	ckeywhitelist = list("rivercadaver")

/datum/loadout_item/donator/wyrd_cloak
	name = "Donator Item - Wyrd Cloak"
	path = /obj/item/clothing/suit/roguetown/armor/longcoat/wyrd_cloak
	ckeywhitelist = list("nekosam")

/datum/loadout_item/donator/dark_delight
	name = "Donator Item - Dark Delight"
	path = /obj/item/enchantingkit/weapon/nicksonessang
	ckeywhitelist = list("nicksone")

/datum/loadout_item/donator/koruu_silver_kukri
	name = "Donator Kit - Psydonic Leachwhacker"
	path = /obj/item/enchantingkit/weapon/koruu_kukri_silver
	ckeywhitelist = list("koruu", "pepperoniplayboy", "nooriginality")

/datum/loadout_item/donator/koruu_longsword
	name = "Donator Kit - Excaliber"
	path = /obj/item/enchantingkit/weapon/koruu_longsword
	ckeywhitelist = list("koruu", "pneumothorax")

/datum/loadout_item/donator/pneumothorax_etrusc
	name = "Donator Kit - Colada"
	path = /obj/item/enchantingkit/weapon/pneumothorax_etrusc
	ckeywhitelist = list("koruu", "pneumothorax")

/datum/loadout_item/donator/pneumothorax_judgement
	name = "Donator Kit - A Durthurian Tale"
	path = /obj/item/enchantingkit/weapon/pneumothorax_judgement
	ckeywhitelist = list("koruu", "pneumothorax")

/datum/loadout_item/donator/magi1138
	name = "Donator Kit - Stolen Xylix Cloak"
	path = /obj/item/clothing/cloak/magi1138
	ckeywhitelist = list("magi1138")

/datum/loadout_item/donator/magi1138/specs
	name = "Donator Kit - Modified Nocshade Lens-pair"
	path = /obj/item/clothing/mask/rogue/spectacles/magi1138

/datum/loadout_item/donator/nero_sword
	name = "Donator Kit - Sylvan Longsword"
	path = /obj/item/enchantingkit/weapon/nero_lsword
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/nero_dagger
	name = "Donator Kit - Sylvan Dagger"
	path = /obj/item/enchantingkit/weapon/nero_dagger
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/nero_sabre
	name = "Donator Kit - Sylvan Sabre"
	path = /obj/item/enchantingkit/weapon/nero_sabre
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/des_gaebolg
	name = "Dontaor Kit - Gae Bolg"
	path = /obj/item/enchantingkit/weapon/des_gaebolg
	ckeywhitelist = list("desminus")

/datum/loadout_item/donator/pes_guitar
	name = "Donator Item - Red-Stained Guitar"
	path = /obj/item/rogue/instrument/guitar/pes_guitar
	ckeywhitelist = list("pessime959")

/datum/loadout_item/donator/vakiova
	name = "Donator Item - Gravetender Coat"
	path = /obj/item/clothing/cloak/vaki_gravetender
	ckeywhitelist = list("vakiova", "maesune", "astartee")

/datum/loadout_item/donator/sakuyzo
	name = "Donator Kit - Hævatein"
	path = /obj/item/enchantingkit/weapon/sakuyzo
	ckeywhitelist = list("sakuzyo")

/datum/loadout_item/donator/ollanius_maille
	name = "Donator Kit - Shoulderless Haubergeon"
	path = /obj/item/enchantingkit/ollanius_maille
	ckeywhitelist = list("ollanius")

/datum/loadout_item/donator/ollanius_sword
	name = "Donator Kit - Azurosa-Wrapped Sword"
	path = /obj/item/enchantingkit/weapon/ollanius
	ckeywhitelist = list("ollanius")

/datum/loadout_item/donator/jade_guitar
	name = "Donator Item - Gilbranzed Guitar"
	path = /obj/item/rogue/instrument/guitar/jade_guitar
	ckeywhitelist = list("jademanique")

/datum/loadout_item/donator/olygsword
	name = "Donator Kit - Gre'as'anto d'Shar"
	path = /obj/item/enchantingkit/olygsword
	ckeywhitelist = list("olympus7")

/datum/loadout_item/donator/bobby
	name = "Donator Kit - Holy Astratan Bascinet"
	path = /obj/item/enchantingkit/bobby_helm
	ckeywhitelist = list("spartanbobby", "castortroy23")

/datum/loadout_item/donator/ollanius_sword
	name = "Donator Kit - Azurosa-Wrapped Sword"
	path = /obj/item/enchantingkit/weapon/ollanius
	ckeywhitelist = list("ollanius")

/datum/loadout_item/donator/spaz_helm
	name = "Donator Kit - Hound-Nosed Bascinet"
	path = /obj/item/enchantingkit/spaz_helm
	ckeywhitelist = list("seniorspaz")

/datum/loadout_item/donator/lime_helm
	name = "Donator Kit - Serpentine Bascinet"
	path = /obj/item/enchantingkit/limetease
	ckeywhitelist = list("limetease", "simplypoodle")

/datum/loadout_item/donator/lime_dress
	name = "Donator Item - Noviciate Robe"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/limetease
	ckeywhitelist = list("limetease", "simplypoodle", "ketrai", "shiroseschnee", "kimmieweeb")

/datum/loadout_item/donator/lime_dress_color
	name = "Donator Item - Colorable Noviciate Robe"
	path = /obj/item/clothing/suit/roguetown/shirt/robe/limetease/color
	ckeywhitelist = list("limetease", "simplypoodle", "ketrai", "shiroseschnee", "kimmieweeb")

/datum/loadout_item/donator/lime_swordspear
	name = "Donator Kit - Ornate Swordspear"
	path = /obj/item/enchantingkit/limetease_swordspear
	ckeywhitelist = list("limetease")

/datum/loadout_item/donator/gazelleskull
	name = "Donator Item - Gazelle Skull"
	path = /obj/item/clothing/head/roguetown/decoration/gazelleskull
	ckeywhitelist = list("shiroseschnee")

/datum/loadout_item/donator/racobio_staff
	name = "Donator Kit - Obsidian Tower"
	path = /obj/item/enchantingkit/racobio_staff
	ckeywhitelist = list("racobio")

/datum/loadout_item/donator/cobb_conviction
	name = "Donator Kit - Conviction"
	path = /obj/item/enchantingkit/weapon/cobb_conviction
	ckeywhitelist = list("cobbantichrist")

/datum/loadout_item/donator/athena_solace
	name = "Donator Kit - Solace"
	path = /obj/item/enchantingkit/weapon/athena_solace
	ckeywhitelist = list("athena14")

/datum/loadout_item/donator/kadedruid
	name = "Donator kit - Cropped Druid Armor"
	path = /obj/item/enchantingkit/kadedruid
	ckeywhitelist = list("shiroseschnee, limetease")

/datum/loadout_item/donator/longest_night
	name = "Donator Item - Longest Night Cloak"
	path = /obj/item/clothing/cloak/longest_night
	ckeywhitelist = list("shiroseschnee")

/datum/loadout_item/donator/moonlightdussack
	name = "Donator Kit - Moonlight Dussack"
	path = /obj/item/enchantingkit/weapon/moonlightdussack
	ckeywhitelist = list("shiroseschnee")

/datum/loadout_item/donator/kadeguandao
	name = "Donator Kit - Dawn Cometh"
	path = /obj/item/enchantingkit/weapon/kadeguandao
	ckeywhitelist = list("shiroseschnee", "Zerantio", "elox2000")

/datum/loadout_item/donator/kadedao
	name = "Donator Kit - Spring Cometh"
	path = /obj/item/enchantingkit/weapon/kadedao
	ckeywhitelist = list("shiroseschnee", "Zerantio", "elox2000")

/datum/loadout_item/donator/forgefiend_wrench
	name = "Donator Kit - Forgefiend Wrench"
	path = /obj/item/enchantingkit/weapon/forgefiend_wrench
	ckeywhitelist = list("tamaya")

/datum/loadout_item/donator/falling_star
	name = "Donator Kit - Falling Star"
	path = /obj/item/enchantingkit/weapon/falling_star
	ckeywhitelist = list("octus")

/datum/loadout_item/donator/aticius_fls
	name = "Donator Kit - For Love's Sake"
	path = /obj/item/enchantingkit/aticius_fls
	ckeywhitelist = list("aticius")

/datum/loadout_item/donator/chivalre_aasimar
	name = "Donator Kit - Aasimari Equipment"
	path = /obj/item/enchantingkit/chivalre_aasimar
	ckeywhitelist = list("oddbomber3768")

/datum/loadout_item/donator/chivalre_aasimar_sack
	name = "Donator Kit - Aasimari Equipment, Sackful"
	path = /obj/item/storage/roguebag/donator_chivalre_elixirs
	ckeywhitelist = list("oddbomber3768")

/datum/loadout_item/donator/truill_flowerblade
	name = "Donator Kit - Beflowered Longsword"
	path = /obj/item/enchantingkit/truill_flowerblade
	ckeywhitelist = list("truill")

/datum/loadout_item/donator/rhynnrhynn_brigandine
	name = "Donator Kit - Jacketed Brigandine"
	path = /obj/item/enchantingkit/rhynnrhynn_brigandine
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_longcloak
	name = "Donator Item - Ladylike Longcloak"
	path = /obj/item/clothing/cloak/donator_rhynn
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_longcloak_broche
	name = "Donator Item - Ladylike Longcloak's Broche"
	path = /obj/item/clothing/head/roguetown/decoration/broche
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_staff_glow
	name = "Donator Kit - Celestial Staff, Glowing"
	path = /obj/item/enchantingkit/rhynnrhynn_staff_glow
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_staff_crested
	name = "Donator Kit - Celestial Staff, Crested"
	path = /obj/item/enchantingkit/rhynnrhynn_staff_crested
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_staff_winged
	name = "Donator Kit - Celestial Staff, Winged"
	path = /obj/item/enchantingkit/rhynnrhynn_staff_winged
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/rhynnrhynn_staff_solar
	name = "Donator Kit - Celestial Staff, Solar"
	path = /obj/item/enchantingkit/rhynnrhynn_staff_solar
	ckeywhitelist = list("rhynnrhynn")

/datum/loadout_item/donator/lamprey_stechhelm
	name = "Donator Kit - Stechhelm"
	path = /obj/item/enchantingkit/lamprey_stechhelm
	ckeywhitelist = list("derpi559")

/datum/loadout_item/donator/hellpossum_apostle_armor
	name = "Donator Kit - Apostle's Armor"
	path = /obj/item/enchantingkit/hellpossum_apostle_armor
	ckeywhitelist = list("dasfox", "purplepineapple", "bigfoot02", "ryan180602", "oddbomber3768", "yeeteryieter")

/datum/loadout_item/donator/hellpossum_robed_apostle_armor
	name = "Donator Kit - Apostle's Armor, Robed"
	path = /obj/item/enchantingkit/hellpossum_robed_apostle_armor
	ckeywhitelist = list("dasfox", "purplepineapple", "bigfoot02", "ryan180602", "oddbomber3768", "yeeteryieter")

/datum/loadout_item/donator/hellpossum_apostle_helm
	name = "Donator Kit - Apostle's Burgeonet"
	path = /obj/item/enchantingkit/hellpossum_apostle_helm
	ckeywhitelist = list("dasfox", "purplepineapple", "bigfoot02", "ryan180602", "oddbomber3768", "yeeteryieter")

/datum/loadout_item/donator/hellpossum_apostle_winghelm
	name = "Donator Kit - Apostle's Burgeonet, Winged"
	path = /obj/item/enchantingkit/hellpossum_apostle_winghelm
	ckeywhitelist = list("dasfox", "purplepineapple", "bigfoot02", "ryan180602", "oddbomber3768", "yeeteryieter")

/datum/loadout_item/donator/hellpossum_apostle_wingsallet
	name = "Donator Kit - Apostle's Sallet, Winged"
	path = /obj/item/enchantingkit/hellpossum_apostle_wingsallet
	ckeywhitelist = list("dasfox", "purplepineapple", "bigfoot02", "ryan180602", "oddbomber3768", "yeeteryieter")

/datum/loadout_item/donator/rosy/birdmask
	name = "Donator Kit - Beaked Mask"
	path = /obj/item/enchantingkit/rosy/birdmask
	ckeywhitelist = list("rosysaturniidae")

/datum/loadout_item/donator/nero_woodlandcloak
	name = "Gift - Woodland Mantle"
	path = /obj/item/clothing/cloak/furcloak/woodland
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/nero_woodlandhood
	name = "Gift - Woodland Shawl"
	path = /obj/item/clothing/head/roguetown/roguehood/shawlhood/woodland
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/nero_woodlandbrigplackart
	name = "Donator Kit - Woodland Brigandine"
	path = /obj/item/enchantingkit/nero_woodlandbrigplackart
	ckeywhitelist = list("nerocavalier","yeeteryieter","irlcatgirl","wickedcybs","spartanbobby","eirenxiv","freestylalt","lagomorphica","purplepineapple","stalkerino","shadowradar1212","omicega","revennui","mattatlas","gabopwn")

/datum/loadout_item/donator/lagomorphica_obligatoire
	name = "Donator Kit - Obligatoire"
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_obligatoire
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/lagomorphica_delirante
	name = "Donator Kit - Delirante"
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_delirante
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/lagomorphica_traitresse
	name = "Donator Kit - Traitresse"
	path = /obj/item/enchantingkit/weapon/donator_lagomorphica_traitresse
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/stalkerino_drowsword
	name = "Donator Kit - Skikuldic Sword"
	path = /obj/item/enchantingkit/weapon/donator_stalkerino_drowsword
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/stalkerino_drowcrossbow
	name = "Donator Kit - Skikuldic Crossbow"
	path = /obj/item/enchantingkit/donator_stalkerino_drowcrossbow
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/stalkerino_drowhelmet
	name = "Donator Kit - Skikudic Savoyard"
	path = /obj/item/enchantingkit/donator_stalkerino_drowhelmet
	ckeywhitelist = list("lagomorphica","stalkerino")

/datum/loadout_item/donator/chivalre_drowmantle
	name = "Donator Kit - Scourge Mantle"
	path = /obj/item/enchantingkit/donator_chivalre_drowmantle
	ckeywhitelist = list("oddbomber3768", "wickedcybs")

/datum/loadout_item/donator/chivalre_drowgreatflail
	name = "Donator Kit - Jagged Skikuldic Greatflail"
	path = /obj/item/enchantingkit/donator_chivalre_drowgreatflail
	ckeywhitelist = list("oddbomber3768")

/datum/loadout_item/donator/chivalre_drowgreatflailalt
	name = "Donator Kit - Smooth Skikuldic Greatflail"
	path = /obj/item/enchantingkit/donator_chivalre_drowgreatflailalt
	ckeywhitelist = list("oddbomber3768")

/datum/loadout_item/donator/rivercadaver_tabis
	name = "Donator Item - Tabis"
	path = /obj/item/enchantingkit/donator_rivercadaver_tabis
	ckeywhitelist = list("rivercadaver","poots13","nooriginality","helenmoder","oddbomber3768","waffai","castortroy23","persephoneq")

/*/datum/loadout_item/donator/flybrokenwings_drowparasol
	name = "Donator Item - Skikuldic Parasol"
	path = /obj/item/rogueweapon/mace/donator_flybrokenwings_parasol
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowpants
	name = "Donator Item - Underdweller's Trousers"
	path =/obj/item/clothing/under/roguetown/trou/artipants/donator_thistle
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowshirt
	name = "Donator Item - Underdweller's Shirt"
	path = /obj/item/clothing/suit/roguetown/shirt/undershirt/artificer/donator_thistle
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowgloves
	name = "Donator Item - Underdweller's Gloves"
	path = /obj/item/clothing/gloves/roguetown/cloth/donator_thistle
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowboots
	name = "Donator Item - Underdweller's Shoes"
	path = /obj/item/clothing/shoes/roguetown/boots/leather/donator_thistle
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowapron
	name = "Donator Item - Underdweller's Apron"
	path = /obj/item/clothing/cloak/apron/blacksmith/donator_thistle
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_drowcloak
	name = "Donator Item - Underdweller's Cloak"
	path = /obj/item/clothing/cloak/poncho/donator_thisle
	ckeywhitelist = list("flybrokenwings")*/ //Commented out by the original donator's request, as they're using other stuff right now.

/datum/loadout_item/donator/flybrokenwings_declance
	name = "Donator Kit - Decorated Lance"
	path = /obj/item/enchantingkit/weapon/flybrokenwings_lance
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_declance //Basically two-for-one, slot-wise.
	name = "Donator Kit - Blued Decorated Lance"
	path = /obj/item/enchantingkit/weapon/flybrokenwings_lancealt
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_decsallet
	name = "Donator Item - Decorated Sallet"
	path = /obj/item/enchantingkit/flybrokenwings_decsallet
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_decbrigandine
	name = "Donator Item - Decorated Brigandine"
	path = /obj/item/enchantingkit/flybrokenwings_decbrigandine
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_decsaigacaparison
	name = "Donator Item - Decorated Saiga Caparison"
	path = /obj/item/caparison/flybrokenwings
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/flybrokenwings_decsaigaarmor
	name = "Donator Item - Decorated Plate Barding"
	path = /obj/item/clothing/barding/chain/flybrokenwings_armor
	ckeywhitelist = list("flybrokenwings")

/datum/loadout_item/donator/naman_lance
	name = "Donator Kit - Noble Lance"
	path = /obj/item/enchantingkit/donator_naman_lance
	ckeywhitelist = list("copperwilson")

/datum/loadout_item/donator/naman_sabre
	name = "Donator Kit - Noble Sabre"
	path = /obj/item/enchantingkit/donator_naman_sabre
	ckeywhitelist = list("copperwilson")

/datum/loadout_item/donator/naman_tassetedbeltpack
	name = "Donator Kit - Tasseted Beltpack"
	path = /obj/item/enchantingkit/donator_naman_tassetedbeltpack
	ckeywhitelist = list("copperwilson")

/datum/loadout_item/donator/naman_triumph_tassetedbeltpack
	name = "Donator Item - Tasseted Beltpack"
	path = /obj/item/storage/backpack/rogue/satchel/beltpack/donator_naman
	triumph_cost = 7 //Player-requested alternative.
	ckeywhitelist = list("copperwilson")

/datum/loadout_item/donator/naman_deccoatofplates
	name = "Donator Kit - Decorated Coat Of Plates"
	path = /obj/item/enchantingkit/donator_naman_deccoatofplates
	ckeywhitelist = list("copperwilson")

/datum/loadout_item/donator/naman_scarfedridercloak
	name = "Donator Item - Rider's Scarfed Cloak"
	path = /obj/item/clothing/cloak/half/rider/donator_naman
	ckeywhitelist = list("copperwilson","nooriginality","maesune","koruu","ghostinthetoaster")

/datum/loadout_item/donator/sanshoom_prowlerrobe
	name = "Donator Kit - Prowler Robe"
	path = /obj/item/enchantingkit/donator_sanshoom_prowlerrobe
	ckeywhitelist = list("sanshoom")

/datum/loadout_item/donator/sanshoom_prowlermask
	name = "Donator Kit - Prowler Mask"
	path = /obj/item/enchantingkit/donator_sanshoom_prowlermask
	ckeywhitelist = list("sanshoom")

/datum/loadout_item/donator/kilozombie_woodaxe
	name = "Donator Kit - Chipped Woodcutter's Axe"
	path = /obj/item/enchantingkit/donator_kilozombie_woodaxe
	ckeywhitelist = list("kilozombie")

/datum/loadout_item/donator/trueterrydactyl_shibari
	name = "Donator Item - Smallclothes, Shibari"
	path = /obj/item/undies/bikini/shibari
	ckeywhitelist = list("trueterrydactyl")

/datum/loadout_item/donator/trueterrydactyl_rapier
	name = "Donator Kit - Fatalis"
	path = /obj/item/enchantingkit/terry_rapier
	ckeywhitelist = list("trueterrydactyl")

/datum/loadout_item/donator/guidesa_bonebuckler
	name = "Donator Kit - Bone Buckler"
	path = /obj/item/enchantingkit/weapon/guidesa_bonebuckler
	ckeywhitelist = list("guidesu")

/datum/loadout_item/donator/guidesa_bonesickle
	name = "Donator Kit - Bone Sickle"
	path = /obj/item/enchantingkit/weapon/guidesa_bonesickle
	ckeywhitelist = list("guidesu")

/datum/loadout_item/donator/glassfeddockterr_bighat
	name = "Donator Item - Eryn's Archwyzardry Hat"
	path = /obj/item/clothing/head/roguetown/wizhat/bighat
	ckeywhitelist = list("glassfeddockterr")

/datum/loadout_item/donator/koruu_cadwyncloak_ravox
	name = "Donator Item - Sefirot's Cloak"
	path = /obj/item/clothing/cloak/templar/ravoxcleric/koruu
	ckeywhitelist = list("koruu", "oddbomber3768", "nooriginality", "vakiova", "maesune")

/datum/loadout_item/donator/koruu_cadwynhelm_ravox
	name = "Donator Item - Gebura"
	path = /obj/item/enchantingkit/donator_koruu_ravoxclerichelm
	ckeywhitelist = list("koruu", "oddbomber3768", "nooriginality", "vakiova", "maesune")

/datum/loadout_item/donator/bloom_coat
	name = "Donator Item - Royal Coat"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/three
	ckeywhitelist = list("bloom77")

/datum/loadout_item/donator/koruu_cadwyncloak_astrata
	name = "Donator Item - Cloak of the Order of the Sun"
	path = /obj/item/clothing/cloak/templar/astratancleric/koruu
	ckeywhitelist = list("koruu", "oddbomber3768", "nooriginality", "vakiova", "maesune")

/datum/loadout_item/donator/koruu_cadwynhelm_astrata
	name = "Donator Item - Lux In Tenebris"
	path = /obj/item/enchantingkit/donator_koruu_astrataclerichelm
	ckeywhitelist = list("koruu", "oddbomber3768", "nooriginality", "vakiova", "maesune")

/datum/loadout_item/donator/lief_friend
	name = "Donator Item - Aurum's Amulets"
	path = /obj/item/clothing/neck/roguetown/psicross/liefdonator
	ckeywhitelist = list("linxsysart", "pessime959")

/datum/loadout_item/donator/rezathedwarf
	name = "Donator Item - Noah's Glimmering Cloak"
	path = /obj/item/clothing/cloak/half/donator_rezathedwarf
	ckeywhitelist = list("rezathedwarf", "maesune")

/datum/loadout_item/donator/rezathedwarf/blade
	name = "Donator Kit - The Enclave Blade"
	path = /obj/item/enchantingkit/weapon/donator_rezathedwarf_blade

/datum/loadout_item/donator/lime_saber
	name = "Donator Kit - Malignant Blade"
	path = /obj/item/enchantingkit/weapon/limesaber
	ckeywhitelist = list("limetease")

/datum/loadout_item/donator/rosa_silveredguitar
	name = "Donator Item - Silvered Rosa Guitar"
	path = /obj/item/rogue/instrument/guitar/rosa_silveredguitar
	ckeywhitelist = list("limetease", "simplypoodle", "gentlemanlyheadcrab")

/datum/loadout_item/donator/silvered_guitar
	name = "Donator Item - Silvered Guitar"
	path = /obj/item/rogue/instrument/guitar/silveredguitar
	ckeywhitelist = list("limetease", "simplypoodle", "gentlemanlyheadcrab")

/datum/loadout_item/donator/mystogan_radiantmask
	name = "Donator Item - Radiant Golden Mask"
	path = /obj/item/clothing/mask/rogue/facemask/goldmask/radiant
	ckeywhitelist = list("mystoganzi", "nooriginality")

/datum/loadout_item/donator/norgi_radiantmask
	name = "Donator Item - Radiant Naledian Mask"
	path = /obj/item/clothing/mask/rogue/lordmask/naledi/radiant
	ckeywhitelist = list("mystoganzi", "nooriginality")

/datum/loadout_item/donator/norgi_radiantmask_kit
	name = "Donator Kit - Radiant Naledian Mask"
	path = /obj/item/enchantingkit/donator_norgi_mask
	ckeywhitelist = list("nooriginality")

/datum/loadout_item/donator/lief_ring
	name = "Donator Item - Blortz Incrusted Blacksteel Ring"
	path = /obj/item/clothing/ring/lief_ring
	ckeywhitelist = list("linxsysart", "pessime959")

/datum/loadout_item/donator/boemanerds
	name = "Donator Kit - Plate Corslet"
	path = /obj/item/enchantingkit/triumph_armorkini_steel
	ckeywhitelist = list("boemanerds", "bulaven")

/datum/loadout_item/donator/boemanerds/iron
	name = "Donator Kit - Iron Plate Corslet"
	path = /obj/item/enchantingkit/triumph_armorkini_iron
	ckeywhitelist = list("boemanerds", "bulaven")

/datum/loadout_item/donator/yoshi_estoc
	name = "Donator Kit - Xylixian Estoc"
	path = /obj/item/enchantingkit/weapon/yoshi_estoc
	ckeywhitelist = list("limetease", "yosheh3") //yosheh3's ckey is Yosheh_3, but in the logic check its checking against yosheh3 so this is a workaround.

/datum/loadout_item/donator/limeastratatabard
	name = "Donator Item - Astratan Tabard"
	path = /obj/item/clothing/cloak/tabard/limeastratatabard
	ckeywhitelist = list("limetease")

/datum/loadout_item/donator/limetabard
	name = "Donator Item - Leathery Tabard"
	path = /obj/item/clothing/cloak/tabard/limetabard

/datum/loadout_item/donator/limeastratahelm
	name = "Donator Item - Astratan Helmet"
	path = /obj/item/enchantingkit/limeastratahelm
	ckeywhitelist = list("limetease")

/datum/loadout_item/donator/guidress
	name = "Donator Item - Gilded Dress"
	path = /obj/item/clothing/cloak/poncho/guidress
	ckeywhitelist = list("guimontag", "limetease")

/datum/loadout_item/donator/ulqbelt
	name = "Donator Item - Potionkeeper's Belt"
	path = /obj/item/storage/belt/rogue/leather/ulqbelt
	ckeywhitelist = list("seraphlemonade")

/datum/loadout_item/donator/ulqsusbelt
	name = "Donator Item - Potionkeeper's Messy Belt"
	path = /obj/item/storage/belt/rogue/leather/ulqsusbelt
	ckeywhitelist = list("seraphlemonade")

/datum/loadout_item/donator/saxyman
	name = "Donator Item - Prototype Strange Mask"
	path = /obj/item/clothing/mask/rogue/facemask/steel/confessor/mrsaxyman
	ckeywhitelist = list("mrsaxyman")

/datum/loadout_item/donator/lockwoodcloak
	name = "Donator Item - Courtly Cloak"
	path = /obj/item/clothing/cloak/rosa/two
	ckeywhitelist = list("xlockwoodx")

/datum/loadout_item/donator/lockwoodjacket
	name = "Donator Item - Sanguine Jacket"
	path = /obj/item/clothing/suit/roguetown/armor/leather/heavy/jacket/courtphysician/female/lockwood
	ckeywhitelist = list("xlockwoodx")

/datum/loadout_item/donator/rosy/bluelily
	name = "Donator Item - Tufted Blue-lily"
	path = /obj/item/clothing/head/roguetown/decoration/bluelily
	ckeywhitelist = list("rosysaturniidae")

/datum/loadout_item/donator/rosy/rosecollar
	name = "Donator Item - Clasped Rosestone Collar"
	path = /obj/item/clothing/neck/roguetown/psicross/eora/rosecollar
	ckeywhitelist = list("rosysaturniidae")

/datum/loadout_item/donator/sigholtcoronet
	name = "Donator Item - Adjustable Blacksteel Coronet"
	path = /obj/item/clothing/head/roguetown/circlet/sigholt_coronet
	ckeywhitelist = list("sigholtstarsong")

/datum/loadout_item/donator/lunarmuzzle
	name = "Donator Item - Ceremonial Lunar Muzzle"
	path = /obj/item/clothing/mask/rogue/lunarmuzzle
	ckeywhitelist = list("clemtheduck", "persephoneq")

/datum/loadout_item/donator/cmuzzle
	name = "Donator Item - Basic Muzzle"
	path = /obj/item/clothing/mask/rogue/cmuzzle
	ckeywhitelist = list("clemtheduck", "ryan180602")

/datum/loadout_item/donator/bloakplate
	name = "Donator Kit - Woad Blessed Cuirass"
	path = /obj/item/enchantingkit/bloakplate
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/bloakhelm
	name = "Donator Kit - Woad Blessed Barbute"
	path = /obj/item/enchantingkit/bloakbarbute
	ckeywhitelist = list("koruu", "gabopwn", "dakken12")

/datum/loadout_item/donator/easternpipe
	name = "Donator Item - Ornate Eastern Pipe"
	path = /obj/item/clothing/mask/cigarette/pipe/donator_eastern
	ckeywhitelist = list("eldritchlullaby", "ryan180602", "thestripes", "clemtheduck", "ceehaw", "hawkefire", "persephoneq")

/datum/loadout_item/donator/forgefiendrobe
	name = "Donator Item - Forgefiend Robes"
	path = /obj/item/clothing/cloak/forgefiend
	ckeywhitelist = list("tamaya")

/datum/loadout_item/donator/universal/forgefiendhood
	name = "Donator Item - Forgefiend Hood"
	path = /obj/item/clothing/head/roguetown/roguehood/forgefiend

/datum/loadout_item/donator/trueterrydactyl_rapier
	name = "Donator Kit - Fatalis"
	path = /obj/item/enchantingkit/terry_rapier
	ckeywhitelist = list("trueterrydactyl")

/datum/loadout_item/donator/slagsword
	name = "Donator Kit - Slag Sword"
	path = /obj/item/enchantingkit/slagsword
	ckeywhitelist = list("flybrokenwings", "revennui")

/datum/loadout_item/donator/norgi_leaf_cloak
	name = "Donator Item - Leafed Cloak"
	path = /obj/item/clothing/cloak/raincloak/leaf
	ckeywhitelist = list("nooriginality", "zoetheorc", "bungofungo", "koruu") // Originally made with assets from ZoeTheOrc's cloak (with their permission).

/datum/loadout_item/donator/norgi_deccrossbow
	name = "Donator Kit - Decorated Crossbow"
	path = /obj/item/enchantingkit/donator_norgi_deccrossbow
	ckeywhitelist = list("nooriginality")

/datum/loadout_item/donator/norgi_burgeonet
	name = "Donator Kit, Visored Burgeonet"
	path = /obj/item/enchantingkit/donator_norgi_burgeonet
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/norgi_burgeonetdec
	name = "Donator Kit, Decorated Burgeonet"
	path = /obj/item/enchantingkit/donator_norgi_burgeonetdec
	ckeywhitelist = list("nooriginality", "elox2000", "bloom77")

/datum/loadout_item/donator/grasshand_gobstaff
	name = "Donator Kit, Goblin Warstaff"
	path = /obj/item/enchantingkit/weapon/grasshand_gobstaff
	ckeywhitelist = list("grasshand")

/datum/loadout_item/donator/litepurple_longsword
	name = "Donator Kit, Swept-hilt Longsword"
	path = /obj/item/enchantingkit/weapon/litepurple_longsword
	ckeywhitelist = list("purplepineapple")

/datum/loadout_item/donator/teoti_gloves
	name = "Donator Item - Stately Gloves"
	path = /obj/item/clothing/gloves/roguetown/rosa/ten
	ckeywhitelist = list("teoti")

/datum/loadout_item/donator/teoti_shoes
	name = "Donator Item - Stately Shoes"
	path = /obj/item/clothing/shoes/roguetown/rosa/ten
	ckeywhitelist = list("teoti")

/datum/loadout_item/donator/teoti_coat
	name = "Donator Item - Stately Coat"
	path = /obj/item/clothing/suit/roguetown/shirt/tunic/rosacoat/four
	ckeywhitelist = list("teoti")

/datum/loadout_item/donator/limerobes
	name = "Donator Clothing - Yukata"
	path = /obj/item/clothing/cloak/eastcloak2/limerobes
	ckeywhitelist = list("limetease", "koruu")
