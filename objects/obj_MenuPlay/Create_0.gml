

_lay_id = layer_get_id("MenuBackground");
bg_id = layer_background_get_id(_lay_id);

_spr = layer_background_get_sprite(bg_id);
bg_w = sprite_get_width(_spr);
bg_h = sprite_get_height(_spr);

bg_scale = 1;
base_scale = 1;

alarm[1] = game_get_speed(gamespeed_fps);


