/// @description display data

depth = BE_DISPLAY_DATA_DEPTH;

draw_set_color(c_white);
draw_set_font(fnt_be_ui_data);
draw_set_halign(fa_left);

var _info_1, _info_2, _info_3, _info_4, _info_5;
_info_1 = $"FPS: {fps} [{fps_real}]";
_info_2 = $"Delta: {BE_DELTA} [{BE_PROJECT_BASE_FPS}]";
_info_3 = $"Display: {display_get_width()}x{display_get_height()} @ {be_display_get_fps(DISPLAY_GET.SCREEN_FREQUENCY)}Hz";
_info_4 = $"Scene: {display_get_gui_width()}x{display_get_gui_height()}";
_info_5 = $"Window: {window_get_width()}x{window_get_height()}";

var _x, _y, _sep, _current_text;
_x = 32;
_y = 32;
_sep = 2;

if !(display_value == DISPLAY_DATA_MODE.NONE)
	{	
		switch (display_value)
			{	
				case DISPLAY_DATA_MODE.FPS:
					_current_text = $"{_info_1}";
				break;
		
				case DISPLAY_DATA_MODE.DELTA:
					_current_text = $"{_info_2}";
				break;
		
				case DISPLAY_DATA_MODE.SCREEN:
					_current_text = $"{_info_3}\n{_info_4}\n{_info_5}";
				break;
		
				case DISPLAY_DATA_MODE.ALL_MODES:
					_current_text = $"{_info_1}\n{_info_2}\n{_info_3}\n{_info_4}\n{_info_5}";
				break;
		
				case DISPLAY_DATA_MODE.CUSTOM:
					_current_text = $"{display_custom_info}";
				break;
		
				case DISPLAY_DATA_MODE.ALL_MODES_CUSTOM:
					_current_text = $"{_info_1}\n{_info_2}\n{_info_3}\n{_info_4}\n{_info_5}\n{display_custom_info}";
				break;
				
				default:
					_current_text = $"ERROR: invalid debug level value [{display_value}].";
				break;
			}
		
		draw_text_color(_x + _sep, _y + _sep, string(_current_text), c_black, c_black, c_black, c_black, 1);
		draw_text(_x, _y, string(_current_text));
	}