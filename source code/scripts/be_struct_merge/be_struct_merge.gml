/// @description						Merges two structs into a new one, without modifying the originals. On conflicting fields, the value from _source wins. Nested structs are merged recursively, arrays are merged by index.
/// @param {Struct}						_target				Base struct.
/// @param {Struct}						_source				Struct with priority (source of truth).
/// @return {Struct}

function be_struct_merge(_target, _source){
	
	var _result = variable_clone(_target);
	var _total_fields = variable_struct_get_names(_source);
	
	for (var _i = 0; _i < array_length(_total_fields); _i++)
		{
			var _field = _total_fields[_i];
			var _source_value = _source[$ _field];
			var _result_value = _result[$ _field];
			
			// merge structs
			if (is_struct(_source_value) && is_struct(_result_value))
				{
					_result[$ _field] = be_struct_merge(_result_value, _source_value);
					continue;
				}
			
			// merge arrays
			if (is_array(_source_value) && is_array(_result_value))
				{
					for (var _j = 0; _j < array_length(_source_value); _j++)
						{
							if (_j < array_length(_result_value) && is_struct(_result_value[_j]) && is_struct(_source_value[_j]))
								{
									_result_value[_j] = be_struct_merge(_result_value[_j], _source_value[_j]);
								}
							else
								{
									_result_value[_j] = variable_clone(_source_value[_j]);
								}
						}
					
					_result[$ _field] = _result_value;
					continue;
				}
			
			// source wins
			_result[$ _field] = variable_clone(_source_value);
		}
	
	return _result;
}