/// @description defiene vals

timestep_list = [];
timestep_pause = false;
timestep_counter = 0;
timestep_tickrate = 1 / BE_PROJECT_BASE_FPS;
timestep_epsilon = 1 / BE_EPSILON;
timestep_interpolation = 0;
timestep_delta_factor = 1000000;
timestep_max_steps = BE_MAX_STEPS;

// functions here

/// @description										Add the function to the timestep queue. It's highly recommended to set _check_duplicated parametrer value to True if this runs in the Step event or False if this runs in the Create event.
/// @param {String, Id.Instance}	_id					Function identifier.
/// @param {Function}				_method				Method to call every time step.
/// @param {Bool}					_check_duplicated	Enable ID check duplication (by default True).
/// @return {Undefined}
function queue_add(_id, _method, _check_duplicated = true) {
	
	if (_check_duplicated && self.queue_exists(_id)) return;
	
	var _obj = {
		id: _id,
		func: _method,
		pause: false
	};
	
	array_push(self.timestep_list, _obj);
}

/// @description										Returns the full timestep queue, including ID, function and pause state.
/// @return {Array<Struct>}
function queue_get_list() {
	return self.timestep_list;
}

/// @description										Clears the all the entries from the timestep queue.
/// @return {Undefined}
function queue_clear() {
	array_resize(self.timestep_list, 0);
}

/// @description										Removes a function from the timestep queue.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Undefined}
function queue_delete(_id) {
	
	var _pos = self.queue_find(_id);
	
	if (_pos != undefined)
		{
			array_delete(self.timestep_list, _pos, 1);
			return;
		}
	
	be_throw_error($"Can't delete ID from queue, ID [{_id}] does not exists");
}

/// @description										Returns the current ID position of the queue execution order, if ID doesn't exist returns Undefined.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Real, Undefined}
function queue_find(_id) {
	
	for (var _i = 0; _i < array_length(self.timestep_list); _i++)
		{
			if (self.timestep_list[_i].id == _id)
				{
					return _i;
				}
		}
	
	return undefined;
}

/// @description										Returns the current ID exists on the queue execution order.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Bool}
function queue_exists(_id) {
	return (self.queue_find(_id) != undefined);
}

/// @description										Sets the global timestep pause state.
/// @param {Bool}					_pause				New pause value.
/// @return {Undefined}
function set_pause(_pause) {
	self.timestep_pause = _pause;
}

/// @description										Returns whether the global timestep is paused.
/// @return {Bool}
function get_pause() {
	return self.timestep_pause;
}

/// @description										Sets the pause state for a specific ID.
/// @param {String, Id.Instance}	_id					Object ID.
/// @param {Bool}					_pause				New pause value.
/// @return {Undefined}
function set_pause_id(_id, _pause) {
	
	var _pos = self.queue_find(_id);
	
	if (_pos != undefined)
		{
			self.timestep_list[_pos].pause = _pause;
			return;
		}
	
	be_throw_error($"Can't set pause value, ID [{_id}] does not exists");
}

/// @description										Returns whether a specific ID's timestep is paused.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Bool}
function get_pause_id(_id) {
	
	var _pos = self.queue_find(_id);
	
	if (_pos != undefined)
		{
			return self.timestep_list[_pos].pause;
		}
	
	be_throw_error($"Can't get pause value, ID [{_id}] does not exists");
}

/// @description										Sets the timestep tickrate (by default BE_PROJECT_BASE_FPS macro).
/// @param {Real}					_value				New tickrate value.
/// @return {Undefined}
function set_tickrate(_value) {
	self.timestep_tickrate = 1 / _value;
}

/// @description										Returns the current timestep tickrate (steps per second).
/// @return {Real}
function get_tickrate() {
	return (1 / self.timestep_tickrate);
}

/// @description										Returns the current timestep duration (seconds per step).
/// @return {Real}
function get_tickrate_duration() {
	return self.timestep_tickrate;
}

/// @description										Sets the epsilon used for floating-point precision correction in the timestep.
/// @param {Real}					_value				New epsilon value (by default BE_EPSILON).
/// @return {Undefined}
function set_epsilon(_value) {
	self.timestep_epsilon = 1 / _value;
}

/// @description										Returns the current timestep epsilon value.
/// @return {Real}
function get_epsilon() {
	return (1 / self.timestep_epsilon);
}

/// @description										Sets the delta factor value expressed in microseconds.
/// @param {Real}					_value				New delta factor value (by default 1000000).
/// @return {Undefined}
function set_delta_factor(_value) {
	self.timestep_delta_factor = _value;
}

/// @description										Returns the current timestep delta factor value.
/// @return {Real}
function get_delta_factor() {
	return self.timestep_delta_factor;
}

/// @description										Sets the max amount of steps per frame.
/// @param {Real}					_value				New limit (minimum 1).
/// @return {Undefined}
function set_max_steps(_value) {
	self.timestep_max_steps = max(1, floor(_value));
}

/// @description										Returns the max amount of steps per frame.
/// @return {Real}
function get_max_steps() {
	return self.timestep_max_steps;
}

/// @description										Returns the current timestep interpolation (0 - 1).
/// @return {Real}
function get_interpolation() {
	return self.timestep_interpolation;
}