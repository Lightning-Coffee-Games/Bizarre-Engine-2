/// @description						Draw rainbow radius using HSV color function.
/// @param {Real}						_bg_x								X display position.
/// @param {Real}						_bg_y								Y display position.
/// @param {Real}						_bg_w								Width end position.
/// @param {Real}						_bg_h								Height end position.
/// @param {Real}						_bg_hue_speed						Transition animation between hue_min and hue_max (by default increments the set value).
/// @param {Real}						_bg_hue_start_value					HSV HUE start value of animation.
/// @param {Real}						_bg_hue_min_value					HSV HUE minimum value of animation.
/// @param {Real}						_bg_hue_max_value					HSV HUE maximum value of animation.
/// @param {Real}						_bg_hue_secondary_value				Value of difference between hue_start.
/// @param {Real}						_bg_saturation_value				HSV Saturation value.
/// @param {Real}						_bg_value							HSV value.
/// @param {Bool}						_bg_outline							Enable outline mode.
/// @param {Real}						_radius_x							X radius.
/// @param {Real}						_radius_y							Y radius.
/// @return {Undefined}

function be_draw_rainbow_radius(_bg_x, _bg_y, _bg_w, _bg_h, _bg_hue_speed, _bg_hue_start_value = 0, _bg_hue_min_value = 0, _bg_hue_max_value = 256, _bg_hue_secondary_value = 32, _bg_saturation_value = 256, _bg_value = 256, _bg_outline = false, _radius_x = 0, _radius_y = _radius_x){
	
	var _range, _time, _base, _hue1, _hue2;
	_range = _bg_hue_max_value - _bg_hue_min_value;
	_time = (current_time / 1000) * BE_PROJECT_BASE_FPS * abs(_bg_hue_speed);
	_base = _bg_hue_start_value - _bg_hue_min_value + _time;
	_hue1 = _bg_hue_min_value + (_base mod _range);
	_hue2 = _bg_hue_min_value + ((_base - _bg_hue_secondary_value + _range) mod _range);
	
	var _color1, _color2;
	_color1 = make_color_hsv(_hue1, _bg_saturation_value, _bg_value);
	_color2 = make_color_hsv(_hue2, _bg_saturation_value, _bg_value);
	
	draw_roundrect_color_ext(_bg_x, _bg_y, _bg_w, _bg_h, _radius_x, _radius_y, _color1, _color2, _bg_outline);
}