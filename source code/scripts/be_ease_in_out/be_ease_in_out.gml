function be_ease_in_out(_time, _begin, _change, _duration){

	_time /= _duration/2;
	
	if (_time < 1) return _change / 2 * _time * _time + _begin;
	
	_time--;	
	
	return -_change/2 * (_time * (_time - 2) - 1) + _begin;
}