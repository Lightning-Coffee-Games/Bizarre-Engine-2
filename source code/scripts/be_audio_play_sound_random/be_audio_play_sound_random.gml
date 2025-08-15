/// @description						Randomize the emitter's pitch or play a sound and then randomize the pitch.
/// @param {Id.AudioEmitter}			_emitter							The index of emitter.
/// @param {Real}						_pitch_value						Default or initial pitch value.
/// @param {Real}						_pitch_distance						Distance between random values, for example, a value of 1 and distance of 0.15 will return a value between 0.85 and 1.15.
/// @param {Bool}						_sound_play							Set this value true to play a sound.
/// @param {Asset.GMSound}				_sound_index						The sound index to play.
/// @param {Bool}						_sound_loop							Set this value true to loop the given sound.
/// @param {Real}						_sound_priority						Priority of the audio.
/// @param {Bool}						_sound_randomize					Enable randomize function.
/// @return {Undefined}

function be_audio_play_sound_random(_emitter, _pitch_value = 1, _pitch_distance = 0.15, _sound_play = false, _sound_index = undefined, _sound_loop = false, _sound_priority = 100, _sound_randomize = true){
	
	if (_sound_randomize) randomize();
	
	var _random_val = random_range(-_pitch_distance, _pitch_distance) + _pitch_value;
	
	if (_sound_play) audio_play_sound_on(_emitter, _sound_index, _sound_loop, _sound_priority);

	audio_emitter_pitch(_emitter, _random_val);
}