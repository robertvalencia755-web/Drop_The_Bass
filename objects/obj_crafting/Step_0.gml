if(keyboard_check_pressed(ord("P"))){
	show_debug_log(true);
	for(var i = 0; i < 9; i++){
		show_debug_message(table[i].fish)
	}
	for(var i = 0; i < array_length(obj_inventory.equipment.ownedRods);i++){
		show_debug_message(obj_inventory.equipment.ownedRods[i].name)
	}
}
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);


if (mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)){
	var _length = array_length(global.recipes);
	show_debug_message("click!");
	show_debug_message(table);
	show_debug_message(global.recipes[0].recipe);
	var _tableNames = [];
	for(var i=0; i<array_length(table); i++){
		array_push(_tableNames,table[i].fish);
	}
	for(var i=0; i < _length; i++){
		crafted = array_equals(_tableNames, global.recipes[i].recipe) && array_contains(obj_inventory.equipment.ownedRecipes, global.recipes[i]);
		if(crafted){
			show_debug_message("Equals?");
			var _rewardType = global.recipes[i].rewardType;
			var _notDouble = obj_inventory.addToEquipment(_rewardType, global.recipes[i].reward);
			if(_notDouble){
				for(var j = 0; j < array_length(global.recipes[i].recipe); j++){
					if(global.recipes[i].recipe[j] != "None"){
							obj_inventory.inventory[$ string_lower(global.recipes[i].recipe[j])] -= 1;
						}
				}
			}
			else{
				crafted = false;
			}
			obj_next.changeIt = true;
			break;
		}
	}
}
