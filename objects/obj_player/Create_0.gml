enum PlayerState {Explore, Fishing, Casting, Rhythm, RhythmComplete, Locked}

function caughtFish(fish){
	currentFish = fish;
}

function changeState(state){
	playerState = state;
}


//Use global fish struct reference
function addInventory(fish, num){
	var key = fish.key;
	inventory[$ key] += num;
}

//Use global fish struct reference
function removeInventory(fish, num){
	var key = fish.key;
	inventory[$ key] -= num;
	return inventory[$ key];
}

//Use global fishing rod struct reference
function changeCurrentRod(rod){
	equipment.currentRod = rod;
	updateFishRodData(equipment.currentRod);
}

//Use global fishing bait struct reference
function changeCurrentBait(bait){
	equipment.currentBait = bait;
}

//Use global fishing rod or bait struct reference
function addToEquipment(type,item){
	var _equipArray;
	if (type == "ROD"){
		_equipArray = equipment.ownedRods;
	} else if (type == "BAIT"){
		_equipArray = equipment.ownedBaits;
	}
	else if(type == "RECIPE"){
		_equipArray = equipment.ownedRecipes;
	}
	if (array_contains(_equipArray, item)) return false;
	array_push(_equipArray, item);
	return true;
	
}

function roomTransfer(_room){
	prevRoomTutorial = (room == Tutorial_World);
	changeState(PlayerState.Locked);
	persistent = true;
	instance_create_layer(x, y, layer, obj_transition, {_room: _room});
}

function changeRodOffset(){
		if (direction == 180 or direction == 270) {rodOffsetX = -10;}
		if (direction == 0 or direction == 90) {rodOffsetX = 10;}	
}

function gameCompletedSequence(){
	gameComplete = true;
	x = 1248;
	y = 1728 + 260;
	//spawn whale sprite into world
	alarm[0] = game_get_speed(gamespeed_fps) * 4;

}

//Movement variables
xSpeed = 0;
ySpeed = 0;
moveSpeed = 3;
direction = 270;

//Fishing rod tip offset (adjust when rod sprite/positions are ready)
rodOffsetX = 0;
rodOffsetY = -15;
fishingKey = ord("F");


//State variables
playerState = PlayerState.Explore;
currentFish = undefined;
lastState = playerState;
castSoundPlayed = false;
reelSoundPlayed = false;
prevRoomTutorial = false;
prevRoomEnd = false;
gameComplete = false;

//Equipment
equipment = {
	currentRod: undefined,
	currentBait: undefined,
	ownedRods: [],
	ownedBaits: [],
	ownedRecipes: []
}


inventory = {
	anchovy: 0,
	angelfish: 0,
	catfish: 0,
	blobfish: 0,
	goldfish: 0,
	guppy: 0,
	mackeral: 0,
	pufferfish: 0,
	seahorse: 0,
	snapper: 0,
	swordfish: 0,
	whale: 0
}

//Update all data
updateFishRodData(equipment.currentRod);