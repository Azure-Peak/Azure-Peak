#define SKY_BLOCKED 0
#define SKY_VISIBLE 1
#define SKY_VISIBLE_BORDER 2

#define WEATHER_RAIN "weather_rain"
#define WEATHER_SNOW "weather_snow"
#define WEATHER_BLOODRAIN "weather_blood"
#define WEATHER_LEAVES "weather_leaves"
#define WEATHER_SAKURA "weather_sakura"

GLOBAL_LIST_EMPTY(weather_act_upon_list)

#define FOG_TEXTURE_SIZE 480
#define FOG_SCROLL_TIME_NEAR (21 SECONDS)
#define FOG_SCROLL_TIME_FAR (34 SECONDS)
#define FOG_FADE_IN_TIME (10 SECONDS)
#define FOG_FADE_OUT_TIME (20 SECONDS)

#define WEATHER_TILE_RAIN_LARGE 'icons/effects/weather_rain_large.dmi'
#define WEATHER_TILE_RAIN_SMALL 'icons/effects/weather_rain_small.dmi'
#define WEATHER_TILE_HAIL_LARGE 'icons/effects/weather_hail_large.dmi'
#define WEATHER_TILE_HAIL_SMALL 'icons/effects/weather_hail_small.dmi'
#define WEATHER_TILE_LATTICE_LARGE 5
#define WEATHER_TILE_LATTICE_SMALL 4
#define WEATHER_TILE_MEDIUM_SEVERITY_MOD 0.5
#define WEATHER_TILE_HEAVY_SEVERITY_MOD 0.8
#define WEATHER_TILE_FADE_IN_TIME (5 SECONDS)
#define WEATHER_TILE_FADE_OUT_TIME (10 SECONDS)

#define WEATHER_SPRITE_ICON 'icons/effects/particles/particle.dmi'
#define WEATHER_SPRITE_MARGIN 16
#define WEATHER_SPRITE_FADE_TIME (3 SECONDS)

#define WEATHER_LEAVES_STATES list("leaf1" = 7, "leaf2" = 1, "leaf3" = 1)
#define WEATHER_LEAVES_DENSITIES list(0.5, 1.1, 1.6)
#define WEATHER_LEAVES_SPEED list(18, 28)
#define WEATHER_LEAVES_SWAY list(0, 6)
#define WEATHER_LEAVES_SWAY_TIME list(3 SECONDS, 7 SECONDS)
#define WEATHER_LEAVES_SPIN_TIME list(5 SECONDS, 7 SECONDS)

#define WEATHER_SAKURA_STATES list("petals1" = 1)
#define WEATHER_SAKURA_DENSITIES list(1.2, 1.6, 1.9)
#define WEATHER_SAKURA_SPEED list(8, 13)
#define WEATHER_SAKURA_SWAY list(2, 8)
#define WEATHER_SAKURA_SWAY_TIME list(4 SECONDS, 8 SECONDS)
#define WEATHER_SAKURA_SPIN_TIME list(5 SECONDS, 7 SECONDS)

#define WEATHER_SNOW_STATES list("cross" = 2, "snow_1" = 5, "snow_2" = 2, "snow_3" = 2)
#define WEATHER_SNOW_DENSITIES list(0.65, 1.5, 1.75)
#define WEATHER_SNOW_SPEED list(40, 55)
#define WEATHER_SNOW_SWAY list(3, 10)
#define WEATHER_SNOW_SWAY_TIME list(1.5 SECONDS, 4 SECONDS)
#define WEATHER_SNOW_SPIN_TIME list(4 SECONDS, 10 SECONDS)

/// Weather immunities, also protect mobs inside them.
#define TRAIT_SNOWSTORM_IMMUNE "snowstorm_immune"
#define TRAIT_WEATHER_IMMUNE "weather_immune" //Immune to ALL weather effects.
#define TRAIT_RAINSTORM_IMMUNE "rainstorm_immune"

#define SUNLIGHT_DARK_MATRIX \
	list						\
	(						\
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 0, \
		0, 0, 0, 1			\
	)
