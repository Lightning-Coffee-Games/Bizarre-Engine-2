/// @description switch states

var _transition_speed, _transition_speed_alpha;
_transition_speed = transition_speed * BE_DELTA;
_transition_speed_alpha = transition_speed * BE_DELTA;
transition_x_start = -transition_offset;
transition_w_start = -transition_offset;
transition_x_end = display_get_gui_width() + transition_offset;
transition_w_end = display_get_gui_width() + transition_offset;

switch (transition_state)
	{
		case TRANSITION_STATE.NONE:
			transition_x = transition_x_start;
			transition_w = transition_w_start;
			transition_alpha = transition_alpha_start;
		break;
		
		case TRANSITION_STATE.START:
			switch (transition_style)
				{
					case TRANSITION_STYLE.TO_RIGHT:
						transition_x = transition_x_start;
						transition_w = transition_w_start;
					break;
					
					case TRANSITION_STYLE.TO_LEFT:
						transition_x = transition_x_end;
						transition_w = transition_w_end;
					break;
					
					case TRANSITION_STYLE.DISAPPEAR:
						transition_alpha = transition_alpha_start;
					break;
					
					case TRANSITION_STYLE.TRANSPARENT:
						transition_alpha = 0;
					break;
				}
			
			transition_state = TRANSITION_STATE.TRANSITION_STARTING;
		break;
		
		case TRANSITION_STATE.END:
			switch (transition_style)
				{
					case TRANSITION_STYLE.TO_RIGHT:
						transition_x = transition_x_start;
						transition_w = transition_w_end;
					break;
					
					case TRANSITION_STYLE.TO_LEFT:
						transition_x = transition_x_start;
						transition_w = transition_w_end;
					break;
					
					case TRANSITION_STYLE.DISAPPEAR:
						transition_alpha = transition_alpha_end;
					break;
					
					case TRANSITION_STYLE.TRANSPARENT:
						transition_alpha = 0;
					break;
				}
			
			transition_state = TRANSITION_STATE.TRANSITION_ENDING;
		break;
		
		case TRANSITION_STATE.TRANSITION_STARTING:
			switch (transition_style)
				{
					case TRANSITION_STYLE.TO_RIGHT:
						if (transition_w <= transition_w_end)
							{
								transition_w += _transition_speed;
							}
						else
							{
								transition_state = TRANSITION_STATE.END;
							}
					break;
					
					case TRANSITION_STYLE.TO_LEFT:
						if (transition_x >= transition_x_start)
							{
								transition_x -= _transition_speed;
							}
						else
							{
								transition_state = TRANSITION_STATE.END;
							}
					break;
					
					case TRANSITION_STYLE.DISAPPEAR:
						if (transition_alpha < transition_alpha_end)
							{
								transition_alpha += _transition_speed_alpha;
							}
						else
							{
								transition_state = TRANSITION_STATE.END;
							}
					break;
					
					case TRANSITION_STYLE.TRANSPARENT:
						transition_state = TRANSITION_STATE.END;
					break;
				}
		break;
		
		case TRANSITION_STATE.TRANSITION_ENDING:
			switch (transition_style)
				{
					case TRANSITION_STYLE.TO_RIGHT:
						if (transition_x <= transition_x_end)
							{
								transition_x += _transition_speed;
							}
						else
							{
								if (transition_loop)
									{
										transition_state = TRANSITION_STATE.START;
									}
								else
									{
										transition_state = TRANSITION_STATE.NONE;
									}
							}
					break;
					
					case TRANSITION_STYLE.TO_LEFT:
						if (transition_w >= transition_w_start)
							{
								transition_w -= _transition_speed;
							}
						else
							{
								if (transition_loop)
									{
										transition_state = TRANSITION_STATE.START;
									}
								else
									{
										transition_state = TRANSITION_STATE.NONE;
									}
							}
					break;
					
					case TRANSITION_STYLE.DISAPPEAR:
						if (transition_alpha > transition_alpha_start)
							{
								transition_alpha -= _transition_speed_alpha;
							}
						else
							{
								if (transition_loop)
									{
										transition_state = TRANSITION_STATE.START;
									}
								else
									{
										transition_state = TRANSITION_STATE.NONE;
									}
							}
					break;
					
					case TRANSITION_STYLE.TRANSPARENT:
						transition_state = TRANSITION_STATE.NONE;
					break;
				}
		break;
	}