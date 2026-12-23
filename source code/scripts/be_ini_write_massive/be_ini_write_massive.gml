/// @description						Write a massive INI file using one line.
/// @param {String}						_file								File location to write.
/// @param {Array[Array]}				_set_data_array						Specify the ini section, ini key, ini value and if value is Real or String (false if its real), example: arrayName[position] = [section, key, value, is_real_value].
/// @return {Undefined}

function be_ini_write_massive(_file, _set_data_array) {

	for (var _i = 0; _i < array_length(_set_data_array); _i++)
		{
			be_ini_write(_file, _set_data_array[_i][3], _set_data_array[_i][0], _set_data_array[_i][1], _set_data_array[_i][2]);
		}
}