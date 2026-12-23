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
	
	var _transition = {
		audio_mode: AUDIO_TRANSITION_TYPE.SOUND_GAIN_TRANSITION,
		emitter: undefined,
		emitter_out: undefined,
		sound_index: _sound_index_in,
		sound_index_out: _sound_index_out,
		animcurve_id: _animcurve_id_in,
		animcurve_channel: _animcurve_channel_in,
		animcurve_speed: _animcurve_speed,
		animcurve_posx_start: _animcurve_posx_in_start,
		animcurve_posx_end: _animcurve_posx_in_end,
		current_posx: _animcurve_posx_in_start,
		animcurve_id_out: _animcurve_id_out,
		animcurve_channel_out: _animcurve_channel_out,
		animcurve_posx_start_out: _animcurve_posx_out_start,
		animcurve_posx_end_out: _animcurve_posx_out_end,
		current_posx_out: _animcurve_posx_out_start,
		is_playing: true
	}
	
	array_push(BE_AUDIO.transitions, _transition);
}