/// @description						Play a Bizarre Engine 2 transition with the next parameters.
/// @param {Real}						_style								Set the transition style using TRANSITION_STYLE enum.
/// @param {Real}						_state								Start with a transition state using TRANSITION_STATE enum.
/// @param {Real}						_speed								Set the transition speed.
/// @param {Bool}						_loop								Set a transition loop.
/// @param {Constant.Color}				_color								Set a transition color.
/// @return {Undefined}

function be_transition_play(_style, _state, _speed, _loop = false, _color = c_black) {
	BE_TRANSITION.transition_style = _style;
	BE_TRANSITION.transition_state = _state;
	BE_TRANSITION.transition_speed = _speed;
	BE_TRANSITION.transition_loop = _loop;
	BE_TRANSITION.transition_color = _color;
}