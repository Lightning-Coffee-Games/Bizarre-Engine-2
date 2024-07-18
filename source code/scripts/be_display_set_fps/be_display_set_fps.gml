/// @description						Set Bizarre Engine 2 FPS.
/// @param {Real}						_value								Target FPS (0 = Auto).
/// @return {Undefined}

function be_display_set_fps(_value) {
	
	if (_value == 0) game_set_speed(abs(round(display_get_frequency())), gamespeed_fps) else game_set_speed(abs(round(_value)), gamespeed_fps);
}