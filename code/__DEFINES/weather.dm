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
#define WEATHER_TILE_SNOW_LARGE 'icons/effects/weather_snow_large.dmi'
#define WEATHER_TILE_SNOW_SMALL 'icons/effects/weather_snow_small.dmi'
#define WEATHER_TILE_HAIL_LARGE 'icons/effects/weather_hail_large.dmi'
#define WEATHER_TILE_HAIL_SMALL 'icons/effects/weather_hail_small.dmi'
#define WEATHER_TILE_LEAVES_LARGE 'icons/effects/weather_leaves_large.dmi'
#define WEATHER_TILE_LEAVES_SMALL 'icons/effects/weather_leaves_small.dmi'
#define WEATHER_TILE_SAKURA_LARGE 'icons/effects/weather_sakura_large.dmi'
#define WEATHER_TILE_SAKURA_SMALL 'icons/effects/weather_sakura_small.dmi'
#define WEATHER_TILE_LATTICE_LARGE 5
#define WEATHER_TILE_LATTICE_SMALL 4
#define WEATHER_TILE_MEDIUM_SEVERITY_MOD 0.5
#define WEATHER_TILE_HEAVY_SEVERITY_MOD 0.8
#define WEATHER_TILE_FADE_IN_TIME (5 SECONDS)
#define WEATHER_TILE_FADE_OUT_TIME (10 SECONDS)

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
