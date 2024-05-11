// WARNING REMOVE: This code has no Bizarre Engine 2 dependencies, but some code uses this function.

/// @description						Display a Bizarre Engine 2 error message.
/// @param {String}						_inner_text							Text to show.
/// @param {String}						_reference							Object reference.
/// @param {Bool}						_debug_log							Change to show only inside the output window.
/// @return {Undefined}

function be_show_error(_inner_text = "No description provied", _reference = object_get_name(object_index), _debug_log = false) {
	
	var _error, _error_log;
	_error = $"Oh no!\nA bizarre error has ocurred\n\n\nDescription: {_inner_text}. \nReference: {_reference}\n\n\n{BE_NAME} {BE_VERSION}";
	_error_log = "\n-----------------------------------------\n";
	
	if !(_debug_log) then show_message_async(_error) else show_debug_message($"{_error_log}{_error}{_error_log}");
}