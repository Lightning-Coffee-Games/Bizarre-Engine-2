/// @function							be_timestep_update(script, tickrate)
/// @description						Execute a simple time step code every tick.
///										NOTE: This operation needs to be called only once per frame on step event, otherwise will cause a timing collision problem.
///										WARNING: This is a deprecated function and should not be used on the final game, use BE_TIMESTEP controller instead.
/// @param {Function, Asset.GMScript}	_script								Function or code to execute every tick.
/// @param {Real}						_tickrate							Base time step tickrate (by default 1/BE_PROJECT_BASE_FPS macro).
/// @return {Undefined}
/// @deprecated

function be_timestep_update(_script, _tickrate = 1/BE_PROJECT_BASE_FPS) {
	
	global.timestep_counter += delta_time / 1000000;
	
	if (global.timestep_counter > _tickrate)
		{
		    var _num_steps = floor(global.timestep_counter / _tickrate);
			
		    for (var _i = 0; _i < _num_steps; _i++)
			    {
					if (is_method(_script)) _script() else script_execute(_script);
			    }
			
		    global.timestep_counter = global.timestep_counter % (_tickrate);
		}
}