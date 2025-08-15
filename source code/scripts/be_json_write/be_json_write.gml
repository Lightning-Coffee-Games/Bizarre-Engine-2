/// @description						Save an struct as JSON file using buffers.
/// @param {String}						_filename						JSON file to save as.
/// @param {Struct}						_struct							Current struct to save.
/// @param {Bool}						_prettify						Prettify JSON data.
/// @return {Undefined}

function be_json_write(_filename, _struct, _prettify = true){
	/*
	var _saved_data = array_create(0);
	array_push(_saved_data, _struct);
	
	var _string = json_stringify(_saved_data, _prettify);
	var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
	buffer_write(_buffer, buffer_string, _string);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
	*/
	
	var _content = json_stringify(_struct, _prettify);
	var _buffer = buffer_create(string_length(_content), buffer_grow, 1);
	buffer_write(_buffer, buffer_string, _content);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
}