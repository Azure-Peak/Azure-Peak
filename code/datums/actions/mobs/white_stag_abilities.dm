/datum/action/cooldown/spell/telegraphed_strike/mob_ability/boar_charge/white_stag
	telegraph_sound = list('sound/vo/mobs/saiga/attack (1).ogg')

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/white_stag
	name = "Antler Sweep"
	desc = "Swings its antlers in a full ring around itself."
	cooldown_time = 25 SECONDS
	damage = 80
	strike_armor_pen = PEN_NONE
	telegraph_sound = list('sound/combat/rend_hit.ogg')
	band_sound = list('sound/combat/wooshes/bladed/wooshlarge (3).ogg')
	hit_sound = list('sound/combat/sp_gsword_hit.ogg')

/datum/action/cooldown/spell/telegraphed_strike/mob_ability/minotaur_sweep/white_stag/get_sweep_bands()
	var/list/inner = list(list(-1, 1), list(0, 1), list(1, 1), list(1, 0), list(1, -1), list(0, -1), list(-1, -1), list(-1, 0))
	var/list/outer = list(list(-1, 2), list(0, 2), list(1, 2), list(2, 1), list(2, 0), list(2, -1), list(1, -2), list(0, -2), list(-1, -2), list(-2, -1), list(-2, 0), list(-2, 1))
	return list(inner, outer, inner)
