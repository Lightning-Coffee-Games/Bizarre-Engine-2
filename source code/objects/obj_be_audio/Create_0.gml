/// @description init values

audio_mode = AUDIO_TRANSITION_TYPE.NONE;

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
current_posx_out = animcurve_posx_start;
	
is_playing = false;