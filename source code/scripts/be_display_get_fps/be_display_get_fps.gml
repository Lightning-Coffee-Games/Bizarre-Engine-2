/// @description						Get Bizarre Engine 2 FPS.
/// @param {Real}						_type								Choose FPS return type using DISPLAY_GET enum.
/// @return {Undefined}

function be_display_get_fps(_type) {
	
	var _result;
	
	switch (_type)
		{
			case DISPLAY_GET.SCREEN_FREQUENCY:
				_result = display_get_frequency();
			break;
			
			case DISPLAY_GET.GAME_SPEED:
				_result = game_get_speed(gamespeed_fps);
			break;
		}
	
	return _result;
}