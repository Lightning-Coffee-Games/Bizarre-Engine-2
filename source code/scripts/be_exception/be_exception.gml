/// @description						Throw a error message when the game has an exception.
/// @return {Undefined}

function be_exception(){
	exception_unhandled_handler(function (_exception){
		
		audio_stop_all();
		
		var _title, _message, _support;
		_title = $"{BE_ENGINE_INTERNAL_NAME} Crash Reporter";
		_message = $"{_title}\n\nError info: {_exception.message}";
		_support = $"In case of {BE_ENGINE_INTERNAL_NAME} error, please contact us for more support: {BE_ENGINE_INTERNAL_SUPPORT_LINK}";
		
		if (BE_SHOW_EXCEPTION_FULL)
			{
				_message = $"{_title}\n\n\nError info: {_exception.message}\n\nScript: {_exception.script} (line {_exception.line})\n\n\nGamemaker runtime: {GM_runtime_version}\n{BE_ENGINE_INTERNAL_NAME} Metadata: [version: {BE_ENGINE_INTERNAL_VERSION}, custom: {BE_CUSTOM_ENGINE}, debug level: {BE_DEBUG_LEVEL}, max fps: {BE_MAX_FPS}, delta time: {BE_USE_DELTA_TIME}, base fps: {BE_PROJECT_BASE_FPS}]";
			}
		else
			{
				_message = $"{_title}\n\n\nError info: {_exception.message}";
			}
		
		if (os_type == os_windows)
			{
				show_message($"{_message}\n\n\n{_support}\n\n\n\n{BE_ENGINE_INTERNAL_ADDITIONAL}");
			}
		else
			{
				show_message_async($"{_message}\n\n\n{_support}\n\n\n\n{BE_ENGINE_INTERNAL_ADDITIONAL}");
			}
	});
}