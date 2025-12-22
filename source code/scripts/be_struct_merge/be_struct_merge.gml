// @description							Merge data from target struct into the source struct, updating the existing fields and adding the missing ones. Returns the modified target struct.
/// @param {Struct}						_target							Struct that will be updated.
/// @param {Struct}						_source							Struct containing the default data.
/// @return {Struct}

function be_struct_merge(_target, _source){
	
	var _total_fields = variable_struct_get_names(_source);
	
	for (var _i = 0; _i < array_length(_total_fields); _i++)
		{
			var _field = _total_fields[_i];
			var _source_value = _source[$ _field];
			
			// if field does not exists
			if !(variable_struct_exists(_target, _field))
				{
					_target[$ _field] = _source_value;
					continue;
				}
			
			var _target_value = _target[$ _field];
			
			// merge arrays
			if (is_array(_source_value) && is_array(_target_value))
				{
					var _max_len = max(array_length(_target_value), array_length(_source_value));
					var _merged = array_create(_max_len);
					
					for (var _j = 0; _j < _max_len; _j++)
						{
							var _target_item = (_j < array_length(_target_value)) ? _target_value[_j] : undefined;
							var _source_item = (_j < array_length(_source_value)) ? _source_value[_j] : undefined;
							
							if (is_struct(_target_item) && is_struct(_source_item))
								{
									_merged[_j] = be_struct_merge(_target_item, _source_item);
								}
							else if (_target_item == undefined)
								{
									_merged[_j] = _source_item;
								}
							else
								{
									_merged[_j] = _target_item;
								}
						}
					
					_target[$ _field] = _merged;
					continue;
				}
			
			// merge structs
			if (is_struct(_source_value) && is_struct(_target_value))
				{
					be_struct_merge(_target_value, _source_value);
					continue;
				}
			
			// merge simple values in case of missing target
			if (_target_value == undefined or _target_value == noone)
				{
					_target[$ _field] = _source_value;
				}
		}
	
	return _target;
}