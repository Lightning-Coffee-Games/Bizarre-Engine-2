// SAFE REMOVE: This code has no Bizarre Engine 2 dependencies.

/// @description						Read massive inis using one line.
/// @param {String}						_file								File location to write.
/// @param {Array}						_set_data_array						Specify the ini section, ini key, ini value and if value is Real or String (false if its real), example: arrayName[position] = [section, key, value, is_real_value].
/// @return {Any}

function be_ini_read_massive(_file, _set_data_array) {

	static _result = array_create(array_length(_set_data_array));
	
	for (var _i = 0; _i < array_length(_set_data_array); _i++)
		{
			var _section_get = _set_data_array[_i][0];
			var _key_get = _set_data_array[_i][1];
			var _value_get = _set_data_array[_i][2];
			var _real_get = _set_data_array[_i][3];
			
			_result[_i] = be_ini_read(_file, _real_get, _section_get, _key_get, _value_get);
		}
	
	return _result;
}