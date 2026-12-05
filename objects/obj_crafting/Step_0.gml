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


var _ownedRecipes = obj_inventory.equipment.ownedRecipes;
var _length = array_length(_ownedRecipes);
var _tableNames = [];
for(var i=0; i<array_length(table); i++){
	array_push(_tableNames,table[i].fish);
}

if (mouse_check_button_pressed(mb_left) && position_meeting(_mx, _my, id)){
	for(var i=0; i < _length; i++){
		crafted = array_equals(_tableNames, _ownedRecipes[i].recipe);
		if(crafted){
			show_debug_message("Equals?");
			var _rewardType = _ownedRecipes[i].rewardType;
			var _notDouble = obj_inventory.addToEquipment(_rewardType, _ownedRecipes[i].reward);
			if(_notDouble){
				for(var j = 0; j < array_length(_ownedRecipes[i].recipe); j++){
					if(_ownedRecipes[i].recipe[j] != "None"){
							obj_inventory.inventory[$ string_lower(_ownedRecipes[i].recipe[j])] -= 1;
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

showResult.result = false;
showResult.sprite = noone;

for(var i = 0; i < array_length(_ownedRecipes); i++){  
    if (array_equals(_tableNames, _ownedRecipes[i].recipe)) {
        showResult.result = true;
        showResult.sprite = _ownedRecipes[i].reward.sprite;

        break;
    }
}

if (position_meeting(_mx, _my, id)){
	image_alpha = 0.7;
} else{
	image_alpha = 1;
}