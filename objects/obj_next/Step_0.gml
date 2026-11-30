var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)) {
	obj_inventory.craftingOn = !obj_inventory.craftingOn;
	if(obj_inventory.craftingOn){
		instance_create_layer(x,y,"Instances", obj_crafting)
	}
	else{
		if(instance_exists(obj_crafting)) with(obj_crafting) instance_destroy();
	}
}