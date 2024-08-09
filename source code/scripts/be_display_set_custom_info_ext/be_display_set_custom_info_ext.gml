/// @description						Set display data custom info using an array.
/// @param {Array[Array[Any]]}			_list								Array to show as list.
/// @return {Undefined}

function be_display_set_custom_info_ext(_list) {
	
	/*
		var _example = [	["Label 1", value],
							["Label 2", value],
							["Label 3", value]
						];
	*/
	
	var _list_result, _list_cache;
	_list_result = "";
	_list_cache = "";
	
	for (var _i = 0; _i < array_length(_list); _i++)
		{
			_list_cache = $"{_list_result}{_list[_i][0]}: {_list[_i][1]}\n";
			_list_result = _list_cache;
		}
	
	be_display_set_custom_info(_list_result);
}