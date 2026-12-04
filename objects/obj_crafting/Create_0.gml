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
/**
function spawnRecipes(){
	var coords = [
		[1362,306],[1478,306],[1594,306],
		[1362,422],[1478,422],[1594,422],
		[1362,538],[1478,538],[1594,538],
		[1362,654],[1478,654],[1594,654]
	];
	
	var _count = is_array(equipment.ownedRecipes) ? array_length(equipment.ownedRecipes) : 0;
	
	for (var i = 0; i < _count; i ++){
		var _recipe = equipment.ownedRecipes[i];
		
		var _inst = instance_create_layer(coords[i][0], coords[i][1], layer, obj_item, {
			
			depth: depth - 10
		});
	}
}
*/
createCraftingTable();