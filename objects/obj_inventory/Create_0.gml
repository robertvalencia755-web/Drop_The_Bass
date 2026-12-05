inventory = obj_Data_Bus.inventory;
equipment = obj_Data_Bus.equipment;
spawnedItems = [];

currentRod = equipment.currentRod;
currentBait = equipment.currentBait;
currentRodSlot = noone;
currentBaitSlot = noone
craftingOn = false


// FISH ITEMS
// (188, 297) TOP LEFT
// (369, 297) TOP MIDDLE
// (550, 297) TOP RIGHT

// (188, 480) ROW 2 LEFT
// (369, 480) ROW 2 MIDDLE
// (550, 480) ROW 2 RIGHT

// (188, 663) ROW 3 LEFT
// (369, 663) ROW 3 MIDDLE
// (550, 663) ROW 3 RIGHT

// (188, 846) BOTTOM LEFT
// (369, 846) BOTTOM MIDDLE
// (550, 846) BOTTOM RIGHT
function spawnFishItems(){
	var coords = [
		[188, 297], [369, 297], [550, 297],
		[188, 480], [369, 480], [550, 480],
		[188, 663], [369, 663], [550, 663],
		[188, 846], [369, 846], [550, 846]
	];
	
	var _fishList = global.fishRefs;
	var _count = array_length(_fishList);
	
	for (var i = 0; i < _count; i++) {
		var _inst = instance_create_layer(coords[i][0], coords[i][1], layer, obj_item, {
			item: _fishList[i].ref,
			name: _fishList[i].name,
			itemCategory: "FISH",
			isEquipped: false,
			depth: depth - 10
		});
		array_push(spawnedItems, _inst);
	}
}


// (846, 297) TOP LEFT
// (1027, 297) TOP MIDDLE
// (1208, 297) TOP RIGHT

// (846, 480) ROW 2 LEFT
// (1027, 480) ROW 2 MIDDLE
// (1208, 480) ROW 2 RIGHT
function spawnRodItems(){
	//For each rod inside ownedRods
	// Spawn obj_item with item: rod.ref
	
	var coords = [
        [919, 355], [1102, 355], [1283, 355],
        [919, 538], [1102, 538], [1283, 538]
    ];
	
	var _count = is_array(equipment.ownedRods) ? array_length(equipment.ownedRods) : 0;
	
	for (var i = 0; i < _count; i ++){
		var _rod = equipment.ownedRods[i];
		var _itemRef = _rod.ref;
		var _itemName = _rod.name;
		var _inst = instance_create_layer(coords[i][0], coords[i][1], layer, obj_item, {
			item: _itemRef,
			name: _itemName,
			itemData: _rod,
			itemCategory: "ROD",
			isEquipped: false,
			depth: depth - 10
		});
		
		array_push(spawnedItems, _inst);
	}
}

// (846, 663) ROW 3 LEFT
// (1027, 663) ROW 3 MIDDLE
// (1208, 663) ROW 3 RIGHT

// (846, 846) BOTTOM LEFT
// (1027, 846) BOTTOM MIDDLE
// (1208, 846) BOTTOM RIGHT
function spawnBaitItems(){
	//For each bait inside ownedBait
	// Spawn obj_item with item: bait.ref
	var coords = [
        [920, 721], [1101, 721], [1282, 721],
        [920, 904], [1101, 904], [1282, 904]
    ];
	
	var _count = is_array(equipment.ownedBaits) ? array_length(equipment.ownedBaits) : 0;
	
	for (var i = 0; i < _count; i ++){
		var _bait = equipment.ownedBaits[i];
		var _itemRef = _bait.ref;
		var _itemName = _bait.name;
		
		var _inst = instance_create_layer(coords[i][0], coords[i][1], layer, obj_item, {
			item: _itemRef,
			name: _itemName,
			itemData: _bait,
			itemCategory: "BAIT",
			isEquipped: false,
			depth: depth - 10
		});
		
		array_push(spawnedItems, _inst);
	}
}


