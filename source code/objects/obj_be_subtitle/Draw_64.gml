/// @description draw subtitles

// set vars
var _bg_offset, _text_sep, _text_width, _text_height, _x, _y, _scale, _offset_y;
_bg_offset = 16;
_text_sep = -1;
_offset_y = 0;

// old state
var _old_font, _old_halign, _old_color;
_old_font = draw_get_font();
_old_halign = draw_get_halign();
_old_color = draw_get_color();

// text configuration
draw_set_font(text_font);
draw_set_halign(fa_center);
draw_set_color(c_white);

// draw
for (var _i = 0; _i < text_max + 1; _i++)
	{
		// break the loop if it exeeds the array ammount
		if (_i >= array_length(text_record)) break;
		
		// vars
		_scale = (_i == 0) ? text_size : (text_size * text_size_record);
		_text_width = (string_width_ext(text_record[_i].text, _text_sep, text_line_break) + _bg_offset) * _scale;
		_text_height = string_height_ext(text_record[_i].text, _text_sep, text_line_break) * _scale;
		_x = text_x;
		_y = text_y - _offset_y - _text_height - text_line_sep;
		
		// draw
		if (text_record[_i].time > 0)
			{
				// text effect
				if (text_record[_i].time <= text_record[_i].alpha_max * 10)
					{
						// fade out effect
						switch (text_record[_i].effect)
							{
								case SUBTITLE_EFFECT.DISAPPEAR:
									text_record[_i].alpha -= text_record[_i].alpha_speed * BE_DELTA;
								break;
								
								case SUBTITLE_EFFECT.TO_X:
									text_record[_i].displace_x += text_record[_i].displacement_speed * BE_DELTA;
								break;
								
								case SUBTITLE_EFFECT.TO_Y:
									text_record[_i].displace_y += text_record[_i].displacement_speed * BE_DELTA;
								break;
								
								case SUBTITLE_EFFECT.DISAPPEAR_TO_X:
									text_record[_i].displace_x += text_record[_i].displacement_speed * BE_DELTA;
									text_record[_i].alpha -= text_record[_i].alpha_speed * BE_DELTA;
								break;
								
								case SUBTITLE_EFFECT.DISAPPEAR_TO_Y:
									text_record[_i].displace_y += text_record[_i].displacement_speed * BE_DELTA;
									text_record[_i].alpha -= text_record[_i].alpha_speed * BE_DELTA;
								break;
							}
					}
				else
					{
						// fade in effect
						 if (text_record[_i].alpha < text_record[_i].alpha_max)
							{
								text_record[_i].alpha += text_record[_i].alpha_speed * BE_DELTA;
							}
					}
				
				// draw
				if (text_background) draw_sprite_stretched_ext(text_background_image, 0, _x - _text_width/2 + text_record[_i].displace_x, _y - _bg_offset/2 + text_record[_i].displace_y, _text_width, _text_height + _bg_offset, c_white, text_record[_i].alpha);
				be_draw_text_shadow_ext_transformed(_x + text_record[_i].displace_x, _y + text_record[_i].displace_y, text_record[_i].text, _text_sep, text_line_break, _scale, , _scale, , , text_record[_i].text_color, , text_record[_i].alpha);
			}
		
		if !(text_pause)
			{
				if (_i >= text_max)
					{
						text_record[text_max].time = text_record[text_max].alpha_max * 10;
						array_resize(text_record, text_max + 1);
					}
				else
					{
						text_record[_i].time -= BE_DELTA;
					}
			}
		
		_offset_y += _text_height + text_line_sep;
	}

draw_set_font(_old_font);
draw_set_halign(_old_halign);
draw_set_color(_old_color);