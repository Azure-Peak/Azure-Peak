/datum/action/cooldown/spell/kinetic_blast/greater
	button_icon = 'icons/mob/actions/mage_kinesis.dmi'
	name = "Greater Kinetic Blast"
	desc = "Bombard a wide area with crosses of force that spiral randomly and hit in a diagonal or straight line. The center will always be struck, it is heavily telegraphed and can be avoided. It will strike five times, using every pattern once."
	button_icon_state = "mass_gravity"
	glow_intensity = GLOW_INTENSITY_VERY_HIGH

	primary_resource_cost = SPELLCOST_ULTIMATE

	invocations = list("Pulsare Omnia!")

	charge_time = CHARGETIME_HEAVY
	charge_slowdown = CHARGING_SLOWDOWN_HEAVY
	cooldown_time = 30 SECONDS

	spell_impact_intensity = SPELL_IMPACT_HIGH
	displayed_damage = SPELL_DMG(40)

	blast_damage = SPELL_DMG(40)
	arm_length = 4
	beat_count = 5
	beat_volume = 100
