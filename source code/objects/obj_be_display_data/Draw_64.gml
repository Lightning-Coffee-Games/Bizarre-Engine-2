/// @description display data

depth = BE_DISPLAY_DATA_DEPTH;

draw_set_color(c_white);
draw_set_font(fnt_be_ui_data);
draw_set_halign(fa_left);

var _info_1, _info_2, _info_3, _info_4, _info_5;
_info_1 = $"FPS: {fps} [{fps_real}]";
_info_2 = $"Delta: {DELTA} @ {display_get_frequency()}Hz";
_info_3 = $"Display: {display_get_width()}x{display_get_height()}";
_info_4 = $"Scene: {display_get_gui_width()}x{display_get_gui_height()}";
_info_5 = $"Window: {window_get_width()}x{window_get_height()}";

var _x, _y, _sep, _value, _current_text;
_x = 32;
_y = 32;
_sep = 2;
_value = BE_DEBUG_LEVEL;

if (_value > 0)
	{	
		switch (_value)
			{	
				case 1:
					_current_text = $"{_info_1}";
				break;
		
				case 2:
					_current_text = $"{_info_1}\n{_info_2}";
				break;
		
				case 3:
					_current_text = $"{_info_1}\n{_info_2}\n{_info_3}\n{_info_4}\n{_info_5}";
				break;
				
				default:
					_current_text = "";
					be_show_error( "Current debug level is greater than 3");
				break;
			}
		
		draw_text_color(_x + _sep, _y + _sep, string(_current_text), c_black, c_black, c_black, c_black, 1);
		draw_text(_x, _y, string(_current_text));
	}