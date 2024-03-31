// WARNING REMOVE: This code has no Bizarre Engine 2 dependencies, but some code uses this function.

/// @description						Easy read ini function using one line.
/// @param {String}						_inner_text							Text to show.
/// @param {String}						_reference							Object reference.
/// @return {Undefined}

function be_show_error(_inner_text = "No description provied", _reference = object_get_name(object_index)) {
	
	var _error = $"Oh no!\nA bizarre error has ocurred\n\n\nDescription: {_inner_text}. \nReference: {_reference}\n\n\n{BE_NAME} {BE_VERSION}";
	//var _error = $"Oh no!\nAn engine error has ocurred\n\n\nDescription: {_inner_text}\nReference: {_reference}\n\n\nPlease, visit '{BE_SUPPORT_LINK}' for more information.\n\n{BE_NAME} {BE_VERSION}";
	
	show_message_async(_error);
}