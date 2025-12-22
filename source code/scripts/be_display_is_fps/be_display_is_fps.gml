/// @description						Check if transition speed is the given.
/// @param {Real}						_type								Display check type (using DISPLAY_GET enum).
/// @param {Real}						_value								FPS value to compare.
/// @return {Bool}

function be_display_is_fps(_type, _value) {
	return (be_display_get_fps(_type) == _value);
}