/// @description						Set a parallax effect using diferent backgrounds.
/// @param {Array[Array[Any]]}			_list								Array to set the diferent backgrounds (open the script to see the example bellow).
/// @param {Constant.Color}				_blend_color						Set the blend color of the layer.
/// @return {Undefined}

function be_draw_parallax_layer(_list, _blend_color = c_white){
	
	var _bg;
	
	for (var _i = 0; _i < array_length(_list); _i++)
		{
			var _layer = layer_get_id(_list[_i][0]);
			
			if !(layer_background_exists(_layer, _list[_i][1]))
				{
					_bg = layer_background_create(_layer, _list[_i][1]);
				}
			else
				{
					_bg = layer_background_get_id(_layer);
					layer_background_sprite(_bg, _list[_i][1]);
				}
			
			layer_x(_layer, _list[_i][2]);
			layer_y(_layer, _list[_i][3]);
			layer_background_htiled(_bg, _list[_i][4]);
			layer_background_vtiled(_bg, _list[_i][5]);
			layer_hspeed(_layer, _list[_i][6]);
			layer_vspeed(_layer, _list[_i][7]);
			layer_background_alpha(_bg, _list[_i][8]);
			layer_background_blend(_bg, _blend_color);
		}
}

/*
	// Compose
	[Layer ID,	sprite,			x,		y,		is_htiled,	is_vtiled,	hspeed,	vspeed,	alpha]
	[String,	Asset.GMSprite,	Real,	Real,	Bool,		Bool,		Real,	Real,	Real]

	// example		
	var _example = [
						["parallax",	BE_NO_TEXTURE, room_width/2, 300, true, false, -2, 0, 1],
						["parallax2",	BE_NO_TEXTURE, room_width/2, 332, true, false, -3, 0, 1],
						["parallax3",	BE_NO_TEXTURE, room_width/2, 364, true, false, -4, 0, 1]
					];
*/