/// @description						Display a Bizarre Engine 2 error message, returns undefined as value.
/// @param {String}						_inner_text							Text to show.
/// @param {String}						_reference							Object reference.
/// @param {Bool}						_debug_log							Change to show only inside the output window.
/// @return {Undefined}

function be_throw_error(_inner_text = "No description provided", _reference = object_get_name(object_index), _debug_log = false) {
	
	var _error, _error_log;
	_error = $"Oh no!\nA {BE_ENGINE_INTERNAL_NAME} error has occurred\n\n\nDescription: {_inner_text}. \nReference: {_reference}\n\n\n{BE_ENGINE_INTERNAL_ADDITIONAL}";
	_error_log = "\n-----------------------------------------\n";
	
	if !(_debug_log) show_message_async(_error) else show_debug_message($"{_error_log}{_error}{_error_log}");
	
	return undefined;
}