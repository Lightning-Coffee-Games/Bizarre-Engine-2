/// @description defiene vals

global.delta_factor = 1;
#macro DELTA global.delta_factor

set_from = abs(BE_MAX_FPS); // 0 <-- ZERO EQUALS FPS UNLOCKED

if (set_from == 0)
	{
		game_set_speed(abs(round(display_get_frequency())), gamespeed_fps);
	}
else
	{
		game_set_speed(set_from, gamespeed_fps);
	}