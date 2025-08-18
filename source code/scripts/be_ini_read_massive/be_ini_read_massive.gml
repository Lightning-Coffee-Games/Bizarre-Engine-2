/// @description						Read a massive INI file using one line.
/// @param {String}						_file								File location to write.
/// @param {Array[Array]}				_set_data_array						Specify the ini section, ini key, ini value and if value is Real or String (false if its real), example: arrayName[position] = [section, key, value, is_real_value].
/// @return {Any}

function be_ini_read_massive(_file, _set_data_array) {

	var _result = array_create(array_length(_set_data_array));
	
	for (var _i = 0; _i < array_length(_set_data_array); _i++)
		{
			_result[_i] = be_ini_read(_file, _set_data_array[_i][3], _set_data_array[_i][0], _set_data_array[_i][1], _set_data_array[_i][2]);
		}
	
	return _result;
}