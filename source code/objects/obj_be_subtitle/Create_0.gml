/// @description declare vars & functions

// vars
text_interval = 400;
text_current_time = 0;
text_pause = false;
text_max = 2;
text_color = c_white;
text_line_sep = 32;
text_line_break = 1200;
text_alpha = 1;
text_size = 1;
text_size_record = 0.8;
text_background = false;
text_background_image = spr_be_subtitle;
text_font = fnt_be_ui_data;
text_record = [];
text_total_record = [];
text_effect = SUBTITLE_EFFECT.DISAPPEAR_TO_Y;
text_displacement_speed = -2;
text_alpha_speed = 0.1;
text_closed_captions = true;
text_x = display_get_gui_width() / 2;
text_y = display_get_gui_height();

// functions here

/// @description									Add a text to show inside subtitles.
/// @param {String}				_text				Text to show.
/// @param {String}				_character			Character name to show (by default empty string).
/// @param {Real}				_time				Set the time before text dissapears, by default uses the text interval value.
/// @param {String}				_separator			If character name exists, this string will be the separator (by default ":").
/// @param {Constant.Color}		_color				Text color on subtitle (NOTE: this property will not override the general subtitle color, use set_subtitle_color function to this).
/// @param {Real}				_alpha				Set the subtitle alpha.
/// @param {Real}				_alpha_onstart		Set the subtitle alpha on start value.
/// @param {Real}				_alpha_speed		Set the subtitle alpha appearing animation speed.
/// @param {Real}				_effect				Set the subtitle dissappear effect using SUBTITLE_EFFECT enum.
/// @param {Real}				_disp_x				Set the subtitle X displacement (by default 0).
/// @param {Real}				_disp_y				Set the subtitle Y displacement (by default same as X displacement).
/// @param {Real}				_displacement_speed	Set the subtitle displacement speed.
/// @return {Undefined}
function add_line(_text, _character = "", _time = self.text_interval, _separator = ":", _color = self.text_color, _alpha = text_alpha, _alpha_onstart = 0, _alpha_speed = self.text_alpha_speed, _effect = self.text_effect, _disp_x = 0, _disp_y = _disp_x, _displacement_speed = self.text_displacement_speed) {
	
	if (self.text_closed_captions)
		{
			_text = string_replace(_text, "<cc>" , "[");
			_text = string_replace(_text, "</cc>" , "]");
		}
	else
		{
			_text = be_string_delete_tag(_text, "<cc>", "</cc>");
		}
	
	var _temp = {
		text: (_character == "") ? $"{_text}" : $"{_character}{_separator} {_text}",
		text_color: _color,
		time: _time,
		alpha_max: _alpha,
		alpha: _alpha_onstart,
		alpha_speed: _alpha_speed,
		effect: _effect,
		displace_x: _disp_x,
		displace_y: _disp_y,
		displacement_speed: _displacement_speed
	};
	
	array_insert(self.text_record, 0, _temp);
	array_insert(self.text_total_record, 0, _temp);
	self.text_current_time = _time;
}

/// @description									Add a text to show inside subtitles using struct, the struct must contain all text properties.
/// @param {Struct}				_struct				Struct data.
/// @return {Undefined}
function add_line_raw(_struct) {
	array_insert(self.text_record, 0, _struct);
	array_insert(self.text_total_record, 0, _struct);
	self.text_current_time = _struct.time;
}

/// @description									Set max value to show subtitle record on screen, zero and negative values are unsupported.
/// @param {Real}				_value				Value to set max text to show on screen (by default 2).
/// @return {Undefined}
function set_max_record_onscreen(_value) {
	self.text_max = (_value == 0) ? 1 : abs(_value);
}

/// @description									Get max subtitles record to show on screen as Real.
/// @return {Real}
function get_max_record_onscreen() {
	return self.text_max;
}

/// @description									Set time for the text to disappear.
/// @param {Real}				_time				Time before text disappears (by default 300).
/// @return {Undefined}
function set_subtitle_interval(_time) {
	self.text_interval = _time;
}

/// @description									Get time of text before disappearing.
/// @return {Real}
function get_subtitle_interval() {
	return self.text_interval;
}

/// @description									Set subtitle general text color.
/// @param {Constant.Color}		_color				Color to change (by default c_white).
/// @return {Undefined}
function set_subtitle_color(_color) {
	self.text_color = _color;
}

/// @description									Get subtitle general text color.
/// @return {Constant.Color}
function get_subtitle_color() {
	return self.text_color;
}

/// @description									Set subtitle alpha (NOTE: once changed, this will take effect the next subtitles, previous ones will have the old color).
/// @param {Real}				_alpha				Alpha value (by default 1).
/// @return {Undefined}
function set_subtitle_alpha(_alpha) {
	self.text_alpha = _alpha;
}

/// @description									Get subtitle alpha value.
/// @return {Real}
function get_subtitle_alpha() {
	return self.text_alpha;
}

/// @description									Set max amount of pixels before string line break.
/// @param {Real}				_width				Text line break value (by default 1200).
/// @return {Undefined}
function set_subtitle_width(_width) {
	self.text_line_break = _width;
}

/// @description									Get the subtitle max amount of pixels before string line break.
/// @return {Real}
function get_subtitle_width() {
	return self.text_line_break;
}

