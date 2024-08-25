/// @description						Draw a parallax effect using diferent backgrounds.
/// @param {Array[Array[Any]]}			_list								Array to set the diferent backgrounds.
/// @return {Undefined}

function be_draw_parallax(_list){
	
	for (var _i = 0; _i < array_length(_list); _i++)
		{
			if (_list[_i][4])
				{
					draw_sprite_tiled_ext(_list[_i][0], _list[_i][1], _list[_i][2], _list[_i][3], 1, 1, c_white, 1);
				}
			else
				{
					draw_sprite(_list[_i][0], _list[_i][1], _list[_i][2], _list[_i][3]);
				}
		}
}


/*
	// Compose
	[sprite,			index,	x,		y,		is_tiled]
	[Asset.GMSprite,	Real,	Real,	Real,	Bool]
	
	// example
	var _example = [	
						[spr_background,	0,	0,		360,				false],
						[spr_background,	1,	_x,		128,				true],
						[spr_background_2,	0,	_x,		room_height - 128,	true]
					];
*/