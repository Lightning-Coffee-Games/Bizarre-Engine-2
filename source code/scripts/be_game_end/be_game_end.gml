/// @description						Finish the game deactivating or destroying instances and final script executing.
/// @param {Array}						_instances							Instance list to deactivate.
/// @param {Bool}						_instances_destroy					Destroy instances after deactivate.
/// @param {Function, Asset.GMScript}	_script_execute						Execute a function or script before game ends.
/// @param {Real}						_return_code						Return code of game_end execution.
/// @return {Undefined}

function be_game_end(_instances = undefined, _instances_destroy = false, _script_execute = undefined, _return_code = 0){
	
	if !is_undefined(_instances)
		{
			for (var _i = 0; _i < array_length(_instances); _i++)
				{
					if (_instances_destroy) instance_destroy(_instances[_i]);
					else instance_deactivate_object(_instances[_i]);
				}
		}
	
	if !is_undefined(_script_execute) if is_method(_script_execute) _script_execute() else script_execute(_script_execute);
	
	audio_stop_all();
	game_end(_return_code);
}