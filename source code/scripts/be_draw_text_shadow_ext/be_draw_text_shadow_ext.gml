// SAFE REMOVE: This code has no Bizarre Engine 2 dependencies.

/// @description						Make scanlines effect.
/// @param {Real}						_x										X position.
/// @param {Real}						_y										Y position.
/// @param {String}						_string									String to draw.
/// @param {Real}						_sep_text								Distance between lines of text.
/// @param {Real}						_w										Width value.
/// @param {Real}						_sep_x									Shadow separation X.
/// @param {Real}						_sep_y									Shadow separation Y.
/// @param {Constant.Color}				_color									Text color.
/// @param {Constant.Color}				_color_shadow							Shadow text color.
/// @param {Real}						_alpha									Text alpha value.
/// @return {Undefined}

function be_draw_text_shadow_ext(_x, _y, _string, _sep_text, _w, _sep_x = 3, _sep_y = _sep_x, _color = c_white, _color_shadow = c_black, _alpha = 1){
	
	draw_text_ext_color(_x + _sep_x, _y + _sep_y, _string, _sep_text, _w, _color_shadow, _color_shadow, _color_shadow, _color_shadow, _alpha);
	draw_text_ext_color(_x, _y, _string, _sep_text, _w, _color, _color, _color, _color, _alpha);

}