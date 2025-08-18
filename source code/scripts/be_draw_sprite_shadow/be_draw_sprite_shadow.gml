/// @description						Draw a sprite with a basic shadow.
/// @param {Asset.GMSprite}				_sprite									Sprite to draw.
/// @param {Real}						_subimg									Sub image.
/// @param {Real}						_x										X position.
/// @param {Real}						_y										Y position.
/// @param {Real}						_sep_x									Shadow separation X.
/// @param {Real}						_sep_y									Shadow separation Y.
/// @param {Real}						_scale_x								Sprite scale X.
/// @param {Real}						_scale_y								Sprite scale Y.
/// @param {Real}						_rot									Sprite rotation.
/// @param {Constant.Color}				_color									Text color.
/// @param {Constant.Color}				_color_shadow							Shadow text color.
/// @param {Real}						_alpha									Text alpha value.
/// @return {Undefined}

function be_draw_sprite_shadow(_sprite, _subimg, _x, _y, _sep_x = 3, _sep_y = _sep_x, _scale_x = 1, _scale_y = _scale_x, _rot = 0,  _color = c_white, _color_shadow = c_black, _alpha = 1){
	
	draw_sprite_ext(_sprite, _subimg, _x + _sep_x, _y + _sep_y, _scale_x, _scale_y, _rot, _color_shadow, _alpha);
	draw_sprite_ext(_sprite, _subimg, _x, _y, _scale_x, _scale_y, _rot, _color, _alpha);
}