// UNSAFE REMOVE: Main code to Bizarre Engine 2 dependencies.

/// @description								Start engine macros and variables, add this function inside the Creation Code of the launch room.
/// @return {Undefined}

function be_init(){
	
	// Data you can edit
	
	#region basic
	
		#macro BE_CUSTOM							false	// <-- Set this value to "true" if you customized the base files.
		#macro BE_DEBUG_LEVEL						3		// <-- This value rounds between 0 and 3, other value will cause an error.
		#macro BE_MAX_FPS							0		// <-- Set this value to 0 to auto detect display refresh rate, otherwise set the value to a target fps.
	
	#endregion
	
	// Data you shouldn't edit
	
	#region engine
	
		#macro BE_NAME								"Bizarre Engine 2"
		#macro BE_VERSION							"v0.94"
		#macro BE_SUPPORT_LINK						"https://github.com/Coffee-Mug-Games"
		
	#endregion
	
	#region references
		
		#macro BE_LOGO								spr_be_logo
		#macro BE_NO_TEXTURE						spr_be_no_texture
		#macro BE_DELTA_TIME						obj_be_delta_time
		#macro BE_DISPLAY_DATA						obj_be_display_data
		#macro BE_TRANSITION						obj_be_transition
	
	#endregion
	
	#region depth
	
		#macro BE_BASE_DEPTH						9999
		#macro BE_DELTA_TIME_DATA_DEPTH				BE_BASE_DEPTH
		#macro BE_DISPLAY_DATA_DEPTH				BE_BASE_DEPTH - 1
		#macro BE_TRANSITION_DEPTH					BE_BASE_DEPTH
	
	#endregion
	
	#region transition values
		
		enum TRANSITION_STYLE {
			TO_RIGHT,
			TO_LEFT,
			DISAPPEAR
		}
		
		enum TRANSITION_STATE {
			NONE,
			START,
			END,
			TRANSITION_STARTING,
			TRANSITION_ENDING
		}
		
		enum RAINBOW_STATE {
			NONE,
			INCREASE,
			DECREASE,
			RESTART
		}
		
	#endregion
	
}