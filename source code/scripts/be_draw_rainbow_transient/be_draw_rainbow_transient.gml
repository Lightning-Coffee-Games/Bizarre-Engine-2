/// @description						Draw a transient rainbow background using HSV color function.
/// @param {Real}						_bg_x								X position.
/// @param {Real}						_bg_y								Y position.
/// @param {Real}						_bg_w								Width position.
/// @param {Real}						_bg_h								Height position.
/// @param {Real}						_bg_hue_speed						Transition animation between hue_min and hue_max (by default increments the set value).
/// @param {Real}						_bg_hue_start_value					HSV HUE start value of animation.
/// @param {Real}						_bg_hue_min_value					HSV HUE minimum value of animation.
/// @param {Real}						_bg_hue_max_value					HSV HUE maximum value of animation.
/// @param {Real}						_bg_saturation_value				HSV Saturation value.
/// @param {Real}						_bg_value							HSV value.
/// @param {Bool}						_bg_outline							Enable outline mode.
/// @return {Undefined}

function be_draw_rainbow_transient(_bg_x, _bg_y, _bg_w, _bg_h, _bg_hue_speed, _bg_hue_start_value = 0, _bg_hue_min_value = 0, _bg_hue_max_value = 256, _bg_saturation_value = 256, _bg_value = 256, _bg_outline = false){
	
	var _range, _time, _p, _hue;
	_range = _bg_hue_max_value - _bg_hue_min_value;
	_time = (current_time / 1000) * BE_PROJECT_BASE_FPS * abs(_bg_hue_speed);
	_p = (_bg_hue_start_value - _bg_hue_min_value + _time) mod (2 * _range);
	_hue = _bg_hue_min_value + ((_p <= _range) ? _p : 2 * _range - _p);
	
	var _color = make_color_hsv(_hue, _bg_saturation_value, _bg_value);
	draw_rectangle_color(_bg_x, _bg_y, _bg_w, _bg_h, _color, _color, _color, _color, _bg_outline);
}