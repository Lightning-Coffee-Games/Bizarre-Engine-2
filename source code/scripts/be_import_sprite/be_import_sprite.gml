/// @description						Import external file as sprite, in case of error returns BE_NO_TEXTURE.
/// @param {String}						_file									Image file to load from.
/// @param {Real}						_sprite_index							Sprite index (Optional, default: 0).
/// @param {Real}						_sprite_origin_x						Sprite X origin (Optional, default: 0).
/// @param {Real}						_sprite_origin_y						Sprite Y origin (Optional, default: 0).
/// @param {Bool}						_sprite_prefetch						Load the sprite into GPU memory (Optional, default: false).
/// @return {Asset.GMSprite}

function be_import_sprite(_file, _sprite_index = 0, _sprite_origin_x = 0, _sprite_origin_y = _sprite_origin_x, _sprite_prefetch = false){
	
	if !(file_exists(_file))
		{
			be_throw_error($"can't find the sprite file [{_file}]");
			return BE_NO_TEXTURE;
		}
	
	return sprite_add_ext(_file, _sprite_index, _sprite_origin_x, _sprite_origin_y, _sprite_prefetch);
}