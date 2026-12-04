var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)) {
	with (obj_Data_Bus) {
		rhythmUploadToBus(false);
		paused = false;
	}
	
	instance_activate_all();
	if (instance_exists(obj_rhythmPauseMenu)){
		instance_destroy(obj_rhythmPauseMenu);
	}
	audio_stop_all();
	instance_create_depth(room_width/2, room_height/2, -9999, obj_transition, {_room: obj_Data_Bus.currentRoom});
}

if (position_meeting(_mx, _my, id)){
	image_alpha = 0.7;
} else{
	image_alpha = 1;
}