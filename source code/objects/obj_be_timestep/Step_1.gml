/// @description update timestep

if (timestep_pause) return;

timestep_counter += delta_time / timestep_delta_factor;

if (timestep_counter + timestep_epsilon > timestep_tickrate)
	{
		var _num_steps = min(floor((timestep_counter + timestep_epsilon) / timestep_tickrate), timestep_max_steps);
		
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