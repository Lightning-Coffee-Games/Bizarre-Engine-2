// SAFE REMOVE: This code has no Bizarre Engine 2 dependencies.

/// @description						Draw a basic menu.
/// @param {Real}						_text_x								X display position.
/// @param {Real}						_text_y								Y display position.
/// @param {Array}						_text_display						Text menu options.
/// @param {Real}						_text_limit							Limit to display.
/// @param {Real}						_text_selected						Current menu option selected.
/// @param {Real}						_text_selected_xsep					X separation of the current menu option selected.
/// @param {Real}						_text_ysep							Y separation between options.
/// @param {Constant.Color}				_text_color							Color of unselected text.
/// @param {Constant.Color}				_text_color_selected				Color of selected text.
/// @param {Real}						_text_alpha							Text alpha.
/// @param {Bool}						_text_use_shadow					Use shadow text.
/// @param {Real}						_text_shadow_sep_x					X separation of shadow between text (px).
/// @param {Real}						_text_shadow_sep_y					Y separation of shadow between text (px).
/// @param {Constant.Color}				_text_shadow_color					Color of shadow text.
/// @param {Real}						_text_scale							Scale of text.
/// @param {Real}						_text_angle							Text angle.
/// @return {Undefined}

function be_draw_menu_transformed(_text_x, _text_y, _text_display, _text_limit, _text_selected, _text_selected_xsep, _text_ysep, _text_color, _text_color_selected, _text_alpha = 1, _text_use_shadow = false, _text_shadow_sep_x = 2, _text_shadow_sep_y = _text_shadow_sep_x, _text_shadow_color = c_black, _text_scale = 1, _text_angle = 0){
	
	var _txt_col, _txt_x_select;
	
	if is_array(_text_display)
		{
			for (var _i = 0; _i <= _text_limit; _i++)
				{
					if (_i == _text_selected)
						{
							_txt_col = _text_color_selected;
							_txt_x_select = _text_selected_xsep;
						}
					else
						{
							_txt_col = _text_color;
							_txt_x_select = 0;
						}
					
					if (_text_use_shadow)
						{
							draw_text_transformed_color(_text_x + _txt_x_select + _text_shadow_sep_x, _text_y + (_text_ysep * _i) + _text_shadow_sep_y, string(_text_display[_i]), _text_scale,  _text_scale, _text_angle, _text_shadow_color, _text_shadow_color, _text_shadow_color, _text_shadow_color, _text_alpha);
						}
					
					draw_text_transformed_color(_text_x + _txt_x_select, _text_y + (_text_ysep * _i), string(_text_display[_i]), _text_scale,  _text_scale, _text_angle, _txt_col, _txt_col, _txt_col, _txt_col, _text_alpha);
				}
		}
}