table = [];
showResult = {
	result: false,
	sprite: noone
};
crafted = false;

function createCraftingTable(){
	var coords = [
		[900, 300], [1081, 300], [1262, 300],
		[900, 483], [1081, 483], [1262, 483],
		[900, 666], [1081, 666], [1262, 666]
	];
	for(var i = 0; i < 9; i++){
		var _ins = instance_create_layer(coords[i][0],coords[i][1],layer,obj_slot, {depth: depth + 10})
		array_push(table, _ins)
	}
}

function spawnRecipes(){
	var coords = [
		[1463,371],[1593,371],[1723,371],
		[1463,503],[1593,503],[1723,503],
		[1463,635],[1593,635],[1723,635],
		[1463,767],[1593,767],[1723,767]
	];
	
	var _equipment = obj_inventory.equipment;
	
	var _count = is_array(_equipment.ownedRecipes) ? array_length(_equipment.ownedRecipes) : 0;
	
	
	for (var i = 0; i < _count; i ++){
		var _recipe = _equipment.ownedRecipes[i].recipe;
		var _recipeSprites = [];
		show_debug_message(_recipe);
		for(var k = 0; k < array_length(_recipe); k++){
			if(_recipe[k] == "None"){
				array_push(_recipeSprites, spr_slot);
				show_debug_message("triggered");
			}else{
				for(var j = 0; j < array_length(global.fishRefs); j++){
					if(global.fishRefs[j].name == _recipe[k]){
						show_debug_message("triggered2");
						array_push(_recipeSprites, global.fishRefs[j].sprite);
					}
				}
			}
		}
		show_debug_message(_recipeSprites);
		var _inst = instance_create_layer(coords[i][0], coords[i][1], layer, obj_recipe, {
			recipe: _recipeSprites,
			depth: depth - 10
		});
		show_debug_message("Instance recipe length: " + string(array_length(_inst.recipe)));
	}
}

createCraftingTable();
spawnRecipes();