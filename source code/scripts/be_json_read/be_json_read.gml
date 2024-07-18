/// @description						Load a JSON file and return the content.
/// @param {String}						_filename						JSON file to read from.
/// @return {Any}

function be_json_read(_filename){
	
	var _buffer = buffer_load(_filename);
	var _string = buffer_read(_buffer, buffer_string);
	buffer_delete(_buffer);
	
	return json_parse(_string);
}