//THESE SPRITES WILL BE 192x192
// (1567, 389)
// (1567, 751)
function spawnCurrentItems(){
	// spawn obj_item with item: equipment.currentRod.ref
	// spawn obj_item with item: equipment.currentBait.ref
	// scale size to 192x192
	var coords = [
		[1595, 444],
		[1595, 811]
	];
	
	
	//CURRENT ROD ===========
	var _rodRef = (currentRod != undefined) ? currentRod.ref : undefined;
	var _rodName = (currentRod != undefined) ? currentRod.name : "";
	var _rodInst = instance_create_layer(coords[0][0], coords[0][1], layer, obj_item, {
		item: _rodRef,
		name: _rodName,
		itemData: currentRod,
		itemCategory: "ROD",
		isEquipped: true,
		depth: depth - 10
	});
	
	if (_rodInst.sprite_index != -1 && sprite_get_width(_rodInst.sprite_index) > 0) {
		_rodInst.image_xscale = 192 / sprite_get_width(_rodInst.sprite_index);
		_rodInst.image_yscale = 192 / sprite_get_height(_rodInst.sprite_index);
	} else {
		_rodInst.image_xscale = 192 / 128;
		_rodInst.image_yscale = 192 / 128;
	}
	
	currentRodSlot = _rodInst;
	array_push(spawnedItems, _rodInst);
	
	
	//CURRENT BAIT ===========
	var _baitRef = (currentBait != undefined) ? currentBait.ref : undefined;
	var _baitName = (currentBait != undefined) ? currentBait.name : "";
	var _baitInst = instance_create_layer(coords[1][0], coords[1][1], layer, obj_item, {
		item: _baitRef,
		name: _baitName,
		itemData: currentBait,
		itemCategory: "BAIT",
		isEquipped: true,
		depth: depth - 10
	});
	
	if (_baitInst.sprite_index != -1 && sprite_get_width(_baitInst.sprite_index) > 0) {
		_baitInst.image_xscale = 192 / sprite_get_width(_baitInst.sprite_index);
		_baitInst.image_yscale = 192 / sprite_get_height(_baitInst.sprite_index);
	} else {
		_baitInst.image_xscale = 192 / 128;
		_baitInst.image_yscale = 192 / 128;
	}
	
	currentBaitSlot = _baitInst;
	array_push(spawnedItems, _baitInst);
}


// (1654, 983) AUTOSTOPSWITCH
// (1803, 983) QUITBUTTON
function spawnButtons(){
	var coords = [
		[1580, 150],
		[1760, 993],
		[1783, 150],
		[1680, 150]
	];
	
	var _switchInst = instance_create_layer(coords[0][0], coords[0][1], layer, obj_autoStopSwitch, {depth: depth - 10, image_xscale: 0.5, image_yscale: 0.5});
	var _quitInst = instance_create_layer(coords[1][0], coords[1][1], layer, obj_quit_button, {depth: depth - 10, image_xscale: 0.3, image_yscale: 0.3});
	var _closeInst = instance_create_layer(coords[2][0], coords[2][1], layer, obj_closeButton, {depth: depth - 10, image_xscale: 0.5, image_yscale: 0.5});
	var _nextInst = instance_create_layer(coords[3][0], coords[3][1], layer, obj_next, {depth: depth - 10, image_xscale: 0.5, image_yscale: 0.5});
	
	array_push(spawnedItems, _switchInst);
	array_push(spawnedItems, _quitInst);
	array_push(spawnedItems, _closeInst);
	array_push(spawnedItems, _nextInst);
}


function equipRod(newRodData){
	currentRod = newRodData;
	equipment.currentRod = newRodData;
	if (equipment.currentRod != undefined) {
		updateFishRodData(equipment.currentRod);
	}
	
	if (instance_exists(currentRodSlot)){
		if (newRodData != undefined) {
			currentRodSlot.item = newRodData.ref;
			currentRodSlot.name = newRodData.name;
			currentRodSlot.itemData = newRodData;
			currentRodSlot.updateSprite();
		} else {
			currentRodSlot.item = undefined;
			currentRodSlot.name = "";
			currentRodSlot.itemData = undefined;
			currentRodSlot.sprite_index = -1;
			currentRodSlot.image_xscale = 192 / 128;
			currentRodSlot.image_yscale = 192 / 128;
		}
	}
}

function equipBait(newBaitData){
	currentBait = newBaitData;
	equipment.currentBait = newBaitData;
	
	if (instance_exists(currentBaitSlot)){
		if (newBaitData != undefined) {
			currentBaitSlot.item = newBaitData.ref;
			currentBaitSlot.name = newBaitData.name;
			currentBaitSlot.itemData = newBaitData;
			currentBaitSlot.updateSprite();
		} else {
			currentBaitSlot.item = undefined;
			currentBaitSlot.name = "";
			currentBaitSlot.itemData = undefined;
			currentBaitSlot.sprite_index = -1;
			currentBaitSlot.image_xscale = 192 / 128;
			currentBaitSlot.image_yscale = 192 / 128;
		}
	}
}
//added this here, just makes sense? 
function addToEquipment(type,item){
	var _equipArray;
	if (type == "ROD"){
		_equipArray = equipment.ownedRods;
	} else if (type == "BAIT"){
		_equipArray = equipment.ownedBaits;
	}
	
	if (array_contains(_equipArray, item)) return false;
	array_push(_equipArray, item);
	return true;
	
}

spawnFishItems();
spawnRodItems();
spawnBaitItems();
spawnCurrentItems();
spawnButtons();



