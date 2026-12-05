var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)) {
	instance_create_depth(x, y, -9999, obj_transition, {_room: Main_World});
}

if (position_meeting(_mx, _my, id)){
	image_alpha = 0.7;
} else{
	image_alpha = 1;
}