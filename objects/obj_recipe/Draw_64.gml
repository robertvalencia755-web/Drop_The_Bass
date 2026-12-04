draw_self();

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Check if mouse is hovering over recipe
if (position_meeting(_mx, _my, id)) {

    show_debug_message("HOVERING!");

    var _startX = _mx - 32;
    var _startY = _my + 48;
	show_debug_message(array_length(recipe));
	
	 draw_sprite_ext(
				spr_recipeBackground,
                0,
                _startX + 64 + 16,
                _startY + 64 + 16,
                0.5,
                0.5,
                0,
                c_white,
                1
            );

    for (var i = 0; i < array_length(recipe); i++) {

        var _col = i mod 3;
        var _row = floor(i / 3);
		var _padding = 16;
		var _slotSize = 64;

		var _drawX = _startX + (_col * (_slotSize + _padding));
		var _drawY = _startY + (_row * (_slotSize + _padding));	

        show_debug_message("Sprite ID: " + string(recipe[i]));

        if (sprite_exists(recipe[i])) {

            draw_sprite_ext(
                recipe[i],
                0,
                _drawX,
                _drawY,
                0.5,
                0.5,
                0,
                c_white,
                1
            );
        }
    }
}