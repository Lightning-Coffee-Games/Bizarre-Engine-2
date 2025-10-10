/// @description defiene vals

global.timestep_counter = 0;

timestep_list = [];
timestep_pause = false;
timestep_counter = 0;
timestep_tickrate = 1/BE_PROJECT_BASE_FPS;

// functions here

/// @description										Add a function to the time step queue. It's highly recommended set _check_duplicated parametrer value to True if this timestep code wil run on the Step event, if is Create event set to False.
/// @param {String, Id.Instance}	_id					Function identifier.
/// @param {Function}				_method				Method to call every time step.
/// @param {Bool}					_check_duplicated	Enable ID check duplication (by default True).
/// @return {Undefined}
function queue_add(_id, _method, _check_duplicated = true) {
	
	var _data = {
		id: _id,
		func: _method,
		pause: false
	};
	
	if (_check_duplicated)
		{
			for (var _i = 0; _i < array_length(self.timestep_list); _i++)
				{
					if (self.timestep_list[_i].id == _id) return;
				}
		}
	
	array_push(self.timestep_list, _data);
}

/// @description										Get the time step function queue.
/// @return {Array<Struct>}
function queue_get_list() {
	return self.timestep_list;
}

/// @description										Clears the all time step queue.
/// @return {Undefined}
function queue_clear() {
	array_resize(self.timestep_list, 0);
}

/// @description										Remove a function of the time step queue.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Undefined}
function queue_delete(_id) {
	
	for (var _i = 0; _i < array_length(self.timestep_list); _i++)
		{
			if (self.timestep_list[_i].id == _id) array_delete(self.timestep_list, _i, 1);
		}
}

/// @description										Set the time step pause.
/// @param {Bool}					_pause				Set the pause.
/// @return {Undefined}
function set_pause(_pause) {
	self.timestep_pause = _pause;
}

/// @description										Get if the time step is paused.
/// @return {Bool}
function get_pause() {
	return self.timestep_pause;
}

/// @description										Set the time step pause.
/// @param {String, Id.Instance}	_id					Object ID.
/// @param {Bool}					_pause				Set the pause.
/// @return {Undefined}
function set_pause_id(_id, _pause) {
	
	for (var _i = 0; _i < array_length(self.timestep_list); _i++)
		{
			if (self.timestep_list[_i].id == _id) self.timestep_list[_i].pause = _pause;
		}
}

/// @description										Get if the time step is paused.
/// @param {String, Id.Instance}	_id					Object ID.
/// @return {Bool}
function get_pause_id(_id) {
	
	for (var _i = 0; _i < array_length(self.timestep_list); _i++)
		{
			if (self.timestep_list[_i].id == _id) return self.timestep_list[_i].pause;
		}
}

/// @description										Set the time step pause.
/// @param {Real}					_value				Set the base time step tickrate (by default 1/BE_PROJECT_BASE_FPS macro).
/// @return {Undefined}
function set_tickrate(_value) {
	self.timestep_tickrate = _value;
}

/// @description										Get the time step tickrate.
/// @return {Real}
function get_tickrate() {
	return self.timestep_tickrate;
}