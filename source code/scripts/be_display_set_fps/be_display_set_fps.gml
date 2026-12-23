/// @description						Set Bizarre Engine 2 FPS.
/// @param {Real}						_value								Target FPS (0 = Auto).
/// @param {Constant.GameSpeed}			_type								FPS type.
/// @return {Undefined}

function be_display_set_fps(_value, _type = gamespeed_microseconds) {
	
	var _fps = abs(_value);
	if (_fps == 0) _fps = display_get_frequency();
	if (_fps <= 0) _fps = BE_PROJECT_BASE_FPS;
	
	if (_type == gamespeed_fps)
		{
			game_set_speed(round(_fps), _type);
		}
	else
		{
			game_set_speed(round(1000000 / _fps), _type);
		}
}