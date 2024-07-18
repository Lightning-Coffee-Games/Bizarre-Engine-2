/// @description						Change screen mode.
/// @param {Real}						_display_mode						Screen mode to change, using SCREEN_MODE enum.
/// @return {Undefined}

function be_display_change_mode(_display_mode) {
	
	var _x, _y, _w, _h, _w_gui, _h_gui;
	_x = 0;
	_y = 0;
	_w = display_get_width();
	_h = display_get_height();
	_w_gui = display_get_gui_width();
	_h_gui = display_get_gui_height();
	
	switch (_display_mode)
		{
			case DISPLAY_MODE.WINDOWED:
				window_enable_borderless_fullscreen(false);
				window_set_fullscreen(false);
				window_set_showborder(true);
				window_set_rectangle(_x, _y, _w_gui, _h_gui);
				
				window_set_position(_w/2 - _w_gui/2, _h/2 - _h_gui/2);
			break;
			
			case DISPLAY_MODE.BORDERLESS:
				window_enable_borderless_fullscreen(true);
				window_set_showborder(false);
				window_set_fullscreen(false);
				
				window_set_rectangle(_x, _y, _w, _h);
				window_set_position(0, 0);
			break;
			
			case DISPLAY_MODE.BORDERLESS_SYSTEM:
				window_enable_borderless_fullscreen(true);
				window_set_fullscreen(false);
				window_set_showborder(true);
				
				window_set_rectangle(_x, _y, _w, _h);
				window_set_position(0, 0);
			break;
			
			case DISPLAY_MODE.FULLSCREEN:
				window_set_position(0, 0);
				window_set_fullscreen(true);
				window_set_showborder(false);
			break;
			
			default:
				be_throw_error($"Provided value [{_display_mode}] is not listed as window mode");
			break;
		}
}