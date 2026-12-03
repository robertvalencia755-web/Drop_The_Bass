var coords = [
		[872, 401], [1053, 401], [1234, 401],
		[872, 582], [1053, 582], [1234, 582],
		[872, 763], [1053, 763], [1234, 763]
];
//will hold an array of slot objects that hold either the fishes name or None
table = [];
for(i = 0; i < 9; i++){
	var _ins = instance_create_layer(coords[i][0],coords[i][1],layer,obj_slot, {depth: depth - 10})
	array_push(table, _ins)
}

crafted = false;
double = false;