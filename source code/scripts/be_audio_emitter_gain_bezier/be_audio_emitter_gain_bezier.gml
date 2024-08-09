/// @description						Change emitter volume using Anin Curves.
/// @param {Id.AudioEmitter}			_emitter							Emitter ID.
/// @param {Asset.GMAnimCurve}			_animcurve_id						Anim curve ID.
/// @param {String}						_animcurve_channel					Anim curve channel to evaluate.
/// @param {Real}						_animcurve_speed					Transition volume speed.
/// @param {Real}						_animcurve_posx_start				Anim curve pos x start from.
/// @param {Real}						_animcurve_posx_end					Anim curve pos x end.
/// @return {Undefined}

function be_audio_emitter_gain_bezier(_emitter, _animcurve_id, _animcurve_channel, _animcurve_speed, _animcurve_posx_start = 0, _animcurve_posx_end = 1){
	BE_AUDIO.audio_mode = AUDIO_TRANSITION_TYPE.EMITTER_GAIN;
	BE_AUDIO.emitter = _emitter;
	BE_AUDIO.animcurve_id = _animcurve_id;
	BE_AUDIO.animcurve_channel = _animcurve_channel;
	BE_AUDIO.animcurve_speed = _animcurve_speed;
	BE_AUDIO.animcurve_posx_start = _animcurve_posx_start;
	BE_AUDIO.animcurve_posx_end = _animcurve_posx_end;
	BE_AUDIO.is_playing = true;
}