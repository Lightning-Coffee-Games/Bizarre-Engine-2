/// @description								Set a parallax effect using layers, listing as array or struct (open the script to see the example bellow).
/// @param {Array[Array[Any]], Array[Struct]}	_list						List of diferent backgrounds items.
/// @param {Constant.Color}						_blend_color						Set the blend color of the layer.
/// @return {Undefined}

function be_draw_parallax_layer(_list, _blend_color = c_white){
	
	var _bg, _data;
	_data = {
		layerid: "",
		sprite: BE_NO_TEXTURE,
		x: 0,
		y: 0,
		htiled: false,
		vtiled: false,
		hspeed: 0,
		vspeed: 0,
		alpha: 0,
	}
	
	for (var _item = 0; _item < array_length(_list); _item++)
		{
			if (is_array(_list[_item]))
				{
					_data = {
						layerid: _list[_item][0],
						sprite: _list[_item][1],
						x: _list[_item][2],
						y: _list[_item][3],
						htiled: _list[_item][4],
						vtiled: _list[_item][5],
						hspeed: _list[_item][6],
						vspeed: _list[_item][7],
						alpha: _list[_item][8],
					}
				}
			
			if (is_struct(_list[_item]))
				{
					_data = {
						layerid: _list[_item].layerid,
						sprite: _list[_item].sprite,
						x: _list[_item].x,
						y: _list[_item].y,
						htiled: _list[_item].htiled,
						vtiled: _list[_item].vtiled,
						hspeed: _list[_item].hspeed,
						vspeed: _list[_item].vspeed,
						alpha: _list[_item].alpha,
					}
				}
					
			var _layer = layer_get_id(_data.layerid);
			
			if !(layer_background_exists(_layer, _data.sprite))
				{
					_bg = layer_background_create(_layer, _data.sprite);
				}
			else
				{
					_bg = layer_background_get_id(_layer);
					layer_background_sprite(_bg, _data.sprite);
				}
			
			layer_x(_layer, _data.x);
			layer_y(_layer, _data.y);
			layer_background_htiled(_bg, _data.htiled);
			layer_background_vtiled(_bg, _data.vtiled);
			layer_hspeed(_layer, _data.hspeed);
			layer_vspeed(_layer, _data.vspeed);
			layer_background_alpha(_bg, _data.alpha);
			layer_background_blend(_bg, _blend_color);
		}
}


/*
	// Array compose
	[Layer ID,	sprite,			x,		y,		is_htiled,	is_vtiled,	hspeed,	vspeed,	alpha]
	[String,	Asset.GMSprite,	Real,	Real,	Bool,		Bool,		Real,	Real,	Real]
	
	// Struct compose
	{
		layerid: String,
		sprite: Asset.GMSprite,
		x: Real,
		y: Real,
		htiled: Bool,
		vtiled: Bool,
		hspeed: Real,
		vspeed: Real,
		alpha: Real,
	}
	
	// Example 1: using arrays
	var _background = [
						["parallax",	BE_NO_TEXTURE, room_width/2, 300, true, false, -2, 0, 1],
						["parallax2",	BE_NO_TEXTURE, room_width/2, 332, true, false, -3, 0, 1],
						["parallax3",	BE_NO_TEXTURE, room_width/2, 364, true, false, -4, 0, 1]
					];
	
	// Example 2: using structs
	var _background = [
						{ layerid: "parallax",	sprite: BE_NO_TEXTURE, x: room_width/2, y: 300, htiled: true, vtiled: false, hspeed: -2, vspeed: 0, alpha: 1 },
						{ layerid: "parallax2", sprite: BE_NO_TEXTURE, x: room_width/2, y: 332, htiled: true, vtiled: false, hspeed: -3, vspeed: 0, alpha: 1 },
						{ layerid: "parallax3", sprite: BE_NO_TEXTURE, x: room_width/2, y: 364, htiled: true, vtiled: false, hspeed: -4, vspeed: 0, alpha: 1 }
					];
	
	// Example 3: using both arrays and structs combined.
	var _background = [
						{ layerid: "parallax",	sprite: BE_NO_TEXTURE,	x: room_width/2,	y: 300, htiled: true,	vtiled: false,	hspeed: -2, vspeed: 0,	alpha: 1 },
						["parallax2",			BE_NO_TEXTURE,			room_width/2,		332,	true,			false,			-3,			0,			1],
						{ layerid: "parallax3", sprite: BE_NO_TEXTURE,	x: room_width/2,	y: 364, htiled: true,	vtiled: false,	hspeed: -4, vspeed: 0,	alpha: 1 }
					];
*/