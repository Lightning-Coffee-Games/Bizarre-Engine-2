// UNSAFE REMOVE: Main code to Bizarre Engine 2 dependencies.

/// @description								Start engine macros and variables, add this function inside the Creation Code of the launch room.
/// @return {Undefined}

function be_init(){
	
	#region basic data
	
		#macro BE_NAME								"Bizarre Engine 2"
		#macro BE_VERSION							"v0.9"
		#macro BE_CUSTOM							false
		#macro BE_DEBUG								false
		#macro BE_DEBUG_LEVEL						3
		#macro BE_MAX_FPS							0
		#macro BE_SUPPORT_LINK						"https://www.github.com/brunoo1545"
	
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
	
	
	//on start log
	var _log_bar = "-------------------------------";
	show_debug_message($"{_log_bar}| {BE_NAME} initialized |{_log_bar}");
}