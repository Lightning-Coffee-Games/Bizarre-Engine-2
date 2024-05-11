// UNSAFE REMOVE: This code has Bizarre Engine 2 dependencies.

/// @description						Import external file as sprite.
/// @param {String}						_file									Image file to load as sprite.
/// @param {Real}						_sprite_index							Sprite index (Optional, default: 0).
/// @param {Real}						_sprite_origin_x						Sprite X origin (Optional, default: 0).
/// @param {Real}						_sprite_origin_y						Sprite Y origin (Optional, default: 0).
/// @param {Bool}						_sprite_prefetch						Load the sprite into GPU memory (Optional, default: false).
/// @return {Asset.GMSprite}

function be_import_sprite(_file, _sprite_index = 0, _sprite_origin_x = 0, _sprite_origin_y = _sprite_origin_x, _sprite_prefetch = false){
	
	var _result;
	
	if !(file_exists(_file))
		{
			_result = BE_NO_TEXTURE;
			be_show_error($"can't find the sprite file [{_file}]");
		}
	else
		{
			_result = sprite_add_ext(_file, _sprite_index, _sprite_origin_x, _sprite_origin_y, _sprite_prefetch);
		}
	
	return _result;
}