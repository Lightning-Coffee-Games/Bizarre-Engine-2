// WARNING REMOVE: This code has no Bizarre Engine 2 dependencies, but some code uses this function.

/// @description						Display a Bizarre Engine 2 log message.
/// @param {String}						_description						Description to show.
/// @param {String}						_reference							Object reference.
/// @param {Bool}						_output_log							Enable to show only inside the output window.
/// @return {Undefined}

function be_log_here(_description = "No description provied", _reference = object_get_name(object_index), _output_log = true) {
	
	static _msg_counter = 0;
	
	var _msg_title, _msg, _msg_output;
	_msg_title = "Bizarre log here";
	_msg = $"{_msg_title}: \n\n\nReference: {_reference}\nDescription: {_description}.\nMessage Count: {_msg_counter}\n\n\n{BE_NAME} {BE_VERSION}";
	_msg_output = $"[{_msg_counter}] {_msg_title} > [{_reference}]: {_description}.";
	
	if !(_output_log) then show_message_async(_msg) else show_debug_message($"{_msg_output}");
	_msg_counter++;
}