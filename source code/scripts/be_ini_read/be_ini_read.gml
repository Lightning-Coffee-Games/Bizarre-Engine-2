// WARNING REMOVE: This code has no Bizarre Engine 2 dependencies, but some code uses this function.

/// @description						Easy read ini function using one line.
/// @param {String}						_file								File location to read.
/// @param {Bool}						_is_real_value						Specify if data is real type.
/// @param {String}						_get_from_section					Specify ini section.
/// @param {String}						_get_from_key						Specify ini key.
/// @param {Real, String}				_default_value						Default value if cant read.
/// @return {Any}


function be_ini_read(_file, _is_real_value, _get_from_section, _get_from_key, _default_value) {
	
	var _data_get;
	
	ini_open(_file)
	
	if (_is_real_value)
		{
			_data_get = ini_read_real(_get_from_section, _get_from_key, _default_value)
		}
	else
		{
			_data_get = ini_read_string(_get_from_section, _get_from_key, _default_value)
		}
	
	ini_close();
	
	return _data_get;
}