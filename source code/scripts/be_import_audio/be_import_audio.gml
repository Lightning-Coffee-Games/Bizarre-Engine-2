/// @description						Import external file as audio, in case of error returns undefined.
/// @param {String}						_file								Audio file to load from.
/// @return {Asset.GMSound, Undefined}

function be_import_audio(_file) {
	
	if !(file_exists(_file)) return be_throw_error($"can't find the audio file [{_file}]");
	
	return audio_create_stream(_file);
}