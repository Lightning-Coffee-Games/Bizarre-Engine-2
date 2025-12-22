/// @description						Draws the display data stats values (use on Draw GUI event).
///										WARNING: This function is meant for DEBUGGING purposes and should not be used on the final game.
/// @param {Real}						_display_x							X display position.
/// @param {Real}						_display_y							Y display position.
/// @param {Real}						_text_alpha							Text alpha.
/// @param {Real}						_text_depth							Text depth.
/// @param {Constant.Color}				_text_color							Color of unselected text.
/// @param {Real}						_text_shadow_sep_x					X separation of shadow between text in pixels.
/// @param {Real}						_text_shadow_sep_y					Y separation of shadow between text in pixels.
/// @param {Constant.Color}				_text_shadow_color					Color of shadow text.
/// @return {Undefined}

function be_display_draw_data_ui(_display_x, _display_y,  _text_alpha = 1, _text_depth = BE_DISPLAY_DATA_DEPTH, _text_color = c_white, _text_shadow_sep_x = 2, _text_shadow_sep_y = _text_shadow_sep_x, _text_shadow_color = c_black) {
	
	if (BE_GENERAL.display_value == DISPLAY_DATA_MODE.NONE) return;
	
	var _info_1, _info_2, _info_3, _info_4, _info_5, _current_text;
	_info_1 = $"FPS: {fps} [{fps_real}]";
	_info_2 = $"Delta: {BE_DELTA} [{BE_PROJECT_BASE_FPS}]";
	_info_3 = $"Display: {display_get_width()}x{display_get_height()} @ {be_display_get_fps(DISPLAY_GET.SCREEN_FREQUENCY)}Hz";
	_info_4 = $"Scene: {display_get_gui_width()}x{display_get_gui_height()}";
	_info_5 = $"Window: {window_get_width()}x{window_get_height()}";
	
	switch (BE_GENERAL.display_value)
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
				_current_text = $"{BE_GENERAL.display_custom_info}";
			break;
			
			case DISPLAY_DATA_MODE.ALL_MODES_CUSTOM:
				_current_text = $"{_info_1}\n{_info_2}\n{_info_3}\n{_info_4}\n{_info_5}\n{BE_GENERAL.display_custom_info}";
			break;
			
			default:
				_current_text = $"ERROR: invalid debug level value [{BE_GENERAL.display_value}].";
			break;
		}
	
	depth = _text_depth;
	be_draw_text_shadow(_display_x, _display_y, string(_current_text), _text_shadow_sep_x, _text_shadow_sep_y, _text_color, _text_shadow_color, _text_alpha);
}