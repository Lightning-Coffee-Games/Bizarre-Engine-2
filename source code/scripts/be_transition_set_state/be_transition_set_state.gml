/// @description						Set the transition state.
/// @param {Real}						_state								New state value using TRANSITION_STATE enum.
/// @return {Undefined}

function be_transition_set_state(_state) {
	BE_TRANSITION.transition_state = _state;
}