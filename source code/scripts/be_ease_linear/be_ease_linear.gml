function be_ease_linear(_time, _begin, _change, _duration){

	_time /= _duration;
	
	return _change * _time + _begin;
}