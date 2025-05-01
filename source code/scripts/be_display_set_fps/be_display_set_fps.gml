/// @description						Set Bizarre Engine 2 FPS.
/// @param {Real}						_value								Target FPS (0 = Auto).
/// @param {Constant.GameSpeed}			_type								FPS type.
/// @return {Undefined}

function be_display_set_fps(_value, _type = gamespeed_microseconds) {
	
	if (_type == gamespeed_fps)
		{
			if (_value == 0) game_set_speed(abs(round(display_get_frequency())), _type) else game_set_speed(abs(round(_value)), _type);
		}
	else
		{
			var _ms = ((_value == 0) ? (1 / display_get_frequency()) * 1000000 : (1 / _value) * 1000000);
			game_set_speed(round(_ms), _type);
		}
}