/// @description									Set the subtitle size.
/// @param {Real}				_size				Subtitle size (by default 1).
/// @return {Undefined}
function set_subtitle_size(_size) {
	self.text_size = _size;
}

/// @description									Get the subtitle sizing.
/// @return {Real}
function get_subtitle_size() {
	return self.text_size;
}

/// @description									Set the subtitle record size.
/// @param {Real}				_size				Subtitle record size (by default 0.8).
/// @return {Undefined}
function set_subtitle_record_size(_size) {
	self.text_size_record = _size;
}

/// @description									Get the subtitle record sizing.
/// @return {Real}
function get_subtitle_record_size() {
	return self.text_size_record;
}

/// @description									Set the subtitle effect at end using SUBTITLE_EFFECT enum.
/// @param {Real}				_value				Subtitle effect (by default SUBTITLE_EFFECT.DISAPPEAR_TO_Y).
/// @return {Undefined}
function set_subtitle_effect(_value) {
	self.text_effect = _value;
}

/// @description									Get the subtitle effect at end using SUBTITLE_EFFECT enum as returning values.
/// @return {Real}
function get_subtitle_effect() {
	return self.text_effect;
}

/// @description									Set the subtitle dispalcement speed.
/// @param {Real}				_value				Speed (by default -2).
/// @return {Undefined}
function set_subtitle_displacement_speed(_value) {
	self.text_displacement_speed = _value;
}

/// @description									Get the subtitle dispalcement speed.
/// @return {Real}
function get_subtitle_displacement_speed() {
	return self.text_displacement_speed;
}

/// @description									Set the subtitle alpha speed.
/// @param {Real}				_value				Speed (by default 0.5).
/// @return {Undefined}
function set_subtitle_alpha_speed(_value) {
	self.text_alpha_speed = _value;
}

/// @description									Get the subtitle alpha speed.
/// @return {Real}
function get_subtitle_alpha_speed() {
	return self.text_alpha_speed;
}

/// @description									Enable subtitles to infinite screen showing, a TRUE value enables the infinite showing, otherwise, a FALSE value uses the text interval time, then text disappears.
/// @param {Bool}				_value				Value to set.
/// @return {Undefined}
function set_subtitle_pause(_value) {
	self.text_pause = _value;
}

/// @description									Get if subtitles infinite screen showing is enabled.
/// @return {Bool}
function get_subtitle_pause() {
	return self.text_pause;
}

/// @description									Change the subtitle font.
/// @param {Asset.GMFont}		_font				New font to set.
/// @return {Undefined}
function set_subtitle_font(_font) {
	self.text_font = _font;
}

/// @description									Get the subtitles font.
/// @return {Asset.GMFont}
function get_subtitle_font() {
	return self.text_font;
}

/// @description									Change the subtitle position on screen.
/// @param {Real}				_x					Value X on GUI.
/// @param {Real}				_y					Value Y on GUI.
/// @return {Undefined}
function set_subtitle_pos(_x, _y) {
	self.text_x = _x;
	self.text_y = _y;
}

/// @description									Get the subtitle position on screen as Struct, returning pos_x and pos_y values.
/// @return {Struct}
function get_subtitle_pos() {
	return {
		pos_x: self.text_x,
		pos_y: self.text_y 
	}
}

/// @description									Set the subtitle height separation between lines
/// @param {Real}				_value				New Y sep value.
/// @return {Undefined}
function set_subtitle_sep(_value) {
	self.text_line_sep = _value;
}

/// @description									Get the subtitle height separation between lines.
/// @return {Real}
function get_subtitle_sep() {
	return self.text_line_sep;
}

/// @description									Enable Closed Captions on subtitles by using <cc> and </cc> tags.
/// @param {Bool}				_enable				Value to set.
/// @return {Undefined}
function set_subtitle_closed_captions(_enable) {
	self.text_closed_captions = _enable;
}

/// @description									Get if Closed Captions on subtitles are enabled.
/// @return {bool}
function get_subtitle_closed_captions() {
	return self.text_closed_captions;
}

/// @description									Set the subtitle background (NOTE: function "set_subtitle_alpha" will change the alpha value to match the font alpha).
/// @param {Bool}				_enable				Enable background.
/// @return {Undefined}
function set_subtitle_background(_enable) {
	self.text_background = _enable;
}

/// @description									Get if the subtitle background is enabled.
/// @return {Bool}
function get_subtitle_background() {
	return self.text_background;
}

/// @description									Change the current subtitle background sprite.
/// @param {Asset.GMSprite}		_sprite				New sprite to use.
/// @return {Undefined}
function set_background_sprite(_sprite) {
	self.text_background_image = _sprite;
}

/// @description									Get the subtitle background sprite.
/// @return {Asset.GMSprite}
function get_background_sprite() {
	return self.text_background_image;
}

/// @description									Clears the current subtitle record on screen.
/// @return {Undefined}
function clear_record_onscreen() {
	array_resize(self.text_record, 0);
}

/// @description									Get the subtitle record inside an array (listed in this order: <N: most recent, >N: older).
/// @return {Array<Struct>}
function get_text_record_onscreen() {
	return self.text_record;
}

/// @description									Clears all the existing subtitle record.
/// @return {Undefined}
function clear_record() {
	array_resize(self.text_total_record, 0);
}

/// @description									Get the all subtitle record inside an array (listed in this order: <N: most recent, >N: older).
/// @return {Array<Struct>}
function get_text_record() {
	return self.text_total_record;
}