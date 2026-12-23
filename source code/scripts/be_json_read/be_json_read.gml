/// @description						Load a JSON file and return the content using buffers.
/// @param {String}						_filename						JSON file path.
/// @return {Struct}

function be_json_read(_filename){
	
	if !(file_exists(_filename)) return be_throw_error($"Can't find the json file [{_filename}]");
	
	var _buffer = buffer_load(_filename);
	var _string = buffer_read(_buffer, buffer_text);
	buffer_delete(_buffer);
	
	return json_parse(_string);
}