var _cx = display_get_gui_width() * 0.5;
var _cy = display_get_gui_height() * 0.5;

if (sprite_index != -1) {
	draw_sprite_ext(sprite_index, image_index, _cx, _cy, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
