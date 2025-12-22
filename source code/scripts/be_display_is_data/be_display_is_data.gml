/// @description						Check if display data value is the given.
/// @param {Real}						_value								Value to check (using DISPLAY_DATA_MODE).
/// @return {Bool}

function be_display_is_data(_value) {
	return (BE_GENERAL.display_value == _value);
}