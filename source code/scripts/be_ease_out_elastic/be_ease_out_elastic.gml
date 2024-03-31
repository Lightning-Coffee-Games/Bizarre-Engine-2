function be_ease_out_elastic(_time, _begin, _change, _duration, _bounce = 0.4){
	
	var _s = 1.7;
	var _p = 0;
	var _a = _change;
	
	if (_time == 0) return _begin;
	
	_time /= _duration;
	
	if (_time == 1) return _begin + _change;
	
	if (!_p) _p = _duration * _bounce;
	
	if (_a < abs(_change))
		{
			_a = _change;
			_s = _p / 4;
		}
	else
		{
			_s = _p / (2 * pi) * arcsin( _change / _a);
		}
	
	return _a * power(2, -10 * _time) * sin((_time * _duration - _s) * (2 * pi) / _p) + _change + _begin;
}