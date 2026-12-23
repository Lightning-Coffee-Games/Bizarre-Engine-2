/// @description						Stop the current transition.
/// @return {Undefined}

function be_transition_stop() {
	BE_TRANSITION.transition_state = TRANSITION_STATE.NONE;
}