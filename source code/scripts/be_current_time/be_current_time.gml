// SAFE REMOVE: This code has no Bizarre Engine 2 dependencies.

/// @description						This function will return the current date time as string.
/// @param {Bool}						_invert_day							Inverts the day output (10/03/2024 > 03/10/2024).
/// @param {Bool}						_24_hour_mode						Change the hour output (05:30:05 PM > 17:03:05).
/// @return {String}

function be_current_time(_invert_day = false, _24_hour_mode = false){
	
	var _current_day, _current_hour, _new_hour;
	_current_day = $"{current_month}/{current_day}/{current_year}";
	_current_hour = $"{current_hour}:{current_minute}:{current_second}";
	_new_hour = current_hour;
	
	if (_invert_day) then _current_day = $"{current_day}/{current_month}/{current_year}";
	
	if !(_24_hour_mode)
		{
			var _is_pm = (current_hour > 12) ? "PM" : "AM";
			
			if (current_hour > 12) then	_new_hour = current_hour - 12;
			
			_current_hour = $"{_new_hour}:{current_minute}:{current_second} [{_is_pm}]";
		}
	
	return $"{_current_day} - {_current_hour}";
}