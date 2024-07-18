/// @description						Stop the Bizarre Engine 2 transition anim.
/// @return {Undefined}

function be_transition_stop() {
	BE_TRANSITION.transition_state = TRANSITION_STATE.NONE;
}