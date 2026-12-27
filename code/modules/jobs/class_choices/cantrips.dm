/datum/class_choice/cantrip
	name = "Cantrip"
	desc = "Arcyne Awakening"
	options = list(
		"Spitfire" = list("spells" = list(/datum/action/cooldown/spell/projectile/spitfire)),
		"Frost Bolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/frostbolt)),
		"Thunderbolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/thunderbolt)),
		"Greater Arcyne Bolt" = list("spells" = list(/datum/action/cooldown/spell/projectile/greater_arcyne_bolt)),
		"Arcyne Lance" = list("spells" = list(/datum/action/cooldown/spell/projectile/arcyne_lance)),
	)

/datum/class_choice/cantrip/witch
	requires = list("Witch Type" = "Mystagogue")

/datum/class_choice/cantrip/maestro
	requires = list("Genre" = "Cipher")

/datum/class_choice/cantrip/refugee
	requires = list("Past" = "Wandering Yogi (Vizier)")
