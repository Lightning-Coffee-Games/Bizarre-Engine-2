/// @description						Change from one audio index to another using Anin Curves.
/// @param {Asset.GMSound}				_sound_index_in						In sound index to use.
/// @param {Asset.GMSound}				_sound_index_out					Out sound index to use.
/// @param {Asset.GMAnimCurve}			_animcurve_id_in					In anim curve ID.
/// @param {String}						_animcurve_channel_in				In anim curve channel to evaluate.
/// @param {Asset.GMAnimCurve}			_animcurve_id_out					Out anim curve ID.
/// @param {String}						_animcurve_channel_out				Out anim curve channel to evaluate.
/// @param {Real}						_animcurve_speed					Transition volume speed.
/// @param {Real}						_animcurve_posx_in_start			In anim curve pos x start from.
/// @param {Real}						_animcurve_posx_in_end				In anim curve pos x end.
/// @param {Real}						_animcurve_posx_out_start			Out anim curve pos x start from.
/// @param {Real}						_animcurve_posx_out_end				Out anim curve pos x end.
/// @return {Undefined}

function be_audio_sound_transition_bezier(_sound_index_in, _sound_index_out, _animcurve_id_in, _animcurve_channel_in, _animcurve_id_out, _animcurve_channel_out, _animcurve_speed, _animcurve_posx_in_start = 0, _animcurve_posx_in_end = 1, _animcurve_posx_out_start = _animcurve_posx_in_start, _animcurve_posx_out_end = _animcurve_posx_in_end){
	BE_AUDIO.audio_mode = AUDIO_TRANSITION_TYPE.SOUND_GAIN_TRANSITION;
	BE_AUDIO.sound_index = _sound_index_in;
	BE_AUDIO.sound_index_out = _sound_index_out;
	BE_AUDIO.animcurve_id = _animcurve_id_in;
	BE_AUDIO.animcurve_channel = _animcurve_channel_in;
	BE_AUDIO.animcurve_id_out = _animcurve_id_out;
	BE_AUDIO.animcurve_channel_out = _animcurve_channel_out;
	BE_AUDIO.animcurve_speed = _animcurve_speed;
	BE_AUDIO.animcurve_posx_start = _animcurve_posx_in_start;
	BE_AUDIO.animcurve_posx_end = _animcurve_posx_in_end;
	BE_AUDIO.animcurve_posx_start_out = _animcurve_posx_out_start;
	BE_AUDIO.animcurve_posx_end_out = _animcurve_posx_out_end;
	BE_AUDIO.is_playing = true;
}