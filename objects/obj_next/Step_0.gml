var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);


if ((mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)) || changeIt ) {
	sprite_index = spr_InventSwitch
	var _spawnedItems = obj_inventory.spawnedItems;
	obj_inventory.craftingOn = !obj_inventory.craftingOn;
	if(obj_inventory.craftingOn && !instance_exists(obj_crafting)){
		instance_create_layer(1235,870,obj_inventory.layer, obj_crafting, {depth: depth - 10})
		if (is_array(_spawnedItems)) {
			for (var i = array_length(_spawnedItems) - 1; i >= 0; i--) {
				if (instance_exists(_spawnedItems[i]) && _spawnedItems[i].object_index == obj_item) {
					if(_spawnedItems[i].itemCategory == "ROD" || _spawnedItems[i].itemCategory == "BAIT"){
						instance_destroy(_spawnedItems[i]);	
						array_delete(_spawnedItems, i, 1); 
					}
				}
			}
		}	
	}
	else{
		sprite_index = spr_CraftSwitch;
		if(instance_exists(obj_crafting)) with(obj_crafting) instance_destroy();
		obj_inventory.spawnRodItems();
		obj_inventory.spawnCurrentItems();
		obj_inventory.spawnBaitItems();
	}
	changeIt = false;
}

if (position_meeting(_mx, _my, id)){
	image_alpha = 0.7;
} else{
	image_alpha = 1;
}