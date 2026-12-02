if(!crafted){
	for(i = 0; i < array_length(table); i++){
		if(table[i].original != noone){
			table[i].original.num += 1;
		}
	}
}

instance_destroy(obj_slot);
