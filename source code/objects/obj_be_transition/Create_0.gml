/// @description vars

depth = BE_TRANSITION_DEPTH;

transition_speed = 150;
transition_state = TRANSITION_STATE.NONE;
transition_loop = false;
transition_color = c_black;
transition_style = TRANSITION_STYLE.DISAPPEAR;

transition_offset = 8;
transition_x_start = -transition_offset;
transition_w_start = -transition_offset;
transition_alpha_start = 0;

transition_x_end = display_get_gui_width() + transition_offset;
transition_w_end = display_get_gui_width() + transition_offset;
transition_alpha_end = 1;

transition_x = transition_x_start;
transition_w = transition_w_start;
transition_alpha = transition_alpha_start;