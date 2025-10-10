/// @description						Execute code every time step (this operation needs to be called only once per frame on step event, otherwise will cause a timing collision problem).
/// @param {Function}					_script								Code to execute.
/// @param {Real}						_time_step							Base time step (by default 1/BE_PROJECT_BASE_FPS macro).
/// @return {Undefined}

function be_time_step_update(_script, _time_step = 1/BE_PROJECT_BASE_FPS) {
	
	global.timestep_counter += delta_time / 1000000;
	
	if (global.timestep_counter > _time_step)
		{
		    var _num_steps = floor(global.timestep_counter / _time_step);
			
		    for (var _i = 0; _i < _num_steps; _i++)
			    {
					_script();
			    }
			
		    global.timestep_counter = global.timestep_counter % (_time_step);
		}
}