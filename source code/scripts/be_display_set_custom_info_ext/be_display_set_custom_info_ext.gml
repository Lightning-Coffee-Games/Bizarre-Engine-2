/// @description								Set display data custom info using an array or struct (open script for example and description bellow).
///												WARNING: This function is meant for DEBUGGING purposes and should not be used on the final game.
/// @param {Array[Array[Any]], Array[Struct]}	_list								Data to show as list.
/// @return {Undefined}

function be_display_set_custom_info_ext(_list) {
	
	var _list_result, _list_cache;
	_list_result = "";
	_list_cache = "";
	
	for (var _item = 0; _item < array_length(_list); _item++)
		{
			if (is_array(_list[_item])) _list_cache = $"{_list_result}{_list[_item][0]}: {_list[_item][1]}\n";
			
			if (is_struct(_list[_item])) _list_cache = $"{_list_result}{_list[_item].label}: {_list[_item].value}\n";
			
			_list_result = _list_cache;
		}
	
	be_display_set_custom_info(_list_result);
}


/*
	// Using Arrays: every item use the "0" as label and the "1" as value (see example 1).
	// Using Structs: every item use a "label" and "value" propertie (see example 2).
	
	// Example 1: Using Arrays.
	var _data = [	
					["Label 1", value],
					["Label 2", value],
					["Label 3", value]
				];
	
	// Example 2: Using Structs.
	var _data = [
					{label: "label_1", value: value1},
					{label: "label_2", value: value2},
					{label: "label_3", value: value3}
				];
	
	// Example 3: Using both Arrays and Structs combined.
	var _data = [
					{label: "label_1",	value: value1},
					["Label 2",			value],
					{label: "label_3",	value: value3},
					["Label 4",			value]
				];
*/