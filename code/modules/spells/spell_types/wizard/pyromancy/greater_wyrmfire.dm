/datum/action/cooldown/spell/projectile/fireball/barrage/greater
	name = "Greater Wyrmfire"
	desc = "Loose a greater barrage of fire that engulfs a 5x5 area. Every strikes leave its victim Vulnerable. Toggle firing mode (Shift+G) to switch:\n\
	Greater Fireball: Slow, direct fire for 104 damage and 60 area damage around the target.\n\
	Greater Artillery Fireball: Arced bombardment with heavy structural damage and smoke for 92 damage and 60 area damage.\n\
	Greater Pillar of Flame: Ground-target a delayed eruption dealing 128 damage after a short warning, leaving a lingering curtain of flame across the whole area.\n\
	Fire spells apply scorched effects - at 4 scorched, an armor piercing wound is applied to the head or chest: whichever you are aiming at, and randomly if aiming elsewhere."
	glow_intensity = GLOW_INTENSITY_VERY_HIGH
	spell_impact_intensity = SPELL_IMPACT_HIGH
	projectile_type = /obj/projectile/magic/aoe/fireball/rogue/greater
	projectile_type_arc = /obj/projectile/magic/aoe/fireball/rogue/greater/arc
	primary_resource_cost = SPELLCOST_MAJOR_PROJECTILE * 2
	invocations = list("Sphaera Ignis Maxima!")
	charge_time = CHARGETIME_HEAVY
	charge_slowdown = CHARGING_SLOWDOWN_HEAVY
	cooldown_time = 30 SECONDS
	modes = list(
		list("name" = "Greater Fireball", "tag" = "BALL", "proj" = /obj/projectile/magic/aoe/fireball/rogue/greater, "proj_arc" = /obj/projectile/magic/aoe/fireball/rogue/greater/arc, "arc" = FALSE, "icon" = "fireball", "cost" = SPELLCOST_MAJOR_PROJECTILE * 2, "cooldown" = 30 SECONDS, "charge" = CHARGETIME_HEAVY, "slowdown" = CHARGING_SLOWDOWN_HEAVY, "sound" = 'sound/magic/fireball.ogg', "invocation" = "Sphaera Ignis Maxima!", "color" = "#ff4a1c"),
		list("name" = "Greater Artillery Fireball", "tag" = "ARTY", "proj" = /obj/projectile/magic/aoe/fireball/rogue/artillery/greater, "proj_arc" = /obj/projectile/magic/aoe/fireball/rogue/artillery/greater/arc, "arc" = TRUE, "icon" = "fireball_artillery", "cost" = SPELLCOST_MAJOR_PROJECTILE * 2, "cooldown" = 30 SECONDS, "charge" = CHARGETIME_HEAVY, "slowdown" = CHARGING_SLOWDOWN_HEAVY, "sound" = 'sound/magic/fireball.ogg', "invocation" = "Ignis Sphaera Bombardae Maxima!", "color" = "#ff4a1c"),
		list("name" = "Greater Pillar of Flame", "tag" = "PILR", "proj" = /obj/projectile/magic/aoe/fireball/rogue/greater, "proj_arc" = /obj/projectile/magic/aoe/fireball/rogue/greater/arc, "arc" = FALSE, "ground" = TRUE, "icon" = "fireball_greater", "cost" = SPELLCOST_MAJOR_PROJECTILE * 2, "cooldown" = 30 SECONDS, "charge" = CHARGETIME_HEAVY, "slowdown" = CHARGING_SLOWDOWN_HEAVY, "sound" = 'sound/magic/fireball.ogg', "invocation" = "Flamma Vorax Maxima!", "color" = "#ff4a1c"),
	)
	pillar_radius = 2
	pillar_damage = SPELL_DMG(160)

/obj/projectile/magic/aoe/fireball/rogue/greater
	name = "great fireball"
	icon = 'icons/obj/magic_projectiles64.dmi'
	pixel_w = -16
	pixel_z = -16
	light_outer_range = 4
	speed = 3.5
	damage = SPELL_DMG(130)
	arcyne_aoe_radius = 2
	arcyne_aoe_damage = SPELL_DMG(75)
	structural_damage = 150
	blast_name = "Greater Fireball"

/obj/projectile/magic/aoe/fireball/rogue/greater/arc
	name = "arced great fireball"
	arcshot = TRUE

/obj/projectile/magic/aoe/fireball/rogue/artillery/greater
	name = "great artillery fireball"
	icon = 'icons/obj/magic_projectiles64.dmi'
	pixel_w = -16
	pixel_z = -16
	light_outer_range = 4
	damage = SPELL_DMG(115)
	arcyne_aoe_radius = 2
	arcyne_aoe_damage = SPELL_DMG(75)
	structural_damage = 600
	structural_damage_radius = 2
	blast_name = "Greater Fireball"

/obj/projectile/magic/aoe/fireball/rogue/artillery/greater/arc
	name = "arced great artillery fireball"
	arcshot = TRUE
