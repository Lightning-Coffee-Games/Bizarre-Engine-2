// SAFE REMOVE: This code has no Bizarre Engine 2 dependencies.

/// @description						Make scanlines effect.
/// @param {Real}						_ammount								Ammount of lines.
/// @param {Real}						_x										X position.
/// @param {Real}						_y										Y position.
/// @param {Real}						_w										Width position.
/// @param {Real}						_h										Height position.
/// @param {Asset.GMSprite}				_sprite									Custom scanline sprite.
/// @param {Real}						_sprite_index							Scanline sprite index.
/// @param {Real}						_alpha									Scanline alpha.
/// @param {Constant.Color}				_color									Color blend.
/// @return {Undefined}

function be_draw_scanlines(_ammount = round(display_get_gui_width()/10), _x = 0, _y = 0, _w = display_get_gui_width(), _h = 10, _sprite = spr_be_scanline, _sprite_index = 0, _alpha = 0.2, _color = c_white){
	
	for (var _i = 0; _i < _ammount; _i++)
		{
			draw_sprite_stretched_ext(_sprite, _sprite_index, _x, _y + (_h * _i), _w, _h, _color, _alpha);
		}

}