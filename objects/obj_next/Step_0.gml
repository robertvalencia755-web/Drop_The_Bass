var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);


if ((mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)) || changeIt ) {
	spawnedItems = obj_inventory.spawnedItems;
	obj_inventory.craftingOn = !obj_inventory.craftingOn;
	if(obj_inventory.craftingOn && !instance_exists(obj_crafting)){
		instance_create_layer(927,896,obj_inventory.layer, obj_crafting, {depth: depth - 10})
		if (variable_instance_exists(id, "spawnedItems") && is_array(spawnedItems)) {
			for (var i = 0; i < array_length(spawnedItems); i++) {
				if (instance_exists(spawnedItems[i]) && spawnedItems[i].object_index == obj_item) {
					if(spawnedItems[i].itemCategory != "FISH"){
						instance_destroy(spawnedItems[i]);	
						array_delete(spawnedItems, i, 1); 
					}
				}
			}
		}	
	}
	else{
		if(instance_exists(obj_crafting)) with(obj_crafting) instance_destroy();
		obj_inventory.spawnRodItems();
		obj_inventory.spawnCurrentItems();
		obj_inventory.spawnBaitItems();
	}
	changeIt = false;
}