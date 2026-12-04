function recipeQuest(fish, amt, recipe){
	if(struct_exists(obj_player.inventory, fish.key) && (obj_player.inventory[$ fish.key] > 0)){
		obj_player.removeInventory(fish,amt);
		obj_player.addToEquipment("RECIPE",recipe);
		newTextBox("Here you go sucka.");
	}
	else{
		newTextBox("Don't try to haggle with me sucker!\nYou don't have enough fish!");
	}
}