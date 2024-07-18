/// @description						Check if transition state is the given.
/// @param {Real}						_state								Check the transition state using TRANSITION_STATE enum.
/// @return {Bool}

function be_transition_is_state(_state) {
	return (BE_TRANSITION.transition_state == _state);
}