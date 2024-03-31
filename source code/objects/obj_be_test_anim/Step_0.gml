/// @description 

//test
if (time < duration)
	{
		
		switch (effect)
			{
				case 1:
					x = be_ease_in(time, start, destination - start, duration);
				break;
				
				case 2:
					x = be_ease_in_out(time, start, destination - start, duration);
				break;
				
				case 3:
					x = be_ease_out_elastic(time, start, destination - start, duration);
				break;
				
				default:
					x = be_ease_linear(time, start, destination - start, duration);
				break;
			}
		
		time++;
	}
else
	{
		var _temp_start = start;
		start = destination;
		destination = _temp_start;
		time = 0;
	}