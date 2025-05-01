/// @description								Start engine macros and variables, add this function inside the Creation Code of the launch room. You souldn't edit this data.
/// @return {Undefined}

function be_init(){
	
	#region engine data
		
		#macro BE_NAME								"Bizarre Engine 2"
		#macro BE_VERSION							"v1.1"
		#macro BE_SUPPORT_LINK						"https://github.com/Coffee-Mug-Games/Bizarre-Engine-2/"
		
	#endregion
	
	#region references
		
		#macro BE_LOGO								spr_be_logo
		#macro BE_LOGO_LINEAR						spr_be_logo_linear
		#macro BE_LOGO_SQUARE						spr_be_logo_square
		#macro BE_NO_TEXTURE						spr_be_no_texture
		#macro BE_DELTA_TIME						obj_be_delta_time
		#macro BE_DISPLAY_DATA						obj_be_display_data
		#macro BE_TRANSITION						obj_be_transition
		#macro BE_EXCEPTION							obj_be_exception
		#macro BE_AUDIO								obj_be_audio
	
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
			DISAPPEAR,
			TRANSPARENT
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
	
	#region screen values
		
		enum DISPLAY_MODE {
			WINDOWED,
			BORDERLESS,
			BORDERLESS_SYSTEM,
			FULLSCREEN
		}
		
		enum DISPLAY_GET {
			SCREEN_FREQUENCY,
			GAMESPEED_FPS,
			GAMESPEED_MICROSECONDS
		}
		
		enum DISPLAY_DATA_MODE {
			NONE,
			FPS,
			DELTA,
			SCREEN,
			ALL_MODES,
			CUSTOM,
			ALL_MODES_CUSTOM,
			LIMIT
		}
		
	#endregion
	
	#region audio
		
		enum AUDIO_TRANSITION_TYPE {
			NONE,
			EMITTER_GAIN,
			SOUND_GAIN,
			EMITTER_GAIN_TRANSITION,
			SOUND_GAIN_TRANSITION
		}
	
	#endregion
	
	#region internal ref
		
		be_config();
		#macro BE_ENGINE_INTERNAL_NAME				(BE_CUSTOM_ENGINE) ? BE_CUSTOM_ENGINE_NAME : BE_NAME
		#macro BE_ENGINE_INTERNAL_VERSION			(BE_CUSTOM_ENGINE) ? BE_CUSTOM_ENGINE_VERSION : BE_VERSION
		#macro BE_ENGINE_INTERNAL_SUPPORT_LINK		(BE_CUSTOM_ENGINE) ? BE_CUSTOM_ENGINE_SUPPORT_LINK : BE_SUPPORT_LINK
		#macro BE_ENGINE_INTERNAL_ADDITIONAL		(BE_CUSTOM_ENGINE) ? $"{BE_CUSTOM_ENGINE_NAME} based on {BE_NAME} {BE_VERSION}" : $"{BE_NAME} {BE_VERSION}"
	
	#endregion
	
}