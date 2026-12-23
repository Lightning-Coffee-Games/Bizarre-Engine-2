/// @description						Delete a text range using tags, for example "Hello <World, how are you>?", by setting tags "<" and ">" whis will return only "Hello?".
/// @param {String}						_text								Incoming text.
/// @param {String}						_tag_start							Opening tag for start range.
/// @param {String}						_tag_end							Closing tag for end range.
/// @param {Bool}						_trim_start							Trim the begin whitespace of the resulting string (by default true).
/// @param {Bool}						_trim_end							Trim the end whitespace of the resulting string (by default true).
/// @return {String}

function be_string_delete_tag(_text, _tag_start, _tag_end, _trim_start = true, _trim_end = true) {
	
	var _pos_start, _pos_end;
	
    while (true)
	    {
	        _pos_start = string_pos(_tag_start, _text);
	        if (_pos_start <= 0) break;
			
	        _pos_end = string_pos_ext(_tag_end, _text, _pos_start);
	        if (_pos_end <= 0) break;
			
	        var _after_end = _pos_end + string_length(_tag_end);
	        _text = string_copy(_text, 1, _pos_start - 1) + string_copy(_text, _after_end, string_length(_text) - _after_end + 1);
	    }
	
    if (_trim_start) _text = string_trim_start(_text);
    if (_trim_end) _text = string_trim_end(_text);
	
    return _text;
}