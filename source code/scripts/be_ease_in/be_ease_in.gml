function be_ease_in(_time, _begin, _change, _duration){

	_time /= _duration;
	
	return _change * _time * _time * _time + _begin;
}