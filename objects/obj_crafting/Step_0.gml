if(keyboard_check_pressed(ord("P"))){
	show_debug_log(true);
	for(i = 0; i < 9; i++){
		show_debug_message(table[i].fish)
	}
	for(i = 0; i < array_length(obj_inventory.equipment.ownedRods);i++){
		show_debug_message(obj_inventory.equipment.ownedRods[i].name)
	}
}

//might make a button to craft later instead of pressing enter
if(keyboard_check_pressed(vk_enter)){
	for(i = 0; i < 6; i++){
		for(j = 0; j < 9; j++){
			if(table[j].fish == global.recipes[i].recipe[j]) {
				crafted = true;
				break;
			}
			else crafted = false;
		}
		if(crafted){
			double = obj_inventory.addToEquipment("ROD", global.recipes[i].reward);
			if(double){
				for(i = 0; i < 6; i++){
					for(j = 0; j < 9; j++){
						if(global.recipes[i].recipe[j] != "None"){
							obj_inventory.inventory[$ string_lower(global.recipes[i].recipe[j])] -= 1;
						}
					}
				}
			}
			obj_next.changeIt = true;
			break;
		}
	}
}