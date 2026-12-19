#define SKY_BLOCKED 0
#define SKY_VISIBLE 1
#define SKY_VISIBLE_BORDER 2

#define PARTICLEWEATHER_RAIN "weather_rain"
#define PARTICLEWEATHER_SNOW "weather_snow"
#define PARTICLEWEATHER_BLOODRAIN "weather_blood"
#define PARTICLEWEATHER_LEAVES "weather_leaves"
#define PARTICLEWEATHER_SAKURA "weather_sakura"

GLOBAL_LIST_EMPTY(weather_act_upon_list)

#define WEATHER_EFFECT_SCREEN_LOC "CENTER-2:-16, CENTER"
#define WEATHER_EFFECT_SCREEN_OFFSET_X -80

#define FOG_TEXTURE_SIZE 480
#define FOG_SCROLL_TIME_NEAR (21 SECONDS)
#define FOG_SCROLL_TIME_FAR (34 SECONDS)
#define FOG_FADE_IN_TIME (10 SECONDS)
#define FOG_FADE_OUT_TIME (20 SECONDS)

#define WEATHER_TILE_ICON 'icons/effects/weather_tiles.dmi'
#define WEATHER_TILE_RAIN "rain"
#define WEATHER_TILE_SNOW "snow"
#define WEATHER_TILE_HAIL "hail"
#define WEATHER_TILE_VARIANTS 3
#define WEATHER_TILE_ROWS 3
#define WEATHER_TILE_MEDIUM_SEVERITY 34
#define WEATHER_TILE_HEAVY_SEVERITY 67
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
