if (mouse_check_button_pressed(mb_left) && fish != "None") {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    
    if (point_in_rectangle(_mx, _my, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
        sprite_index = spr_slot;
		fish = "None";
		original.num += 1;
		original = noone;
    }
}