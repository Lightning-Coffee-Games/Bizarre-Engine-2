/// @description						Import external file as audio.
/// @param {String}						_file								Audio file to load from.
/// @return {Asset.GMSound}

function be_import_audio(_file) {
	
	if !(file_exists(_file))
		{
			be_throw_error($"can't find the audio file [{_file}]");
		}
	else
		{
			return audio_create_stream(_file);
		}
}