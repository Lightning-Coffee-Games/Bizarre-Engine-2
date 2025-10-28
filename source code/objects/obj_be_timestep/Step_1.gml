/// @description update timestep

timestep_counter += delta_time / timestep_delta_factor;

if (timestep_counter + timestep_epsilon > timestep_tickrate)
	{
		if (timestep_pause) return;
		
		var _num_steps = floor((timestep_counter + timestep_epsilon) / timestep_tickrate);
		
		for (var _i = 0; _i < _num_steps; _i++)
			{
				for (var _obj = 0; _obj < array_length(timestep_list); _obj++)
					{
						if (timestep_list[_obj].pause) continue;
						
						timestep_list[_obj].func();
					}
			}
		
		timestep_counter = (timestep_counter + timestep_epsilon) % (timestep_tickrate);
	}

timestep_interpolation = clamp(timestep_counter / timestep_tickrate, 0, 1);