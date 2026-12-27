/// @description						Draw a text ext transformed with a basic shadow. 
///										NOTE: This function will set Alpha value to _alpha, remember to change draw alpha value after using this function.
/// @param {Real}						_x										X position.
/// @param {Real}						_y										Y position.
/// @param {String}						_string									String to draw.
/// @param {Real}						_sep_text								Distance between lines of text.
/// @param {Real}						_w										Width value.
/// @param {Real}						_sep_x									Shadow separation X.
/// @param {Real}						_sep_y									Shadow separation Y.
/// @param {Real}						_scale_x								Text scale X.
/// @param {Real}						_scale_y								Text scale Y.
/// @param {Real}						_angle									Text angle.
/// @param {Constant.Color}				_color									Text color.
/// @param {Constant.Color}				_color_shadow							Shadow text color.
/// @param {Real}						_alpha									Text alpha value.
/// @return {Undefined}

function be_draw_text_shadow_ext_transformed(_x, _y, _string, _sep_text, _w, _sep_x = 3, _sep_y = _sep_x, _scale_x = 1, _scale_y = _scale_x, _angle = 0, _color = c_white, _color_shadow = c_black, _alpha = 1){
	
	var _old_alpha, _old_color;
	_old_alpha = draw_get_alpha();
	_old_color = draw_get_color();
	
	draw_set_alpha(_alpha);
	draw_set_color(_color_shadow);
	draw_text_ext_transformed(_x + _sep_x, _y + _sep_y, _string, _sep_text, _w, _scale_x, _scale_y, _angle);
	draw_set_color(_color);
	draw_text_ext_transformed(_x, _y, _string, _sep_text, _w, _scale_x, _scale_y, _angle);
	
	draw_set_alpha(_old_alpha);
	draw_set_color(_old_color);
}