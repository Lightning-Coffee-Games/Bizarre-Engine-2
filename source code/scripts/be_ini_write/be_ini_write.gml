// WARNING REMOVE: This code has no Bizarre Engine 2 dependencies, but some code uses this function.

/// @description						Easy write ini function using one line.
/// @param {String}						_file								File location to write.
/// @param {Bool}						_is_real_value						Specify if data is real type.
/// @param {String}						_set_to_section						Specify ini section.
/// @param {String}						_set_to_key							Specify ini key.
/// @param {Real, String}				_set_value							Value to save.
/// @return {Undefined}


function be_ini_write(_file, _is_real_value, _set_to_section, _set_to_key, _set_value) {
	
	ini_open(_file)
	
	if (_is_real_value)
		{
			ini_write_real(_set_to_section, _set_to_key, _set_value)
		}
	else
		{
			ini_write_string(_set_to_section, _set_to_key, _set_value)
		}
	
	ini_close();
}