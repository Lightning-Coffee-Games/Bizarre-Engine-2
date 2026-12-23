/// @description						Executes a function at a fixed tickrate. Call it every Step. Each _key keeps its own time counter, so it can be called several times per frame using different keys.
///										NOTE: It is not affected by the pause or the step limit of the BE_TIMESTEP controller.
/// @param {Function, Asset.GMScript}	_script				Function or script to execute every tick.
/// @param {Real}						_tickrate			Duration of each tick in seconds (by default 1/BE_PROJECT_BASE_FPS).
/// @param {String}						_key				Counter identifier (by default the caller instance ID as string).
/// @return {Undefined}

function be_timestep_update(_script, _tickrate = 1/BE_PROJECT_BASE_FPS, _key = string(id)) {
	
	static _counters = {};
	
	if !(variable_struct_exists(_counters, _key)) _counters[$ _key] = 0;
	
	_counters[$ _key] += delta_time / 1000000;
	
	if (_counters[$ _key] > _tickrate)
		{
		    var _num_steps = floor(_counters[$ _key] / _tickrate);
			
		    for (var _i = 0; _i < _num_steps; _i++)
			    {
					if (is_method(_script)) _script() else script_execute(_script);
			    }
			
		    _counters[$ _key] = _counters[$ _key] % (_tickrate);
		}
}