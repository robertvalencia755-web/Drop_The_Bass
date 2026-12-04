if(!crafted){
	for(i = 0; i < array_length(table); i++){
		if(table[i].original != noone && instance_exists(table[i].original)){
			table[i].original.num += 1;
		}
	}
}

instance_destroy(obj_slot);
instance_destroy(obj_recipe);
