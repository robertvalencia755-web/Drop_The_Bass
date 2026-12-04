table = [];

crafted = false;

function createCraftingTable(){
	var coords = [
		[809, 398], [990, 398], [1171, 398],
		[809, 579], [990, 579], [1171, 579],
		[809, 768], [990, 768], [1171, 768]
	];
	for(var i = 0; i < 9; i++){
		var _ins = instance_create_layer(coords[i][0],coords[i][1],layer,obj_slot, {depth: depth - 10})
		array_push(table, _ins)
	}
}

function spawnRecipes(){
	var coords = [
		[1362,306],[1478,306],[1594,306],
		[1362,422],[1478,422],[1594,422],
		[1362,538],[1478,538],[1594,538],
		[1362,654],[1478,654],[1594,654]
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