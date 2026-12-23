/// @description						This function returns the current date time as string.
/// @param {Bool}						_invert_day							Inverts the day output (10/03/2024 > 03/10/2024).
/// @param {Bool}						_24_hour_mode						Change the hour output (05:30:05 PM > 17:03:05).
/// @param {String}						_day_separator						Change the day separator between numbers.
/// @param {String}						_time_separator						Change the hour separator between numbers.
/// @return {String}

function be_current_time(_invert_day = false, _24_hour_mode = false, _day_separator = "/", _time_separator = ":"){
	
	var _current_day, _current_hour, _new_hour;
	_current_day = $"{current_month}{_day_separator}{current_day}{_day_separator}{current_year}";
	_current_hour = $"{current_hour}{_time_separator}{current_minute}{_time_separator}{current_second}";
	_new_hour = current_hour;
	
	if (_invert_day) _current_day = $"{current_day}{_day_separator}{current_month}{_day_separator}{current_year}";
	
	if !(_24_hour_mode)
		{
			var _is_pm = (current_hour >= 12) ? "PM" : "AM";
			_new_hour = current_hour mod 12;
			
			if (_new_hour == 0) _new_hour = 12;
			
			_current_hour = $"{_new_hour}{_time_separator}{current_minute}{_time_separator}{current_second} [{_is_pm}]";
		}
	
	return $"{_current_day} - {_current_hour}";
}