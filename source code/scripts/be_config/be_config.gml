/// @description								Bizarre Engine 2 configuration. You can edit this data but you should't externally call this function.
/// @return {Undefined}

function be_config(){

	// Debug
	#macro BE_DEBUG_LEVEL						DISPLAY_DATA_MODE.NONE		// <-- Set the debug level using DISPLAY_DATA_MODE enum (DISPLAY_DATA_MODE.LIMIT doesn't count as value).
	#macro BE_SHOW_EXCEPTION_FULL				true						// <-- Set this value to "true" if you want a full-dialog error message (set this value true only for debug porpuses).
	
	// FPS and Delta time
	#macro BE_USE_DELTA_TIME					true						// <-- Set this value to "false" to disable Delta time (BE_DELTA will return 1 forever).
	#macro BE_MAX_FPS							0							// <-- Set this value to 0 to auto detect display refresh rate, otherwise set the value to a target fps, negative values will turn into positives (this value can be modifyed using be_display_set_fps function).
	#macro BE_PROJECT_BASE_FPS					60							// <-- Set this value to the current project fps (Gamemakers default: 60).
	
	// Custom engine configs
	#macro BE_CUSTOM_ENGINE						false						// <-- Set this value to "true" if you want to make an engine based on Bizarre Engine 2.
	#macro BE_CUSTOM_ENGINE_NAME				""							// <-- Set a name of your custom engine based on Bizarre Engine 2.
	#macro BE_CUSTOM_ENGINE_VERSION				"v1.0"						// <-- Set a custom version number of your custom engine based on Bizarre Engine 2.
	#macro BE_CUSTOM_ENGINE_SUPPORT_LINK		""							// <-- Set a custom support link of your custom engine based on Bizarre Engine 2.
	
}