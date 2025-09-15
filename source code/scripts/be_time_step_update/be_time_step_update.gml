/// @description						Execute code every time step.
/// @param {Function}					_script								Code to execute.
/// @param {Real}						_time								Base time step (by default BE_PROJECT_BASE_FPS macro).
/// @return {Undefined}

function be_time_step_update(_script, _time = BE_PROJECT_BASE_FPS) {
	
	var _time_step = 1/_time;
	global.timestep_counter += delta_time / 1000000;
	
	if (global.timestep_counter > _time_step)
		{
		    var _num_steps = floor(global.timestep_counter / (_time_step));
			
		    for (var i = 0; i < _num_steps; i++)
			    {
					_script();
			    }
			
		    global.timestep_counter = global.timestep_counter % (_time_step);
		}
}