/// @description						Change audio index volume using Anin Curves.
/// @param {Asset.GMSound}				_sound_index						Sound index to use.
/// @param {Asset.GMAnimCurve}			_animcurve_id						Anim curve ID.
/// @param {String}						_animcurve_channel					Anim curve channel to evaluate.
/// @param {Real}						_animcurve_speed					Transition volume speed.
/// @param {Real}						_animcurve_posx_start				Anim curve pos x start from.
/// @param {Real}						_animcurve_posx_end					Anim curve pos x end.
/// @return {Undefined}

function be_audio_sound_gain_bezier(_sound_index, _animcurve_id, _animcurve_channel, _animcurve_speed, _animcurve_posx_start = 0, _animcurve_posx_end = 1){
	
	var _transition = {
		audio_mode: AUDIO_TRANSITION_TYPE.SOUND_GAIN,
		emitter: undefined,
		emitter_out: undefined,
		sound_index: _sound_index,
		sound_index_out: undefined,
		animcurve_id: _animcurve_id,
		animcurve_channel: _animcurve_channel,
		animcurve_speed: _animcurve_speed,
		animcurve_posx_start: _animcurve_posx_start,
		animcurve_posx_end: _animcurve_posx_end,
		current_posx: _animcurve_posx_start,
		animcurve_id_out: undefined,
		animcurve_channel_out: "",
		animcurve_posx_start_out: 0,
		animcurve_posx_end_out: 1,
		current_posx_out: _animcurve_posx_start,
		is_playing: true
	}
	
	array_push(BE_AUDIO.transitions, _transition);
}