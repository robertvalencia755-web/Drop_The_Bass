if(keyboard_check_pressed(ord("I"))){
	equipment.ownedRods = [global.fishingRod1, global.fishingRod2, global.fishingRod3, global.fishingRod4, global.fishingRod5, global.fishingRod6];
	equipment.ownedBaits = [global.fishingBait1, global.fishingBait2, global.fishingBait3, global.fishingBait4, global.fishingBait5, global.fishingBait6];
}


if(keyboard_check_pressed(ord("K"))){
	for (var i = 0; i < array_length(global.fishRefs); i++){
		addInventory(global.fishRefs[i], 10);
	}
}

if (keyboard_check_pressed(ord("Z"))){
	addToEquipment("RECIPE", global.recipe2);
}

