/// @description						Draw a text transformed with a basic shadow.
/// @param {Real}						_x										X position.
/// @param {Real}						_y										Y position.
/// @param {String}						_string									String to draw.
/// @param {Real}						_sep_x									Shadow separation X.
/// @param {Real}						_sep_y									Shadow separation Y.
/// @param {Real}						_scale_x								Text scale X.
/// @param {Real}						_scale_y								Text scale Y.
/// @param {Real}						_angle									Text angle.
/// @param {Constant.Color}				_color									Text color.
/// @param {Constant.Color}				_color_shadow							Shadow text color.
/// @param {Real}						_alpha									Text alpha value.
/// @return {Undefined}

function be_draw_text_shadow_transformed(_x, _y, _string, _sep_x = 3, _sep_y = _sep_x, _scale_x = 1, _scale_y = _scale_x, _angle = 0, _color = c_white, _color_shadow = c_black, _alpha = 1){
	
	draw_text_transformed_color(_x + _sep_x, _y + _sep_y, _string, _scale_x, _scale_y, _angle, _color_shadow, _color_shadow, _color_shadow, _color_shadow, _alpha);
	draw_text_transformed_color(_x, _y, _string, _scale_x, _scale_y, _angle, _color, _color, _color, _color, _alpha);
}