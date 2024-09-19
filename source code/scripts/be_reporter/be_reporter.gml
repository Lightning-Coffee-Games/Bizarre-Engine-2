/// @description						Save a custom log on a file.
/// @param {String}						_file								File to write log data.
/// @param {String}						_reference							Reference (by default it's the object name).
/// @param {String}						_description						Description to show.
/// @param {Bool}						_use_counter						Start an internal counter and write on every function call.
/// @return {Undefined}

function be_reporter(_file, _reference = object_get_name(object_index), _description = "No description provied", _use_counter = false) {
	
	static _msg_counter = 0;
	
	var _msg, _msg_auto, _description_result;
	_msg = $"{be_current_time()} > [{_reference}]: {_description}.";
	_msg_auto = $"[{_msg_counter}] > [{_reference}]: {_description}.";
	_description_result = (_use_counter) ? _msg_auto : _msg;
	
	var _file_result = file_text_open_append(_file);
	file_text_write_string(_file_result, _description_result);
	file_text_writeln(_file_result);
	file_text_close(_file_result);
	
	if (_use_counter) _msg_counter++;
}