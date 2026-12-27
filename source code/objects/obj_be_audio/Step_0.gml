/// @description apply transitions

var _current_vol, _current_gain, _current_vol_out, _current_gain_out;

for (var _i = array_length(transitions) - 1; _i >= 0; _i--)
	{
		if !(transitions[_i].is_playing)
			{
				array_delete(transitions, _i, 1);
				continue;
			}
		
		_current_vol = animcurve_get_channel(transitions[_i].animcurve_id, transitions[_i].animcurve_channel);
		_current_gain = animcurve_channel_evaluate(_current_vol, min(transitions[_i].current_posx, transitions[_i].animcurve_posx_end));
		
		if !is_undefined(transitions[_i].animcurve_id_out)
			{
				_current_vol_out = animcurve_get_channel(transitions[_i].animcurve_id_out, transitions[_i].animcurve_channel_out);
				_current_gain_out = animcurve_channel_evaluate(_current_vol_out, min(transitions[_i].current_posx_out, transitions[_i].animcurve_posx_end_out));
			}
		
		if (transitions[_i].current_posx >= transitions[_i].animcurve_posx_end) transitions[_i].is_playing = false;
		
		switch (transitions[_i].audio_mode)
			{
				case AUDIO_TRANSITION_TYPE.EMITTER_GAIN:
					audio_emitter_gain(transitions[_i].emitter, _current_gain);
					
					transitions[_i].current_posx += transitions[_i].animcurve_speed * BE_DELTA;
				break;
				
				case AUDIO_TRANSITION_TYPE.SOUND_GAIN:
					audio_sound_gain(transitions[_i].sound_index, _current_gain, 0);
					
					transitions[_i].current_posx += transitions[_i].animcurve_speed * BE_DELTA;
				break;
				
				case AUDIO_TRANSITION_TYPE.EMITTER_GAIN_TRANSITION:
					audio_emitter_gain(transitions[_i].emitter, _current_gain);
					audio_emitter_gain(transitions[_i].emitter_out, _current_gain_out);
					
					transitions[_i].current_posx += transitions[_i].animcurve_speed * BE_DELTA;
					transitions[_i].current_posx_out += transitions[_i].animcurve_speed * BE_DELTA;
				break;
				
				case AUDIO_TRANSITION_TYPE.SOUND_GAIN_TRANSITION:
					audio_sound_gain(transitions[_i].sound_index, _current_gain, 0);
					audio_sound_gain(transitions[_i].sound_index_out, _current_gain_out, 0);
					
					transitions[_i].current_posx += transitions[_i].animcurve_speed * BE_DELTA;
					transitions[_i].current_posx_out += transitions[_i].animcurve_speed * BE_DELTA;
				break;
			}
	}