/// @description appy volume

if (is_playing) && (current_posx <= animcurve_posx_end)
	{
		var _current_vol, _current_gain, _current_vol_out, _current_gain_out;
		
		switch (audio_mode)
			{
				case AUDIO_TRANSITION_TYPE.NONE:
					emitter = undefined;
					animcurve_id = undefined;
					animcurve_channel = "";
					animcurve_speed = 0;
					animcurve_posx_start = 0;
					animcurve_posx_end = 1;
					current_posx = animcurve_posx_start;
					
					emitter_out = undefined;
					animcurve_id_out = undefined;
					animcurve_channel_out = "";
					animcurve_posx_start_out = 0;
					animcurve_posx_end_out = 1;
					current_posx_out = animcurve_posx_start_out;
					
					is_playing = false;
				break;
				
				case AUDIO_TRANSITION_TYPE.EMITTER_GAIN:
					_current_vol = animcurve_get_channel(animcurve_id, animcurve_channel);
					_current_gain = animcurve_channel_evaluate(_current_vol, current_posx);
					
					audio_emitter_gain(emitter, _current_gain);
					
					current_posx += animcurve_speed;
				break;
				
				case AUDIO_TRANSITION_TYPE.SOUND_GAIN:
					_current_vol = animcurve_get_channel(animcurve_id, animcurve_channel);
					_current_gain = animcurve_channel_evaluate(_current_vol, current_posx);
					
					audio_sound_gain(sound_index, _current_gain, 0);
					
					current_posx += animcurve_speed;
				break;
				
				case AUDIO_TRANSITION_TYPE.EMITTER_GAIN_TRANSITION:
					_current_vol = animcurve_get_channel(animcurve_id, animcurve_channel);
					_current_gain = animcurve_channel_evaluate(_current_vol, current_posx);
					_current_vol_out = animcurve_get_channel(animcurve_id_out, animcurve_channel_out);
					_current_gain_out = animcurve_channel_evaluate(_current_vol_out, current_posx_out)
					
					audio_emitter_gain(emitter, _current_gain);
					audio_emitter_gain(emitter_out, _current_gain_out);
					
					current_posx += animcurve_speed;
					current_posx_out += animcurve_speed;
				break;
				
				case AUDIO_TRANSITION_TYPE.SOUND_GAIN_TRANSITION:
					_current_vol = animcurve_get_channel(animcurve_id, animcurve_channel);
					_current_gain = animcurve_channel_evaluate(_current_vol, current_posx);
					_current_vol_out = animcurve_get_channel(animcurve_id_out, animcurve_channel_out);
					_current_gain_out = animcurve_channel_evaluate(_current_vol_out, current_posx_out);
					
					audio_sound_gain(sound_index, _current_gain, 0);
					audio_sound_gain(sound_index_out, _current_gain_out, 0);
					
					current_posx += animcurve_speed;
					current_posx_out += animcurve_speed;
				break;
			}
	}
else
	{
		audio_mode = AUDIO_TRANSITION_TYPE.NONE;
	}