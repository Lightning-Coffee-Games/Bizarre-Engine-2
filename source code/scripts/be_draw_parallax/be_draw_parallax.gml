/// @description								Draw a parallax effect using sprites, listing as array or struct (open script for example and description bellow).
/// @param {Array[Array[Any]], Array[Struct]}	_list						List of diferent backgrounds items.
/// @return {Undefined}

function be_draw_parallax(_list){
	
	var _data = {
		sprite: BE_NO_TEXTURE,
		index: 0,
		x: 0,
		y: 0,
		tiled: false
	};
	
	for (var _item = 0; _item < array_length(_list); _item++)
		{
			if (is_array(_list[_item]))
				{
					_data = {
						sprite: _list[_item][0],
						index: _list[_item][1],
						x: _list[_item][2],
						y: _list[_item][3],
						tiled: _list[_item][4]
					};
				}
			
			if (is_struct(_list[_item]))
				{
					_data = {
						sprite: _list[_item].sprite,
						index: _list[_item].index,
						x: _list[_item].x,
						y: _list[_item].y,
						tiled: _list[_item].tiled
					};
				}
			
			if (_data.tiled)
				{
					draw_sprite_tiled_ext(_data.sprite, _data.index, _data.x, _data.y, 1, 1, c_white, 1);
				}
			else
				{
					draw_sprite(_data.sprite, _data.index, _data.x, _data.y);
				}
		}
}


/*
	// Array compose
	[sprite,			index,	x,		y,		tiled]
	[Asset.GMSprite,	Real,	Real,	Real,	Bool]
	
	// Struct compose
	{
		sprite: Asset.GMSprite, 
		index: Real, 
		x: Real, 
		y: Real, 
		tiled: Bool
	}
	
	// Example 1: using arrays
	var _background = [	
						[spr_background,	0,	0,		360,				false],
						[spr_background,	1,	_x,		128,				true],
						[spr_background_2,	0,	_x,		room_height - 128,	true]
					];
	
	// Example 2: using structs
	var _background = [	
						{ sprite: spr_background, index: 0, x: 0,	y: 360,					tiled: false },
						{ sprite: spr_background, index: 1, x: _x,	y: 128,					tiled: true },
						{ sprite: spr_background, index: 2, x: _x,	y: room_height - 128,	tiled: true }
					];
	
	// Example 3: using both arrays and structs combined.
	var _background = [	
						{ sprite: spr_background,	index: 0,	x: 0,	y: 360,					tiled: false },
						[spr_background,			1,			_x,		128,					true],
						{ sprite: spr_background,	index: 2,	x: _x,	y: room_height - 128,	tiled: true }
					];
*/