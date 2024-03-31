/// @description draw_sprite

var _x, _y, _w, _h;

switch (transition_style)
	{
		case TRANSITION_STYLE.TO_RIGHT:
		case TRANSITION_STYLE.TO_LEFT:
			_x = transition_x;
			_y = 0 - transition_offset;
			_w = transition_w;
			_h = display_get_gui_height() + transition_offset;
			
			draw_sprite_stretched_ext(spr_be_transition, 0, _x, _y, _w + 1, _h + 1, transition_color, 1);
		break;
		
		case TRANSITION_STYLE.DISAPPEAR:
			_x = transition_x_start;
			_y = 0 - transition_offset;
			_w = transition_w_end;
			_h = display_get_gui_height() + transition_offset;
			
			draw_sprite_stretched_ext(spr_be_transition, 0, _x, _y, _w + 1, _h + 1, transition_color, transition_alpha);
		break;
	}