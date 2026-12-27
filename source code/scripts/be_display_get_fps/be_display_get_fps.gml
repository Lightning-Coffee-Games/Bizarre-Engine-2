/// @description						Get Bizarre Engine 2 display frame values.
/// @param {Real}						_type								FPS value return type (using DISPLAY_GET enum).
/// @return {Real}

function be_display_get_fps(_type) {
	
	var _result;
	
	switch (_type)
		{
			case DISPLAY_GET.SCREEN_FREQUENCY:
				_result = display_get_frequency();
			break;
			
			case DISPLAY_GET.GAMESPEED_FPS:
				_result = game_get_speed(gamespeed_fps);
			break;
			
			case DISPLAY_GET.GAMESPEED_MICROSECONDS:
				_result = game_get_speed(gamespeed_microseconds);
			break;
		}
	
	return _result;
}